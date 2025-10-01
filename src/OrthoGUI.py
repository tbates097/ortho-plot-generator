#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
File name: OrthoGUI.py
Author: EGetty
Created: 2024-08
Updated: 2024-09-23
Contact: SLudwick
Usage: python OrthoGUI.py
"""

import tkinter as tk
from tkinter import filedialog
from tkinter import messagebox
import os
import math
from datetime import date
import pathlib
import numpy as np
import requests
from packaging import version
import sys
import subprocess
import makeForm
import makePlot

FONT = 'Calibri 10'
VERSION = "0.2.1"
REMOTE_VERSION_URL = r"https://scm2.aerotech.com/projects/SUS/repos/orthoplot/raw/VERSION.txt"

def get_local_version():
    '''Return the version number of this script.'''
    try:
        # Get the directory where this script is located
        script_dir = os.path.dirname(os.path.abspath(__file__))
        # Go up one directory to the project root
        project_root = os.path.dirname(script_dir)
        version_file = os.path.join(project_root, 'VERSION.txt')
        
        with open(version_file, 'r', encoding='utf-8') as file:
            loc_ver = file.read().strip()
    except FileNotFoundError:
        print("VERSION.txt not found, using default VERSION variable.")
        loc_ver = VERSION
    except IOError as e:
        print(f"Error reading VERSION.txt: {e}")
        loc_ver = VERSION
    return loc_ver

def get_remote_version(repo_url):
    '''Return the latest version number from the remote repository'''
    try:
        response = requests.get(repo_url, timeout=10)
        if response.status_code == 200:
            rem_ver = response.text.strip()
            return rem_ver
        else:
            print(f"Failed to get version from repository. Status code: {response.status_code}")
    except FileNotFoundError as fnfe:
        print(f"Error fetching remote version: {fnfe}")

def check_for_newer_version(loc_ver, rem_ver):
    '''Compare local and remote version numbers'''
    if version.parse(rem_ver) > version.parse(loc_ver):
        print(f"Using {loc_ver}. Newer version available: {rem_ver}")
        # tk.messagebox.showinfo('Newer version available.', f'Version {rem_ver} is available to download.')
    elif version.parse(loc_ver) > version.parse(rem_ver):
        print(f"Local version ({loc_ver}) is ahead of repository ({rem_ver}).")
    else:
        print(f"Local version ({loc_ver}) is up-to-date.")

def browse():
    '''Button functions'''
    init_dir = "/"
    if orderNum.get() != '':
        start = 'O:\\'
        end = r'Customer Files\System Documentation'
        middle = orderNum.get() + ' ' + custName.get()
        path = os.path.join(start, middle, end)
        if os.path.exists(path):
            init_dir = path
    filename = filedialog.asksaveasfilename(initialdir=init_dir,
                                            filetypes=[('PDF', '*.pdf')],
                                            defaultextension=[('PDF', '*.pdf')])
    saveSpot.set(filename)

def create_doc():
    '''Make the output plot'''
    if saveSpot.get() == '':
        tk.messagebox.showinfo('No file path', 'Please enter a plot save location')
        return
    #Checks if we intend to overwrite an existing file
    if os.path.exists(saveSpot.get()) is False:
        new = True
    else:
        new = False
        old_time = os.path.getmtime(saveSpot.get())
    if outTypeLabel.get() == 'Plot':
        makePlot.makePlot(usefulVariables)
    else:
        makeForm.makeForm(usefulVariables)
    #If the file didn't exist before
    if new:
        if os.path.exists(saveSpot.get()):
            file_saved(saveSpot.get())
        else:
            file_failed()
    #If the file did exist before
    else:
        if os.path.getmtime(saveSpot.get()) > old_time:
            file_saved(saveSpot.get())
        else:
            file_failed()

def reset():
    '''Clear the outputs'''
    axis1dist.set('300')
    axis2dist.set('300')
    axis1measEntry.delete('0.0',tk.END)
    axis2measEntry.delete('0.0',tk.END)
    axis1measEntry.insert('0.0', '0\n0')
    axis2measEntry.insert('0.0', '0\n0')
    defaultMeas.set(measUnitList[0])
    defaultDist.set(distUnitList[0])
    orderNumBox.delete(0,tk.END)
    custNameBox.delete(0,tk.END)
    defaultPartNum.set(alignmentPartNums[0])
    alignmentNumBox.delete(0,tk.END)
    axis1NumBox.delete(0,tk.END)
    axis2NumBox.delete(0,tk.END)
    technicianBox.delete(0,tk.END)
    date_used.set(today)
    artAssetBox.delete(0,tk.END)
    indAssetBox.delete(0,tk.END)
    outUnit.set(outUnits[0])
    saveSpotBox.delete(0,tk.END)
    commentBox.delete(0,tk.END)
    outTypeLabel.set(outTypeLabels[0])
    eq1.set('')
    eq2.set('')
    meas1.set('')
    meas2.set('')
    alignmentInfo.set('')
    recalculate()

def my_exit(window):
    '''Close the main window.'''
    window.destroy()

def toggleEntryAPN(*args): # *args
    '''Allow user to input alignment part number if 'Other' is selected
    and forces Form output when NPA is selected'''
    #Block user from choosing plot output
    if defaultPartNum.get() == 'NPA':
        outTypeLabel.set(outTypeLabels[1])
        outType.configure(state=tk.DISABLED)
        alignmentInfo.set('NPA: Non-Precision Assembly')
    else:
        outType.configure(state=tk.ACTIVE)

    if defaultPartNum.get() == 'Other':
        #Expose text entry box
        alignmentNumBox.configure(state=tk.NORMAL)
        alignmentPartNum.configure(width=5)
        usefulVariables['APN'] = alignmentNum
        alignmentInfo.set('')
    else:
        #Hide text entry box and get alignment info from helper
        alignmentNumBox.configure(state=tk.DISABLED)
        alignmentPartNum.configure(width=22)
        usefulVariables['APN'] = defaultPartNum
        alignmentInfo.set(apn_helper(defaultPartNum.get(), outUnit.get()))
    usefulVariables['alignmentInfo'] = alignmentInfo

def apn_helper(alignment, units):
    '''APN Helper function'''
    if alignment == alignmentPartNums[0] or alignment == alignmentPartNums[2]:
        value = 1
    if alignment == alignmentPartNums[1] or alignment == alignmentPartNums[3]:
        value = 2
    #arcsecs
    if units == '\u03BCm':
        value = (alignment + ': Orthogonality <= ' +
                 str(math.floor(3.5*value)) + ' µm')
    elif units == 'arcsecs':
        value = (alignment + ': Orthogonality <= ' + str(5*value) +
                 ' arcsec; For travels < 150mm total measurement <= ' +
                 str(math.floor(3.5*value)) + ' µm')
    else:
        value = (alignment + ': Orthogonality <= ' + str(25*value) +
                 ' µrads; For travels < 150mm total measurement <= ' +
                 str(math.floor(3.5*value)) + ' µm')
    return value

def order_num_update(*args):
    '''Check for a valid order number and begin filling in connected blanks.'''
    if len(orderNum.get()) == 6:
        axis_name = orderNum.get() + '-1-1-'
        axis1Num.set(axis_name)
        axis2Num.set(axis_name)
        for folder in os.listdir('O:\\'):
            if folder[0:6] == orderNum.get():
                custName.set(folder[7:])
                return

def recalculate(*args):
    '''Calculate the current orthogonality value as inputs are updated.'''
    ax1 = axis1measEntry.get("1.0", 'end-1c').split('\n')
    ax2 = axis2measEntry.get("1.0", 'end-1c').split('\n')
    if (len(ax1) > 1) & (len(ax2)> 1):
    #Convert all measurements into mm for calculation purposes

        #Case for if axis measurements are given in thousandths of an inch
        if defaultMeas.get() == measUnitList[1]:
            ax1pts = []
            for _, val in enumerate(ax1):
                if val != '':
                    ax1pts.append(float(val)*0.0254)
            ax2pts = []
            for _, val in enumerate(ax2):
                if val != '':
                    ax2pts.append(float(val)*0.0254)

        #Case for if axis measurements are given in inches
        elif defaultMeas.get() == measUnitList[2]:
            ax1pts = []
            for val in ax1:
                if val != '':
                    ax1pts.append(float(val)*25.4)
            ax2pts = []
            for val in ax2:
                if val != '':
                    ax2pts.append(float(val)*25.4)

        #Case for if axis measurements are given in microns
        else:
            ax1pts = []
            for val in ax1:
                if val != '':
                    ax1pts.append(float(val)/1000)
            ax2pts = []
            for val in ax2:
                if val != '':
                    ax2pts.append(float(val)/1000)
        usefulVariables['axis1inputs'] = ax1pts
        usefulVariables['axis2inputs'] = ax2pts
        #Case for if distance measurements are given in inches
        if defaultDist.get() == distUnitList[1]:
            ax1dist = float(axis1dist.get())*25.4
            axis1dist.set(ax1dist)
            ax2dist = float(axis2dist.get())*25.4
            axis2dist.set(ax2dist)
        #Case for if distance measurements are given in mm
        else:
            ax1dist = float(axis1dist.get())
            ax2dist = float(axis2dist.get())

        count1 = len(ax1pts)
        count2 = len(ax2pts)

        yvals1 = []
        yvals2 = []

        #Create lists of distance values based on # of inputs
        for val in range(count1):
            yvals1.append((val) * ax1dist / (count1-1))
        for val in range(count2):
            yvals2.append((val) * ax2dist / (count2-1))

        meas1.set(yvals1)
        meas2.set(yvals2)

        #calculate the line of best fit for each of the sides
        slope1 = np.polyfit(yvals1, ax1pts, 1)
        slope2 = np.polyfit(yvals2, ax2pts, 1)

        #Update these values so that the plot can be produced
        eq1.set(slope1)
        eq2.set(slope2)
        # Calculate the angle of each side in arcseconds first (like MATLAB)
        angle1 = math.degrees(math.atan(slope1[0])) * 3600  # arcsec
        angle2 = math.degrees(math.atan(slope2[0])) * 3600  # arcsec
        ortho_arcsec = angle1 + angle2
        
        # Convert to desired units using MATLAB's exact logic
        if outUnit.get() == outUnits[0]:  # arcsecs
            ortho = ortho_arcsec
        elif outUnit.get() == outUnits[1]:  # μrads
            # Convert arcsec to μrad: 1 arcsec = 4.848 μrad
            ortho = ortho_arcsec * 4.848
        else:  # μm
            # MATLAB's exact conversion logic: tand(1/3600) * min_distance * 1000
            # Use the shorter distance like MATLAB
            min_distance = min(ax1dist, ax2dist)
            # Convert position units if needed (mm vs inches)
            if defaultDist.get() == distUnitList[1]:  # inches
                min_distance = min_distance * 25.4  # convert to mm
            
            # MATLAB's exact conversion factor
            err_conv = math.tan(math.radians(1/3600)) * min_distance * 1000
            ortho = abs(ortho_arcsec * err_conv)
        orthoValue.set(str(round(ortho,1)))
    else:
        orthoValue.set('0.0')
        eq1.set('')
        eq2.set('')
        meas1.set('')
        meas2.set('')
    update_ortho()

def update_ortho(*args):
    '''Update ortho value label.'''
    orthoValueLabel.configure(text=orthoValue.get())

def output_units(*args):
    '''Get ouptut units.'''
    orthoUnit.set(outUnit.get())
    orthoUnits.configure(text=orthoUnit.get())

def toggleEntryOutput(*args):
    '''Convert to millimeters if given in inches.'''
    if defaultDist.get() == distUnitList[1]:
        ax1 = float(axis1dist.get()) * 25.4
        ax2 = float(axis2dist.get()) * 25.4
    else:
        ax1 = float(axis1dist.get())
        ax2 = float(axis2dist.get())
    if (ax1 < 150) or (ax2 < 150):
        outUnit.set(outUnits[2])

def file_failed():
    '''Show the "file failed to save" error.'''
    messagebox.showerror('Failed Save', 'The file failed to save')

def file_saved(path):
    '''Create the "File Saved" popup window.'''
    popup = tk.Tk()
    popup.geometry('350x100')
    popup.wm_title('File Saved')
    # Get the directory where this script is located
    script_dir = os.path.dirname(os.path.abspath(__file__))
    icon_path = os.path.join(script_dir, "AERO_RGB_CROPPED_NO_TEXT.ico")
    popup.iconbitmap(icon_path)

    message = tk.Label(popup, text='The file was saved successfully', bd=0, font=FONT)
    message.place(x=95, y=15)

    close = tk.Button(popup, text='Ok', command = lambda : my_exit(popup),
                      font=FONT, width=12, bg='white')
    close.place(x=25, y=45)

    file = tk.Button(popup, text='Open File', command = lambda : open_file(path),
                     font=FONT, width=12, bg='white')
    file.place(x=125, y=45)

    folder = tk.Button(popup, text='Open Folder',
                        command = lambda : open_folder(path),
                        font=FONT, width=12, bg='white')
    folder.place(x=225, y=45)

    popup.mainloop()

def open_file(path):
    '''Open file.'''
    try:
        if os.name == 'nt':
            os.startfile(path)
        elif sys.platform == 'darwin':
            subprocess.Popen(['open', path])
        else:
            subprocess.Popen(['xdg-open', path])
    except Exception as e:
        print(f"Failed to open file: {e}")

def open_folder(path):
    '''Open directory.'''
    folders = pathlib.Path(path)
    folders = folders.parts[:-1]
    folder = os.path.join(*folders)
    os.startfile(folder)

# Main code
local_version = get_local_version()
remote_version = get_remote_version(REMOTE_VERSION_URL)  # Replace with actual URL

if local_version and remote_version:
    print(f"Local version: {local_version}\n")
    print(f"Remote version: {remote_version}\n")
    check_for_newer_version(local_version, remote_version)

usefulVariables = {}

### Visuals Setup ###
root = tk.Tk()
root.geometry('800x750')
root.wm_title('')
# Get the directory where this script is located
script_dir = os.path.dirname(os.path.abspath(__file__))
icon_path = os.path.join(script_dir, "AERO_RGB_CROPPED_NO_TEXT.ico")
root.iconbitmap(icon_path)

#Aerotech Logo
logo_path = os.path.join(script_dir, 'AERO_LogoNoTagline-RGB.png')
logo = tk.PhotoImage(file=logo_path)
logo = logo.subsample(3)
logo.image = logo

#Title Bar
heading = tk.Canvas(root, width=800, height=100, bd=0, highlightthickness=0, bg='white')
heading.place(x=0, y=0)
heading.create_image(400, 40, image=logo)
heading.create_text(400, 80, text='Orthogonality Document Generator', font='Calibri 18')

### Square drawing ###
square_path = os.path.join(script_dir, 'Square.gif')
square = tk.PhotoImage(file=square_path)
square.image = square
squarePic = tk.Canvas(root, width=204, height=202, bd=0, highlightthickness=0)
squarePic.place(x=298, y=200)
squarePic.create_image(102, 101, image=square)

version_label = tk.Label(root, text=f"Version {VERSION}", bd=0, font=FONT)
version_label.place(x=700, y=720)

### Axis 1 meas dist label/ entry ###
#Label
axis1 = tk.Label(root, text='Axis 1 \n Meas Dist', bd=0, font=FONT)
axis1.place(x=220, y=250)

#Entry Box
axis1dist = tk.StringVar(root, '300')
axis1distEntry = tk.Entry(root, textvariable=axis1dist, font=FONT, width=7)
axis1distEntry.place(x=225, y=290)
axis1distEntry.bind("<Return>", toggleEntryOutput)
axis1distEntry.bind('<FocusOut>', toggleEntryOutput)
usefulVariables['axis1dist'] = axis1dist

### Axis 2 meas dist label/ entry ###

#Label
axis2 = tk.Label(root, text='Axis 2 \n Meas Dist', bd=0, font=FONT)
axis2.place(x=325, y=160)

#Entry Box
axis2dist = tk.StringVar(root, '300')
axis2distEntry = tk.Entry(root, textvariable=axis2dist, font=FONT, width=7)
axis2distEntry.place(x=400, y=165)
axis2distEntry.bind("<Return>", toggleEntryOutput)
axis2distEntry.bind('<FocusOut>', toggleEntryOutput)
usefulVariables['axis2dist'] = axis2dist
### Axis 1 measurement entries/ labels ###

#Label
axis1pts = tk.Label(root, text='Axis 1', bd=0, font=FONT)
axis1pts.place(x=140, y=200)

#Entry Box
axis1measEntry = tk.Text(width=7, height = 11)
axis1measEntry.insert('0.0', '0\n0')
axis1measEntry.place(x=130, y=220)
axis1measEntry.bind("<Return>", recalculate)
axis1measEntry.bind('<FocusOut>', recalculate)
usefulVariables['axis1measEntry'] = axis1measEntry
usefulVariables['axis1inputs'] = [0, 0]

#Warning
axis1warning = tk.Label(root, text='Equally Spaced\nMeasurements', bd=0, font=FONT)
axis1warning.place(x=120, y=405)

#Corner Guide
corner1 = tk.Canvas(root, width=50, height=100)
corner1.configure(bd=0, highlightthickness=0)
corner1.create_line(25,40,25,70,width=3)
corner1.create_polygon(20,70,30,70,25,80, fill='black')
corner1.create_text(25,25, text='Corner', font='Calibri 13 bold')
corner1.place(x=60, y=200)

### Axis 2 measurement entries/ labels ###

#Label
axis2pts = tk.Label(root, text='Axis 2', bd=0, font=FONT)
axis2pts.place(x=550, y=200)

#Entry Box
axis2measEntry = tk.Text(width=7, height = 11)
axis2measEntry.insert('0.0', '0\n0')
axis2measEntry.place(x=540, y=220)
axis2measEntry.bind("<Return>", recalculate)
axis2measEntry.bind('<FocusOut>', recalculate)
usefulVariables['axis2measEntry'] = axis2measEntry
usefulVariables['axis2inputs'] = [0, 0]

#Warning
axis2warning = tk.Label(root, text='Equally Spaced\nMeasurements', bd=0, font=FONT)
axis2warning.place(x=530, y=405)

#Corner Guide
corner2 = tk.Canvas(root, width=100, height=50)
corner2.configure(bd=0, highlightthickness=0)
corner2.create_line(55,25,75,25, width=3)
corner2.create_polygon(75,20,75,30,85,25, fill='black')
corner2.create_text(25,25, text='Corner', font='Calibri 13 bold')
corner2.place(x=615, y=200)

### Measurement Units ###

#Label
measDropdownLabel = tk.Label(root, text='Meas Units:', bd=0, font=FONT)
measDropdownLabel.place(x=298, y=420)

#Dropdown Menu
measUnitList = ['\u03BCm', 'Thousandths', 'Inches'] # \u03BC displays as mu
defaultMeas = tk.StringVar(root, measUnitList[0])
measUnits = tk.OptionMenu(root, defaultMeas, *measUnitList)
measUnits.configure(width=12, bg='white')
measUnits.place(x=385, y=410)
usefulVariables['defaultMeas'] = defaultMeas

### Distance Units ###

#Label
distDropdownLabel = tk.Label(root, text='Dist Units:', bd=0, font=FONT)
distDropdownLabel.place(x=298, y=450)

#Dropdown Menu
distUnitList = ['mm', 'in']
defaultDist = tk.StringVar(root, distUnitList[0])
distUnits = tk.OptionMenu(root, defaultDist, *distUnitList)
distUnits.configure(width=12, bg='white')
distUnits.place(x=385, y=440)
usefulVariables['defaultDist'] = defaultDist

### Order Number Box ###

#Label
orderNumLabel = tk.Label(root, text='Order Number:', bd=0, font=FONT)
orderNumLabel.place(x=114, y=480)

#Entry Box
orderNum = tk.StringVar()
orderNumBox = tk.Entry(root, textvariable=orderNum, font=FONT, width=24)
orderNumBox.place(x=200, y=480)
orderNum.trace_add('write', order_num_update)
usefulVariables['orderNum'] = orderNum

### Customer Name Box ###

#Label
custNameLabel = tk.Label(root, text='Customer Name:', bd=0, font=FONT)
custNameLabel.place(x=107, y=510)

#Entry Box
custName = tk.StringVar()
custNameBox = tk.Entry(root, text=custName, font=FONT, width=24)
custNameBox.place(x=200, y=510)
usefulVariables['custName'] = custName

### Alignment Part Number ###

#Label
alignmentNumLabel = tk.Label(root, text='Alignment Part Number:', bd=0, font=FONT)
alignmentNumLabel.place(x=65, y=540)

#Entry Box
alignmentNum = tk.StringVar()
alignmentNumBox = tk.Entry(root, textvariable=alignmentNum,
                           font=FONT, width=13, state=tk.DISABLED)
alignmentNumBox.place(x=277, y = 540)

#Drop Down
alignmentPartNums = ['PA5', 'PA10', 'PA5Z', 'PA10Z', 'NPA', 'Axis Intersection', 'Other']
defaultPartNum = tk.StringVar(root, alignmentPartNums[0])
alignmentInfo = tk.StringVar()
alignmentPartNum = tk.OptionMenu(root, defaultPartNum, *alignmentPartNums)
alignmentPartNum.configure(width=22, bg='white')
alignmentPartNum.place(x=198, y=535)
usefulVariables['APN'] = defaultPartNum
defaultPartNum.trace_add('write', toggleEntryAPN)

### Axis 1 Serial Number ###

#Label
axis1SerialLabel = tk.Label(root, text='Axis 1 Serial Number:', bd=0, font=FONT)
axis1SerialLabel.place(x=77, y=570)

#Entry Box
axis1Num = tk.StringVar()
axis1NumBox = tk.Entry(root, text=axis1Num, font=FONT, width=24)
axis1NumBox.place(x=200, y=570)
usefulVariables['axis1Num'] = axis1Num

### Axis 2 Serial Number ###

#Label
axis2SerialLabel = tk.Label(root, text='Axis 2 Serial Number:', bd=0, font=FONT)
axis2SerialLabel.place(x=77, y=600)

#Entry Box
axis2Num = tk.StringVar()
axis2NumBox = tk.Entry(root, text=axis2Num, font=FONT, width=24)
axis2NumBox.place(x=200, y=600)
usefulVariables['axis2Num'] = axis2Num

### Technician Entry ###

#Label
technicianLabel = tk.Label(root, text='Technician:', bd=0, font = 'Calibri  10')
technicianLabel.place(x=432, y=480)

#Entry Box
technician = tk.StringVar()
technicianBox = tk.Entry(root, text=technician, font=FONT, width=24)
technicianBox.place(x=500, y=480)
usefulVariables['technician'] = technician

### Date ###

#Label
dateLabel = tk.Label(root, text='Date:', bd=0, font=FONT)
dateLabel.place(x=467, y=510)

#Entry Box
today = date.today().strftime('%Y-%b-%d')
date_used = tk.StringVar(root, today)
dateBox = tk.Entry(root, text=date_used, font=FONT, width=24)
dateBox.place(x=500, y=510)
usefulVariables['dateUsed'] = date_used

### Artifact Asset ###

#Label
artAssetLabel = tk.Label(root, text='Artifact Asset #:', bd=0, font=FONT)
artAssetLabel.place(x=410, y=540)

#Entry Box
artAsset = tk.StringVar()
artAssetBox = tk.Entry(root, text=artAsset, font=FONT, width=24)
artAssetBox.place(x=500, y=540)
usefulVariables['artAsset'] = artAsset

### Indicator Asset # ###

#Label
indAssetLabel = tk.Label(root, text='Indicator Asset #:', bd=0, font=FONT)
indAssetLabel.place(x=401, y=570)

#Entry Box
indAsset = tk.StringVar()
indAssetBox = tk.Entry(root, text=indAsset, font=FONT, width=24)
indAssetBox.place(x=500, y=570)
usefulVariables['indAsset'] = indAsset

### Output Units ###

#Label
outUnitsLabel = tk.Label(root, text='Output Units:', bd=0, font=FONT)
outUnitsLabel.place(x=423, y=600)

#Drop Down
outUnits = ['arcsecs', '\u03BCrads', '\u03BCm']
outUnit = tk.StringVar(root, outUnits[0])
outUnitsBox = tk.OptionMenu(root, outUnit, *outUnits)
outUnitsBox.configure(width=9, bg='white')
outUnitsBox.place(x=498, y=595)
outUnit.trace_add('write', output_units)
outUnit.trace_add('write', toggleEntryAPN)
outUnit.trace_add('write', recalculate)
usefulVariables['outUnit'] = outUnit

### Display Orthogonality Value ###

#Initiate and store values from recalculate here for use in createPlot
eq1 = tk.StringVar()
usefulVariables['eq1'] = eq1
eq2 = tk.StringVar()
usefulVariables['eq2'] = eq2
meas1 = tk.StringVar()
usefulVariables['meas1'] = meas1
meas2 = tk.StringVar()
usefulVariables['meas2'] = meas2

#Value
orthoValue = tk.StringVar(root, '0.0')
orthoValueLabel = tk.Label(root, text=orthoValue.get(), bd=0,
                           font = 'Calibri 30', fg = 'red', bg='white')
orthoValueLabel.place(x=430, y=325)
usefulVariables['orthoValue'] = orthoValue

#Units
orthoUnit = tk.StringVar(root, outUnits[0])
orthoUnits = tk.Label(root, text=orthoUnit.get(), bd=0, font=FONT,
                      bg='white', width=10, anchor=tk.CENTER)
orthoUnits.place(x=422, y=370)

### Plot Save Location ###

#Label
saveSpotLabel = tk.Label(root, text='Plot Save Location:', bd=0, font=FONT)
saveSpotLabel.place(x=91, y=630)

#Entry Box
saveSpot = tk.StringVar()
saveSpotBox = tk.Entry(root, text=saveSpot, font=FONT, width=55)
saveSpotBox.place(x=200, y=630)
usefulVariables['saveSpot'] = saveSpot

### Browse Button For Plot Save Location ###
browseButton = tk.Button(root, text='Browse', command = browse, font=FONT, width=9, bg='white')
browseButton.place(x=600, y=627)

### Comments ###

#Label
commentLabel = tk.Label(root, text='Comments:', bd=0, font=FONT)
commentLabel.place(x=134, y=660)

#Entry Box
comment = tk.StringVar()
commentBox = tk.Entry(root, text=comment, font=FONT, width=55)
commentBox.place(x=200, y=660)
usefulVariables['comment'] = comment

### Output Type ###

#Label
typeLabel = tk.Label(root, text='Output Type:', bd=0, font=FONT)
typeLabel.place(x=125, y=690)

#Drop Down
outTypeLabels = ['Plot', 'Form']
outTypeLabel = tk.StringVar(root, outTypeLabels[0])
outType = tk.OptionMenu(root, outTypeLabel, *outTypeLabels)
outType.configure(width=6, bg='white')
outType.place(x=200, y=685)
#Run this to set the initial value of usefulVariables['alignmentInfo']
toggleEntryAPN()

### Create Document Button ###
makeDoc = tk.Button(root, text='Create Document', width=15, bg='white', command=create_doc)
makeDoc.place(x=290, y=687)

### Reset Button ###
resetButton = tk.Button(root, text='Reset', width=10, bg='white', command=reset)
resetButton.place(x=415, y=687)

### Exit Button ###
exitButton = tk.Button(root, text='Exit', bg='white', width=10, command= lambda : my_exit(root))
exitButton.place(x=508, y=687)

root.mainloop()
