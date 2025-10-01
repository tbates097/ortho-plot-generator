import os
from fpdf import FPDF

def makeForm(usefulVariables):
    pdf = FPDF(orientation="P", unit="mm", format="Letter")
    pdf.add_page()

    ### Heading ###
    pdf.set_font('Helvetica', 'B', 20)
    script_dir = os.path.dirname(os.path.abspath(__file__))
    logo_path = os.path.join(script_dir, "HorizontalLOGO_black_blue.gif")
    pdf.image(logo_path, 50, 20, 120)
    pdf.set_xy(10, 40)
    pdf.cell(200, 10, 'Stage Alignment Form', ln = 1, align = 'C')

    ### Customer Name & Order Number ###

    pdf.set_xy(25, 70)
    pdf.set_font('Helvetica', 'B', 16)
    pdf.cell(47, 8, 'Customer Name: ')
    pdf.set_font('Helvetica', '', 16)
    pdf.cell(150, 8, usefulVariables['custName'].get(), ln=1)

    pdf.set_xy(25, 78)
    pdf.set_font('Helvetica', 'B', 16)
    pdf.cell(70, 8, 'Customer Order Number: ')
    pdf.set_font('Helvetica', '', 16)
    pdf.cell(150, 8, usefulVariables['orderNum'].get(), ln=1)

    ### Alignment Part/ Axes ###

    pdf.set_xy(25, 94)
    pdf.set_font('Helvetica', 'B', 16)
    pdf.cell(67, 8, 'Alignment Part Number: ')
    pdf.set_font('Helvetica', '', 16)
    pdf.cell(150, 8, usefulVariables['APN'].get(), ln=1)

    pdf.set_xy(25, 102)
    pdf.set_font('Helvetica', 'B', 16)
    pdf.cell(60, 8, 'Axis 1 Serial Number: ')
    pdf.set_font('Helvetica', '', 16)
    pdf.cell(150, 8, usefulVariables['axis1Num'].get())

    pdf.set_xy(25, 110)
    pdf.set_font('Helvetica', 'B', 16)
    pdf.cell(60, 8, 'Axis 2 Serial Number: ')
    pdf.set_font('Helvetica', '', 16)
    pdf.cell(150, 8, usefulVariables['axis2Num'].get())

    ### square artifact / indicator asset number ###
    pdf.set_xy(25, 126)
    pdf.set_font('Helvetica', 'B', 16)
    pdf.cell(84, 8, 'Square Artifact Asset Number: ')
    pdf.set_font('Helvetica', '', 16)
    pdf.cell(150, 8, usefulVariables['artAsset'].get())

    pdf.set_xy(25, 134)
    pdf.set_font('Helvetica', 'B', 16)
    pdf.cell(67, 8, 'Indicator Asset Number: ')
    pdf.set_font('Helvetica', '', 16)
    pdf.cell(150, 8, usefulVariables['indAsset'].get())

    ### Technician / Date ###

    pdf.set_xy(25, 150)
    pdf.set_font('Helvetica', 'B', 16)
    pdf.cell(34, 8, 'Technician: ')
    pdf.set_font('Helvetica', '', 16)
    pdf.cell(150, 8, usefulVariables['technician'].get())

    pdf.set_xy(25, 158)
    pdf.set_font('Helvetica', 'B', 16)
    pdf.cell(16, 8, 'Date: ')
    pdf.set_font('Helvetica', '', 16)
    pdf.cell(150, 8, usefulVariables['dateUsed'].get())

    ### Comments ###
    pdf.set_xy(25, 174)
    pdf.cell(170, 8, usefulVariables['comment'].get())

    ### AlignmentInfo ###
    if usefulVariables['alignmentInfo'].get() != '':
        pdf.set_font('Helvetica', '', 16)
        if len(usefulVariables['alignmentInfo'].get()) > 40:
            index = usefulVariables['alignmentInfo'].get().index(';')
            first = usefulVariables['alignmentInfo'].get()[:index+21]
            second = usefulVariables['alignmentInfo'].get()[index+22:]
            pdf.set_xy(25, 220)
            pdf.cell(120, 8, first)
            pdf.set_xy(25, 228)
            pdf.cell(120, 8, second)
        else:
            pdf.set_xy(25, 220)
            pdf.cell(120, 8, usefulVariables['alignmentInfo'].get())

    ### Footer ###
    pdf.set_xy(25, 250)
    pdf.set_font('Helvetica', '', 12)
    pdf.cell(170, 3, 'Aerotech Inc. | Proprietary and Confidential', align='C', ln=1)
    pdf.set_xy(25, 255)
    pdf.cell(170, 3, 'www.aerotech.com', align = 'C')

    pdf.output(usefulVariables['saveSpot'].get())
