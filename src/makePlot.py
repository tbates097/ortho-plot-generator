'''Plotting helpers.'''
import math
import os
import matplotlib.pyplot as plt
import matplotlib.image as image

class AerotechFormat:
    '''Output fig, ax1, ax2, ax3, ax4'''
    def makeTemplate(self):
        plt.rcParams.update({'font.size': 12})
        ######################################################################
        # Plotting Begins
        ######################################################################
        rows = 8
        cols = 3

        # OVERALL PLOT SETTINGS - Match MATLAB US Letter portrait
        fig, ax = plt.subplots()
        fig.set_size_inches(8.5, 11)  # US Letter portrait
        plt.subplots_adjust(left=0.1, right=0.9, bottom=0.05, top=0.95)
        ax.axis('off')

        # AEROTECH LOGO HEADER - Match MATLAB logo positioning
        script_dir = os.path.dirname(os.path.abspath(__file__))
        logo_path = os.path.join(script_dir, "AERO_LogoNoTagline-RGB.png")
        logo = image.imread(logo_path, format='png')
        ax0 = plt.subplot2grid((rows, cols), (0, 0), rowspan=1, colspan=3)
        ax0.imshow(logo) # Plotting imported image
        ax0.axis('off') # Hiding axes from image
        # Position logo like MATLAB: [0.275, 0.91, 0.45, 0.085]
        ax0.set_position([0.275, 0.91, 0.45, 0.085])

        # MAIN PLOT - Match MATLAB subplot layout
        ax1 = plt.subplot2grid((rows, cols), (1, 0), rowspan=5, colspan=3)
        ax1.spines['top'].set_visible(True)  # Match MATLAB
        ax1.spines['right'].set_visible(True)  # Match MATLAB
        ax1.grid(True)

        # TEXT BOX 1 - Results
        ax2 = plt.subplot2grid((rows, cols), (6, 0), rowspan=2, colspan=1)
        ax2.text(0.01, 0.90, 'Results', color='black', weight='bold', size=9)
        ax2.text(0.02, 0.2, 'Aerotech Inc.,', color='red', weight='bold', size=7)
        ax2.text(0.02, 0.1, 'Proprietary and Confidential', color='red', weight='bold', size=7)
        ax2.axes.get_xaxis().set_ticks([])
        ax2.axes.get_yaxis().set_ticks([])

        # TEXT BOX 2 - Comments
        ax3 = plt.subplot2grid((rows, cols), (6, 1), rowspan=2, colspan=1)
        ax3.text(0.01, 0.90, 'Comments', color='black', weight='bold', size=9)
        ax3.axes.get_xaxis().set_ticks([])
        ax3.axes.get_yaxis().set_ticks([])

        # TEXT BOX 3 - Test Conditions
        ax4 = plt.subplot2grid((rows, cols), (6, 2), rowspan=2, colspan=1)
        ax4.text(0.01, 0.90, 'Test Conditions', color='black', weight='bold', size=9)
        ax4.axes.get_xaxis().set_ticks([])
        ax4.axes.get_yaxis().set_ticks([])

        return fig, ax1, ax2, ax3, ax4

