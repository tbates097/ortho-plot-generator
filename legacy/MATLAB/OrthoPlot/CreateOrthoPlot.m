function CreateOrthoPlot(inputs)

%Requires the following input structure
    %inputs.pos1 - positions where the axis 1 measurements were taken
    %inputs.pos2 - positions where the axis 2 measurements were taken
    %inputs.meas1 - measurements for axis 1
    %inputs.meas2 - measurements for axis 2
    %inputs.posScale - scale factor from pos units to mm (units/mm)
    %inputs.measScale - scale factor from meas units to mm (units/mm)
    %inputs.posUnits - text label for position units
    %inputs.measUnits - text label for measurement units
    %inputs.errUnits - text label for error units
    %inputs.errConv - conversion factor from arcsec to error units (units/arcsec)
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
    
%Normalize measurements and calculate best fit lines
pos1 = (inputs.pos1 - inputs.pos1(1))/inputs.posScale; %mm
pos2 = (inputs.pos2 - inputs.pos2(1))/inputs.posScale; %mm
meas1 = (inputs.meas1 - inputs.meas1(1))'/inputs.measScale; %mm
meas2 = (inputs.meas2 - inputs.meas2(1))'/inputs.measScale; %mm
coef1 = polyfit(pos1,meas1,1);
coef2 = polyfit(pos2,meas2,1);
fitLine1 = polyval(coef1,pos1);
fitLine2 = polyval(coef2,pos2);

%Calculate the ortho
ang1 = atand(coef1(1))*3600; %arcsec
ang2 = atand(coef2(1))*3600; %arcsec
ortho = ang1 + ang2; %arcsec
measLength = min([max(pos1)-min(pos1),max(pos2)-min(pos2)]); %mm

%Now convert everything back to the output units
%Decided to leave the position and measurements in metric for now
% pos1 = pos1*inputs.posScale; %position units
% pos2 = pos2*inputs.posScale; %position units
% meas1 = meas1*inputs.measScale; %measurement units
% meas2 = meas2*inputs.measScale; %measurement units
ortho = abs(ortho*inputs.errConv); %error units

%Now shift everything so that each best fit line starts at (0,0)
meas1 = meas1 - fitLine1(1);
fitLine1 = fitLine1 - fitLine1(1);
meas2 = meas2 - fitLine2(1);
fitLine2 = fitLine2 - fitLine2(1);

%Rotate so that the axis 1 line is always straight
meas1 = meas1 - coef1(1)*pos1;
fitLine1 = fitLine1 - coef1(1)*pos1;
meas2 = meas2 - coef1(1)*pos2;
fitLine2 = fitLine2 - coef1(1)*pos2;

%Determine how much to exagerate the plot
%Make sure that the error is no more than 33% of the travel length when
%plotted.
ratio = max([max(abs(meas1))/max(abs(pos2)) max(abs(meas2))/max(abs(pos1))]);
exag = 10^floor(abs(log10(ratio*3)));

%Plot the data
%Firt create the Aerotech logo
orthoFig = figure('PaperType','usletter','PaperPositionMode','auto','PaperOrientation','portrait','Position',[100,100,850,1000]);
set(orthoFig,'Visible','off');
lg = subplot(7,1,1);
plot([0 100],[0 10],'Visible','off');
hold on;
logo = imread('HorizontalLOGO_black_blue.bmp');
image([25 75],[10 0],logo);
hold off;
axis off

%Create the plot
subplot(7,1,[2 7])
%Plot the points
plot(pos1,meas1*exag,'x','color',[0.5 0.5 0.5]);
hold on
plot(meas2*exag,pos2,'x','color',[0.5 0.5 0.5]);
%Now plot the best-fit lines
plot(pos1,fitLine1*exag,'r','linewidth',2);
plot(fitLine2*exag,pos2,'b','linewidth',2);
grid on

%Set the limits so it looks right
xAxSize = floor(max(pos1)*1.75/10)*10;
xlim([-.5*(xAxSize-max(pos1)) .5*(xAxSize-max(pos1))+max(pos1)]);
yAxSize = floor(max(pos2)*1.75/10)*10;
ylim([-.5*(yAxSize-max(pos2)) .5*(yAxSize-max(pos2))+max(pos2)]);

