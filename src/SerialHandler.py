# -*- coding: utf-8 -*-
"""
Created on Fri Apr 26 11:17:45 2024

@author: tbates
"""

import sys
import serial
import serial.tools.list_ports
import tkinter as tk
import time
from tkinter import messagebox
from collections import deque
import threading
import numpy as np
from Logger import TextLogger

class serial_com():
    
    def __init__(self, dwell, text_widget, **kwargs):
       '''
       Defines parameters to initialize collimator reading.

       Parameters
       ----------
       num_readings : int
           The number of readings to take that will then be averaged for a final reading.
       dwell : int
           The amount of time for the stage to settle before taking data.

       Returns
       -------
       None.

       '''
       #Initialize variables 
       self.dwell = dwell
       self.text_widget = text_widget
       
       # Initialize kwargs
       self.units = kwargs.get('units')
       self.num_readings = kwargs.get('num_readings')
       
       self.text_logger = TextLogger(text_widget)
       sys.stdout = self.text_logger
       
       #Window for error messageboxes
       self.root=tk.Tk()
       self.root.withdraw()
       
       ports = list(serial.tools.list_ports.comports())
       self.USB_port = None
       self.RS232_port = None
       for p in ports:
           if "Silicon Labs CP210x" in p.description:
               self.USB_port = p.device  # p.device contains the COM port, e.g., 'COM4'
               break  # Stop after finding the first match
           if "Communications Port (COM1)" in p.description:
               self.RS232_port = p.device

       #Close the com port
       #self.ser.close()
    
    def collimator_reading(self):
        """
        Takes multiple readings from the autocollimator and produces an average reading over the duration. Number of readings can be defined in the UI.
        
    
        Returns
        -------
        Xavg: An average of the X readings taken over the specified duration
        
        Yavg: An average of the Y readings taken over the specified duration
    
        """
        if self.RS232_port is None:
            print("Error: RS232 port (COM1) not found.")
            return    
        
        try:
            self.reading = 1
            self.Xvalues = []
            self.Yvalues = []
            
            #Start a loop that takes a collimator reading for the specified number of readings.
            while self.reading <= self.num_readings:
                self.reading = self.reading+1
                # Open serial port
                self.ser = serial.Serial(self.RS232_port, baudrate=19200, parity=serial.PARITY_NONE, stopbits=serial.STOPBITS_ONE, timeout=self.dwell)  # Adjust 'COM1' to your COM port
            
                # Write command to the serial port
                self.ser.write(b'r\x0D')
            
                # Read response from the serial port
                data = self.ser.readline().decode().strip()
                response = data.split()
                if response:
                    #Take data from autocollimator through RS232 port
                    measurement_type = response[0]
    
                    status = response[1]
                    self.vx = float(response[2])
                    self.vy = float(response[3])
    
                    self.Xvalues.append(self.vx)
                    self.Yvalues.append(self.vy)
                else:
                    #Display messagebox for no data condition, close the serial port, and end the program.
                    messagebox.showerror('Collimator Error', 'No Signal From Autocollimator.')
                    self.root.destroy()
                    self.ser.close()
                    self.end_test()
                    break
                
                self.ser.close()
            
            if len(self.Xvalues) == self.num_readings:
                #Average X and Y values as a returnable variable
                Xavg = np.average(self.Xvalues, axis=None)
                Yavg = np.average(self.Yvalues, axis=None)
                self.Xavg = str(round(Xavg,3))
                self.Yavg = str(round(Yavg,3))
            else:
                pass
    
        except serial.SerialException as e:
            messagebox.showerror("Serial communication error:", e)
            self.root.destroy()

        except KeyboardInterrupt:
            messagebox.showerror("Stop Issued","Stop Issued. Ending Program")
            self.root.destroy()

        if 'ser' in locals():
            self.ser.close()
        
        return(Xavg,Yavg)

    def usb_reading(self):
        self.baudrate = 4800 
        self.bytesize = serial.SEVENBITS 
        self.parity = serial.PARITY_EVEN 
        self.stopbits = serial.STOPBITS_TWO
        self.timeout = 1 # Adjust as necessary 
        
        # Measurment frequency (Hz)
        self.frequency = 8 # Number of measurments per second
        self.measurment_interval = 1/self.frequency # Period between measurments
        
        # Create a buffer to store the last 1 seconds of data
        self.buffer_size = int(1 * self.frequency) # 1 second of data (8 data points)
        self.buffer = deque(maxlen = self.buffer_size) # Double ended queue to store buffer
        self.buffer_lock = threading.Lock() # 
        
        if self.units == 'mm':    
            order = 'MM\r'
        else:
            order = 'IN\r'
            
        if self.USB_port is None:
            return
        
        try:
            # Initialize the serial connection 
            ser = serial.Serial(self.USB_port, self.baudrate, self.bytesize, self.parity, self.stopbits, self.timeout) 
            
            ser.write(order.encode('ascii')) # Send command with <CR> 
            response = ser.readline().decode('ascii').strip() 

            if response:
                if response.startswith("ERR"):
                    print(f"Device Error: {response}")
            
            # Function to send a command and read the response 
            command = "?\r".encode('ascii')
            ser.write(command) # Send command with <CR> 
            response = ser.readline().decode('ascii').strip() 
            
            if response:
                if response.startswith("ERR"):
                    print(f"Device Error: {response}")
                else:
                    if self.units == "mm":
                        try:
                            value = float(response) * 1000 # Turn data into microns
                            with self.buffer_lock:
                                self.buffer.append(value)

                            pos_unit = "mm"
                        except ValueError:
                            print(f"Invalid response: {response}")
                    elif self.units == "in":
                        try:
                            value = float(response)
                            with self.buffer_lock:
                                self.buffer.append(value)

                            pos_unit = "in"
                        except ValueError:
                            print(f"Invalid response: {response}")
                                
                time.sleep(self.measurment_interval) # Read data at specified frequency 
                
            data_avg = np.mean(self.buffer)
            
        except serial.SerialException as e:
            print(f"serial communication error: {e}")
        except Exception as e:
            print(f"An error occured: {e}")
        finally: 
            if 'ser' in locals() and ser.is_open:
                ser.close()  # Ensure the serial port is closed when done
               
        return data_avg
    
    def end_test(self):
        self.prompt_user("Correct issues and restart test.")
        
    def prompt_user(self, message):
        self.text_logger.write(message)
        return self.text_logger.read_input()