def makePlot(usefulVariables):
    '''Make math variables easier to access.'''
    axis1 = usefulVariables['axis1inputs']
    distVals1 = usefulVariables['meas1'].get()[1:-1].split(', ')
    eq1 = usefulVariables['eq1'].get()[1:-1]

    axis1dist = usefulVariables['axis1dist'].get()
    axis2dist = usefulVariables['axis2dist'].get()
    measurementDist = axis1dist if float(axis1dist) < float(axis2dist) else axis2dist
    usefulVariables['measDist'] = measurementDist

    if eq1[0] == ' ': # Eliminate the extra space before the slope value.
        eq1 = eq1[1:]
    eq1 = eq1.split(' ')
    eq1[0] = float(eq1[0])
    if eq1[1] == '': #If the intercept is at 0 the initial value is an empty string, which breaks the math
        eq1[1] = 0.0
    else:
        eq1[1] = float(eq1[1])
    axis1meas = []
    fitLine1 = []
    for i, axisval in enumerate(axis1):
        axis1meas.append(float(axisval))
        fitLine1.append(eq1[0] * float(distVals1[i]) + eq1[1])

    axis2 = usefulVariables['axis2inputs']
    distVals2 = usefulVariables['meas2'].get()[1:-1].split(', ')
    eq2 = usefulVariables['eq2'].get()[1:-1]
    if eq2[0] == ' ': #Sometimes it adds an extra space before the slope value for some reason.
        eq2 = eq2[1:]
    eq2 = eq2.split(' ')
    eq2[0] = float(eq2[0])
    if eq2[1] == '': #If the intercept is at 0 the initial value is an empty string, which breaks the math
        eq2[1] = 0.0
    else:
        eq2[1] = float(eq2[1])
    axis2meas = []
    fitLine2 = []
    for i, value in enumerate(axis2):
        axis2meas.append(float(value))
        fitLine2.append(eq2[0] * float(distVals2[i]) + eq2[1])

    #Convert the data to graph it properly - Match MATLAB normalization
    first1 = float(fitLine1[0])
    for i in range(len(axis1meas)):
        distVals1[i] = float(distVals1[i])
        axis1meas[i] = axis1meas[i] - first1
        fitLine1[i] = fitLine1[i] - first1
        axis1meas[i] = axis1meas[i] - eq1[0]*distVals1[i]
        fitLine1[i] = fitLine1[i] - eq1[0]*distVals1[i]

    first2 = float(fitLine2[0])
    for i in range(len(axis2meas)):
        distVals2[i] = float(distVals2[i])
        axis2meas[i] = axis2meas[i] - first2
        fitLine2[i] = fitLine2[i] - first2
        axis2meas[i] = axis2meas[i] - eq1[0]*distVals2[i]
        fitLine2[i] = fitLine2[i] - eq1[0]*distVals2[i]

    #Calculate how much to exaggerate the error - Match MATLAB formula exactly
    ratio = max(max(map(abs, axis1meas))/max(map(abs, distVals1)), max(map(abs, axis2meas))/max(map(abs, distVals2)))
    exag = 10**(math.floor(abs(math.log10(ratio*3))))

    # Apply exaggeration like MATLAB
    fitLine1 = [i*exag for i in fitLine1]
    fitLine2 = [i*exag for i in fitLine2]
    axis1meas = [i*exag for i in axis1meas]
    axis2meas = [i*exag for i in axis2meas]

    errString = f'Error Exaggerated {exag:.0f}X'

    fig, ax1, ax2, ax3, ax4 = AerotechFormat().makeTemplate()

    #Format the plot - Match MATLAB exactly
    ax1.grid(True)
    ax1.set_xticklabels([])
    ax1.set_yticklabels([])
    ax1.spines['top'].set_visible(True)
    ax1.spines['right'].set_visible(True)
    ax1.tick_params(length=0)

    # Add title and labels like MATLAB
    ax1.set_title('Axis Alignment', fontsize=14)
    ax1.set_xlabel('Direction 1')
    ax1.set_ylabel('Direction 2')

    # Calculate axis limits exactly like MATLAB
    xAxSize = math.floor(max(distVals1)*1.75/10)*10
    yAxSize = math.floor(max(distVals2)*1.75/10)*10
    
    ax1.set_xlim([-0.5*(xAxSize-max(distVals1)), 0.5*(xAxSize-max(distVals1))+max(distVals1)])
    ax1.set_ylim([-0.5*(yAxSize-max(distVals2)), 0.5*(yAxSize-max(distVals2))+max(distVals2)])

    #Put all of the data on the graph exactly like MATLAB
    # Points: gray 'x' markers with no line
    ax1.plot(distVals1, axis1meas, color='gray', marker='x', linewidth=0, markersize=6)
    ax1.plot(axis2meas, distVals2, color='gray', marker='x', linewidth=0, markersize=6)
    
    # Best-fit lines: red and blue
    ax1.plot(distVals1, fitLine1, color='red', linewidth=2)
    ax1.plot(fitLine2, distVals2, color='blue', linewidth=2)
    
    # Error exaggeration text with white background like MATLAB
    ax1.text(0.4*xAxSize, 0.7*yAxSize, errString, 
             bbox=dict(boxstyle="round,pad=0.3", facecolor="white", edgecolor="none"))

    #Add ortho value to the first box - Match MATLAB format
    ax2.text(0.02, 0.8, 'Orthogonality = '
             + usefulVariables['orthoValue'].get() + ' '
             + usefulVariables['outUnit'].get(), size=8)
    ax2.get_xaxis().set_visible(False)
    ax2.get_yaxis().set_visible(False)

    #Create strings to add to the second box - Match MATLAB exactly
    ax1text = 'Axis 1 Serial Number: ' + usefulVariables['axis1Num'].get()
    ax2text = 'Axis 2 Serial Number: ' + usefulVariables['axis2Num'].get()
    orderNumText = 'Order Number: ' + usefulVariables['orderNum'].get()
    custNameText = 'Customer Name: ' + usefulVariables['custName'].get()
    APNText = 'Alignment Part Number: ' + usefulVariables['APN'].get()
    
    # Add comments like MATLAB
    comments = usefulVariables['comment'].get()
    
    # Position text like MATLAB with fixed spacing
    yval = 0.8
    ax3.text(0.02, yval, ax1text, size=8)
    yval -= 0.1
    ax3.text(0.02, yval, ax2text, size=8)
    yval -= 0.1
    ax3.text(0.02, yval, orderNumText, size=8)
    yval -= 0.1
    ax3.text(0.02, yval, custNameText, size=8)
    yval -= 0.1
    ax3.text(0.02, yval, APNText, size=8)
    yval -= 0.1
    
    # Add comments with line wrapping like MATLAB
    if comments:
        while len(comments) > 40:
            part = comments[:40]
            ax3.text(0.02, yval, part, size=8)
            comments = comments[40:]
            yval -= 0.08
        if comments:
            ax3.text(0.02, yval, comments, size=8)

    #Add values to third box - Match MATLAB exactly
    ax4.text(0.02, 0.8, 'Technician: ' + usefulVariables['technician'].get(), size=8)
    ax4.text(0.02, 0.7, 'Date: ' + usefulVariables['dateUsed'].get(), size=8)
    ax4.text(0.02, 0.6, 'Artifact Asset Number: ' + usefulVariables['artAsset'].get(), size=8)
    ax4.text(0.02, 0.5, 'Indicator Asset Number: ' + usefulVariables['indAsset'].get(), size=8)
    ax4.text(0.02, 0.4, 'Measurement Distance: ' + usefulVariables['measDist'], size=8)
    
    # Add alignment info like MATLAB with proper text wrapping
    AIT = usefulVariables['alignmentInfo'].get()
    if AIT:
        # Start at a higher position and distribute text better
        yval = 0.25
        
        if len(AIT) > 40:
            # Try to split at semicolon like MATLAB
            if ';' in AIT:
                index = AIT.index(';')
                first_part = AIT[:index+1]
                second_part = AIT[index+1:].strip()
                
                # Add first part
                ax4.text(0.02, yval, first_part, size=8)
                yval -= 0.12
                
                # Add second part if it exists, with proper wrapping
                if second_part:
                    # Wrap the second part if it's too long
                    if len(second_part) > 35:
                        # First try to break after the word "total" if it exists
                        if 'total' in second_part:
                            total_index = second_part.index('total') + 5  # +5 to include "total"
                            if total_index < len(second_part):
                                part1 = second_part[:total_index]
                                part2 = second_part[total_index:].strip()
                                
                                ax4.text(0.02, yval, part1, size=8)
                                yval -= 0.07
                                
                                if part2:
                                    ax4.text(0.02, yval, part2, size=8)
                            else:
                                ax4.text(0.02, yval, second_part, size=8)
                        else:
                            # Fallback: Find a good break point
                            break_point = 35
                            for i in range(30, 35):
                                if second_part[i] in ' ,;.':
                                    break_point = i + 1
                                    break
                            
                            part1 = second_part[:break_point]
                            part2 = second_part[break_point:].strip()
                            
                            ax4.text(0.02, yval, part1, size=8)
                            yval -= 0.07
                            
                            if part2:
                                ax4.text(0.02, yval, part2, size=8)
                    else:
                        ax4.text(0.02, yval, second_part, size=8)
            else:
                # Fallback: wrap at 35 characters with proper line breaks
                while len(AIT) > 35:
                    # First try to break after the word "total" if it exists
                    if 'total' in AIT[:40]:  # Check first 40 characters
                        total_index = AIT.index('total') + 5  # +5 to include "total"
                        if total_index <= 40:  # Make sure it's within our limit
                            break_point = total_index
                        else:
                            # Find a good break point (space or punctuation)
                            break_point = 35
                            for i in range(30, 35):
                                if AIT[i] in ' ,;.':
                                    break_point = i + 1
                                    break
                    else:
                        # Find a good break point (space or punctuation)
                        break_point = 35
                        for i in range(30, 35):
                            if AIT[i] in ' ,;.':
                                break_point = i + 1
                                break
                    
                    part = AIT[:break_point]
                    ax4.text(0.02, yval, part, size=8)
                    yval -= 0.12
                    AIT = AIT[break_point:].strip()
                
                # Add remaining text
                if AIT:
                    ax4.text(0.02, yval, AIT, size=8)
        else:
            ax4.text(0.02, yval, AIT, size=8)

    # Adjust spacing to match MATLAB
    fig.subplots_adjust(wspace=0.075, hspace=0.75)
    
    # Save with high DPI like MATLAB
    fig.savefig(f"{usefulVariables['saveSpot'].get()}", format='pdf', dpi=1200)