%Annotate
title('Axis Alignment','FontSize',14);
%**Decided to leave the position units as mm for now
% xlabel(sprintf('Direction 1 (%s)',inputs.posUnits));
% ylabel(sprintf('Direction 2 (%s)',inputs.posUnits));
xlabel('Direction 1');
ylabel('Direction 2');
set(gca,'XTickLabel',{},'YTickLabel',{});
grid on
text(0.4*xAxSize,0.7*yAxSize,sprintf('Error Exaggerated %1.0fX',exag),'BackgroundColor',[1 1 1]);
[textBox1, textBox2, textBox3] = AerotechFooter(orthoFig);

%Fill out footer text boxes
txt1(1) = {'\bfResults\rm'};
txt1(3) = {sprintf('Orthogonality = %1.1f %s',ortho,inputs.errUnits)};
txt1(10) = {'\bf\color{red}Aerotech Inc.,'};
txt1(11) = {'\bf\color{red}Proprietary and Confidential'};
%add results information to text box 1
set(textBox1, 'String', txt1);

txt2(1) = {'\bfComments\rm'};
txt2(3) = {sprintf('Axis 1 Serial Number: %s',inputs.serialNum1)};
txt2(4) = {sprintf('Axis 2 Serial Number: %s',inputs.serialNum2)};
txt2(5) = {sprintf('Order Number: %s',inputs.orderNum)};
txt2(6) = {sprintf('Customer Name: %s',inputs.custName)};
txt2(7) = {sprintf('Alignment Part Number: %s',inputs.alignNum)};
txt2(9) = {inputs.comments};
%add results information to text box 2
set(textBox2, 'String', txt2);

%create cell array of strings for text box 3
txt3(1) = {'\bfTest Conditions\rm'};
txt3(3) = {sprintf('Technician: %s',inputs.technician)};
txt3(4) = {sprintf('Date: %s',inputs.date)};
txt3(5) = {sprintf('Artifact Asset Number: %s',inputs.artifactAssetNum)};
txt3(6) = {sprintf('Indicator Asset Number: %s',inputs.indAssetNum)};
%Logic to determine if output is angular or linear
if strcmpi(inputs.errUnits,'µm')
    %Added 24.May.2017 - M. Shoupe
    txt3(7) = {sprintf('Measurement Distance: %1.0f mm',measLength)};
    %linear units
    if ~isempty(strfind(inputs.alignNum,'10'))
        txt3(9) = {'PA10: Orthogonaility <= 7µm over'};
        txt3(10) = {'           measurement distance'};
    elseif ~isempty(strfind(inputs.alignNum,'5'))
        txt3(9) = {'PA5: Orthogonaility <= 3µm over'};
        txt3(10) = {'         measurement distance'};
    elseif ~isempty(strfind(inputs.alignNum,'NPA'))
        txt3(9) = {'NPA: Non-Precision Alignment'};
    end
elseif strcmpi(inputs.errUnits,'arcsec')
    %arcsec
    if ~isempty(strfind(inputs.alignNum,'10'))
        txt3(8) = {'PA10: Orthogonaility <=10 arcsec'};
    elseif ~isempty(strfind(inputs.alignNum,'5'))
        txt3(8) = {'PA5: Orthogonaility <=5 arcsec'};
    elseif ~isempty(strfind(inputs.alignNum,'NPA'))
        txt3(8) = {'NPA: Non-Precision Alignment'};
    end
else
    %µrad
    if ~isempty(strfind(inputs.alignNum,'10'))
        txt3(8) = {'PA10: Orthogonaility <=50 µrad'};
    elseif ~isempty(strfind(inputs.alignNum,'5'))
        txt3(8) = {'PA5: Orthogonaility <=25 µrad'};
    elseif ~isempty(strfind(inputs.alignNum,'NPA'))
        txt3(8) = {'NPA: Non-Precision Alignment'};
    end
end
%add results information to text box 3
set(textBox3, 'String', txt3);

%move Aerotech logo to top
set(lg,'Position',[0.275 .91 .45 0.085]);

%Now save the file
print(orthoFig,'-dpdf',inputs.plotSave);

%Close the figure
close(orthoFig)