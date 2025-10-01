function CreateOrthoDoc(inputs)

%Create ortho text document

%Requires the following input structure
    %inputs.custName - customer name
    %inputs.orderNum - order number (string)
    %inputs.alignNum - alignment part number (string)
    %inputs.serialNum1 - axis 1 serial number (string)
    %inputs.serialNum2 - axis 2 serial number (string)
    %inputs.technician - technician
    %inputs.date - date (string)
    %inputs.artifactAssetNum - artifact asset number (string)
    %inputs.indAssetNum - indicator asset number (string)
    %inputs.comments - string of comments
    %inputs.plotSave - file path and name for pdf plot


%Set the body text
txt(1) = {sprintf('\\bfCustomer Name:\\rm %s',inputs.custName)};
txt(2) = {sprintf('\\bfCustomer Order Number:\\rm %s',inputs.orderNum)};
txt(4) = {sprintf('\\bfAlignment Part Number:\\rm %s',inputs.alignNum)};
txt(5) = {sprintf('\\bfAxis 1 Serial Number:\\rm %s',inputs.serialNum1)};
txt(6) = {sprintf('\\bfAxis 2 Serial Number:\\rm %s',inputs.serialNum2)};
txt(8) = {sprintf('\\bfSquare Artifact Asset Number:\\rm %s',inputs.artifactAssetNum)};
txt(9) = {sprintf('\\bfIndicator Asset Number:\\rm %s',inputs.indAssetNum)};
txt(11) = {sprintf('\\bfTechnician:\\rm %s',inputs.technician)};
txt(12) = {sprintf('\\bfDate:\\rm %s',inputs.date)};
txt(14) = {inputs.comments};

%Create the figure
orthoDoc = figure('Name','orthoDoc','PaperType','usletter','PaperPositionMode','auto','PaperOrientation','portrait','Position',[270 160 850 1000]);
set(orthoDoc,'Visible','off');

%Aerotech logo
lg = subplot(12,1,1);
hold on;
logo = imread('HorizontalLOGO_black_blue.bmp');
image([15 80],[10 0],logo);
axis off
xlim([0 100])
ylim([0 10])

%Document title
titleBox = annotation('textbox', [0.1 0.75 0.8 0.1],'linestyle','none');
set(titleBox,'Fontname','arial','FontSize',18,'FontWeight','bold','HorizontalAlignment','center');
set(titleBox,'String','Stage Alignment Form');

%Body of document
bodyText = annotation('textbox', [0.15 0.3 0.7 0.45],'LineStyle','none','VerticalAlignment','top');
set(bodyText,'Fontname','arial','FontSize',16);
set(bodyText,'String',txt);

%Notes
if ~isempty(strfind(inputs.alignNum,'10'))
    notes(1) = {'PA10: Orthogonaility <= 10 arcsec; for travels <150mm total measurement <= 7µm'};
    notes(2) = {'<= denotes "less than or equal to", < denotes "less than"'};
elseif ~isempty(strfind(inputs.alignNum,'5'))
    notes(1) = {'PA5: Orthogonaility <= 5 arcsec; for travels <150mm total measurement <= 3µm'};
    notes(2) = {'<= denotes "less than or equal to", < denotes "less than"'};
elseif ~isempty(strfind(inputs.alignNum,'NPA'))
    notes(1) = {'NPA: Non-Precision Assembly'};
else
    notes(1) = {' '};
end

notesText = annotation('textbox',[0.15 0.1 0.7 0.2],'linestyle','none');
set(notesText,'Fontname','arial','FontSize',12);
set(notesText,'String',notes);

%Footer
footer(1) = {'Aerotech Inc., Proprietary and Confidential'};
footer(2) = {'www.aerotech.com'};
footerText = annotation('textbox',[0.15 0.05 0.7 0.05],'linestyle','none');
set(footerText,'Fontname','arial','FontSize',10,'HorizontalAlignment','center');
set(footerText,'String',footer);

%Save as pdf
print(orthoDoc,'-dpdf',inputs.plotSave);

%Close the plot
close(orthoDoc)