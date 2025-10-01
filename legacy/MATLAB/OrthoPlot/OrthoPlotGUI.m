function varargout = OrthoPlotGUI(varargin)
% ORTHOPLOTGUI MATLAB code for OrthoPlotGUI.fig
%      ORTHOPLOTGUI, by itself, creates a new ORTHOPLOTGUI or raises the existing
%      singleton*.
%
%      H = ORTHOPLOTGUI returns the handle to a new ORTHOPLOTGUI or the handle to
%      the existing singleton*.
%
%      ORTHOPLOTGUI('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in ORTHOPLOTGUI.M with the given input arguments.
%
%      ORTHOPLOTGUI('Property','Value',...) creates a new ORTHOPLOTGUI or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before OrthoPlotGUI_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to OrthoPlotGUI_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help OrthoPlotGUI

% Last Modified by GUIDE v2.5 28-Aug-2014 08:55:13

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @OrthoPlotGUI_OpeningFcn, ...
                   'gui_OutputFcn',  @OrthoPlotGUI_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT


% --- Executes just before OrthoPlotGUI is made visible.
function OrthoPlotGUI_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to OrthoPlotGUI (see VARARGIN)

%Initialize the GUI display
square = imread('Square.bmp');
image(square,'parent',handles.SquareDisplay);
axis off;

% Choose default command line output for OrthoPlotGUI
handles.output = hObject;

%Populate the date field automatically
set(handles.DateInput,'String',date);

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes OrthoPlotGUI wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = OrthoPlotGUI_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;



function edit1_Callback(hObject, eventdata, handles)
% hObject    handle to edit1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit1 as text
%        str2double(get(hObject,'String')) returns contents of edit1 as a double


% --- Executes during object creation, after setting all properties.
function edit1_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes during object creation, after setting all properties.
function uitable1_CreateFcn(hObject, eventdata, handles)
% hObject    handle to uitable1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called



function Dir1Input_Callback(hObject, eventdata, handles)
% hObject    handle to Dir1Input (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of Dir1Input as text
%        str2double(get(hObject,'String')) returns contents of Dir1Input as a double


% --- Executes during object creation, after setting all properties.
function Dir1Input_CreateFcn(hObject, eventdata, handles)
% hObject    handle to Dir1Input (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in CreatePlotButton.
function CreatePlotButton_Callback(hObject, eventdata, handles)
% hObject    handle to CreatePlotButton (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

%Need to populate the outputs structure here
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

%Check to see if file exists
outputs.plotSave = get(handles.PlotLocationInput,'String');
if exist(outputs.plotSave,'file')>0
    approve = questdlg('File exists, overwrite?','Overwrite?','No');
    if ~strcmp(approve,'Yes')
        return
    end
end
    
%Get the measurement vectors
outputs.meas1 = str2double(get(handles.Axis1MeasInput,'String'));
outputs.meas2 = str2double(get(handles.Axis2MeasInput,'String'));

%Create the position vectors
outputs.pos1 = linspace(0,str2double(get(handles.Axis1DistInput,'String')),length(outputs.meas1));
outputs.pos2 = linspace(0,str2double(get(handles.Axis2DistInput,'String')),length(outputs.meas2));

%Set the scales and units
if get(handles.DistUnitsInput,'Value')==1
    %mm selected
    outputs.posScale = 1;
    outputs.posUnits = 'mm';
else
    %in selected
    outputs.posScale = 1/25.4;
    outputs.posUnits = 'in';
end
switch get(handles.MeasUnitsInput,'Value')
    case 1
        %microns
        outputs.measScale = 1000;
        outputs.measUnits = '�m';
    case 2
        %thousandths
        outputs.measScale = 1000/25.4;
        outputs.measUnits = 'mils';
    case 3
        %inches
        outputs.measScale = 1/25.4;
        outputs.measUnits = 'in';
end

%Error units
unitString = get(handles.ErrorUnitInput,'String');
outputs.errUnits = unitString{get(handles.ErrorUnitInput,'Value')};
if strcmp(outputs.errUnits,'�rad')
    outputs.errConv = 4.848;
elseif strcmp(outputs.errUnits,'�m')
    %Small angle assumption for conversion to microns
    %Use the shortest leg to report the smallest linear error
    outputs.errConv = tand(1/3600)*min([str2double(get(handles.Axis1DistInput,'String')) str2double(get(handles.Axis2DistInput,'String'))])*1000*outputs.posScale;
else
    outputs.errConv = 1;
end

%Text inputs
outputs.custName = get(handles.CustNameInput,'String');
outputs.orderNum = get(handles.OrderNumInput,'String');
alignOptions = get(handles.AlignmentInput,'String');
outputs.alignNum = alignOptions{get(handles.AlignmentInput,'Value')};
if strcmpi(outputs.alignNum,'Other')
    outputs.alignNum = get(handles.AlignmentOtherInput,'String');
end
outputs.serialNum1 = get(handles.Axis1SerialNumInput,'String');
outputs.serialNum2 = get(handles.Axis2SerialNumInput,'String');
outputs.technician = get(handles.TechnicianInput,'String');
outputs.date = get(handles.DateInput,'String');
outputs.artifactAssetNum = get(handles.ArtifactAssetNumInput,'String');
outputs.indAssetNum = get(handles.IndAssetNumInput,'String');
outputs.comments = get(handles.CommentsInput,'String');

%Create plot
try 
    if get(handles.OutputTypeInput,'Value')==1
        CreateOrthoPlot(outputs);
    else
        CreateOrthoDoc(outputs);
    end
catch ME
    %Get the error
    err = ME;
    %Show error
    errordlg(err.message,'ERROR');
    return
end
%If here there must not have been any errors
button = questdlg('Plot Created Successfully','Success','OK','Open File','Open Folder','OK');
switch button
    case 'OK'
        %Do nothing
    case 'Open File'
        winopen(outputs.plotSave);
    case 'Open Folder'
        ind = strfind(outputs.plotSave,'\');
        winopen(outputs.plotSave(1:ind(end)-1));
end



function Axis2MeasInput_Callback(hObject, eventdata, handles)
% hObject    handle to Axis2MeasInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of Axis2MeasInput as text
%        str2double(get(hObject,'String')) returns contents of Axis2MeasInput as a double
updateOrtho(handles)


% --- Executes during object creation, after setting all properties.
function Axis2MeasInput_CreateFcn(hObject, eventdata, handles)
% hObject    handle to Axis2MeasInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function Axis1MeasInput_Callback(hObject, eventdata, handles)
% hObject    handle to Axis1MeasInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of Axis1MeasInput as text
%        str2double(get(hObject,'String')) returns contents of Axis1MeasInput as a double

updateOrtho(handles);


% --- Executes during object creation, after setting all properties.
function Axis1MeasInput_CreateFcn(hObject, eventdata, handles)
% hObject    handle to Axis1MeasInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
%hListener = addlistener(hObject,'String','PostSet',@(s,e) disp('hi'));



function Axis1DistInput_Callback(hObject, eventdata, handles)
% hObject    handle to Axis1DistInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of Axis1DistInput as text
%        str2double(get(hObject,'String')) returns contents of Axis1DistInput as a double

length = str2double(get(hObject,'String'));
if isnan(length)
    errordlg('Enter A Valid Number','ERROR');
    return
end

if get(handles.DistUnitsInput,'Value')==2
    length=length*25.4;
end
if length<150
    set(handles.ErrorUnitInput,'Value',3)
    set(handles.ErrorUnitInput,'Enable','off')
else
    length = str2double(get(handles.Axis2DistInput,'String'));
    if isnan(length)
        errordlg('Enter A Valid Number For Axis 2 Distance','ERROR');
        return
    end
    if get(handles.DistUnitsInput,'Value')==2
        length=length*25.4;
    end
    if length>=150
        set(handles.ErrorUnitInput,'Enable','on')
        if get(handles.ErrorUnitInput,'Value')==3
            set(handles.ErrorUnitInput,'Value',1)
        end
    end
end

updateOrtho(handles);


% --- Executes during object creation, after setting all properties.
function Axis1DistInput_CreateFcn(hObject, eventdata, handles)
% hObject    handle to Axis1DistInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function Axis2DistInput_Callback(hObject, eventdata, handles)
% hObject    handle to Axis2DistInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of Axis2DistInput as text
%        str2double(get(hObject,'String')) returns contents of Axis2DistInput as a double

length = str2double(get(hObject,'String'));
if isnan(length)
    errordlg('Enter A Valid Number','ERROR');
    return
end

if get(handles.DistUnitsInput,'Value')==2
    length=length*25.4;
end
if length<150
    set(handles.ErrorUnitInput,'Value',3)
    set(handles.ErrorUnitInput,'Enable','off')
else
    length = str2double(get(handles.Axis1DistInput,'String'));
    if isnan(length)
        errordlg('Enter A Valid Number For Axis 1 Distance','ERROR');
        return
    end
    if get(handles.DistUnitsInput,'Value')==2
        length=length*25.4;
    end
    if length>=150
        set(handles.ErrorUnitInput,'Enable','on')
        if get(handles.ErrorUnitInput,'Value')==3
            set(handles.ErrorUnitInput,'Value',1)
        end
    end
end

updateOrtho(handles);


% --- Executes during object creation, after setting all properties.
function Axis2DistInput_CreateFcn(hObject, eventdata, handles)
% hObject    handle to Axis2DistInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in MeasUnitsInput.
function MeasUnitsInput_Callback(hObject, eventdata, handles)
% hObject    handle to MeasUnitsInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns MeasUnitsInput contents as cell array
%        contents{get(hObject,'Value')} returns selected item from MeasUnitsInput
updateOrtho(handles);


% --- Executes during object creation, after setting all properties.
function MeasUnitsInput_CreateFcn(hObject, eventdata, handles)
% hObject    handle to MeasUnitsInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in DistUnitsInput.
function DistUnitsInput_Callback(hObject, eventdata, handles)
% hObject    handle to DistUnitsInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns DistUnitsInput contents as cell array
%        contents{get(hObject,'Value')} returns selected item from DistUnitsInput
updateOrtho(handles);


% --- Executes during object creation, after setting all properties.
function DistUnitsInput_CreateFcn(hObject, eventdata, handles)
% hObject    handle to DistUnitsInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in ExitButton.
function ExitButton_Callback(hObject, eventdata, handles)
% hObject    handle to ExitButton (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
close all



function CustNameInput_Callback(hObject, eventdata, handles)
% hObject    handle to CustNameInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of CustNameInput as text
%        str2double(get(hObject,'String')) returns contents of CustNameInput as a double


% --- Executes during object creation, after setting all properties.
function CustNameInput_CreateFcn(hObject, eventdata, handles)
% hObject    handle to CustNameInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function OrderNumInput_Callback(hObject, eventdata, handles)
% hObject    handle to OrderNumInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of OrderNumInput as text
%        str2double(get(hObject,'String')) returns contents of OrderNumInput as a double

orderNum = get(hObject,'String');
if ~isempty(orderNum)
    %Start the serial numbers
    set(handles.Axis1SerialNumInput,'String',sprintf('%s-A-1-1-',orderNum));
    set(handles.Axis2SerialNumInput,'String',sprintf('%s-A-1-1-',orderNum));
    
    %Try to get the customer name
%     startDir = 'Z:\Aerotech USA\03. Aerotech USA\4. Manufacturing\Customer Information';
%     tempDir = sprintf('%s\\%s000-%s999',startDir,orderNum(1:3),orderNum(1:3));
    startDir = 'O:\';
%     if exist(tempDir,'dir')>0
%         startDir = tempDir;
        tempDir = dir(startDir);
        %Try to find the customer folder in the cell array
        ind = find(not(cellfun('isempty',strfind({tempDir(:).name},orderNum))),1);
        if ~isempty(ind)
            folderName = tempDir(ind).name;
            set(handles.CustNameInput,'String',folderName(8:end));
        end
%     end
end


% --- Executes during object creation, after setting all properties.
function OrderNumInput_CreateFcn(hObject, eventdata, handles)
% hObject    handle to OrderNumInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function AlignPartNumInput_Callback(hObject, eventdata, handles)
% hObject    handle to AlignPartNumInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of AlignPartNumInput as text
%        str2double(get(hObject,'String')) returns contents of AlignPartNumInput as a double


% --- Executes during object creation, after setting all properties.
function AlignPartNumInput_CreateFcn(hObject, eventdata, handles)
% hObject    handle to AlignPartNumInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function Axis1SerialNumInput_Callback(hObject, eventdata, handles)
% hObject    handle to Axis1SerialNumInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of Axis1SerialNumInput as text
%        str2double(get(hObject,'String')) returns contents of Axis1SerialNumInput as a double


% --- Executes during object creation, after setting all properties.
function Axis1SerialNumInput_CreateFcn(hObject, eventdata, handles)
% hObject    handle to Axis1SerialNumInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function Axis2SerialNumInput_Callback(hObject, eventdata, handles)
% hObject    handle to Axis2SerialNumInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of Axis2SerialNumInput as text
%        str2double(get(hObject,'String')) returns contents of Axis2SerialNumInput as a double


% --- Executes during object creation, after setting all properties.
function Axis2SerialNumInput_CreateFcn(hObject, eventdata, handles)
% hObject    handle to Axis2SerialNumInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function TechnicianInput_Callback(hObject, eventdata, handles)
% hObject    handle to TechnicianInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of TechnicianInput as text
%        str2double(get(hObject,'String')) returns contents of TechnicianInput as a double


% --- Executes during object creation, after setting all properties.
function TechnicianInput_CreateFcn(hObject, eventdata, handles)
% hObject    handle to TechnicianInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function DateInput_Callback(hObject, eventdata, handles)
% hObject    handle to DateInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of DateInput as text
%        str2double(get(hObject,'String')) returns contents of DateInput as a double


% --- Executes during object creation, after setting all properties.
function DateInput_CreateFcn(hObject, eventdata, handles)
% hObject    handle to DateInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function ArtifactAssetNumInput_Callback(hObject, eventdata, handles)
% hObject    handle to ArtifactAssetNumInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of ArtifactAssetNumInput as text
%        str2double(get(hObject,'String')) returns contents of ArtifactAssetNumInput as a double


% --- Executes during object creation, after setting all properties.
function ArtifactAssetNumInput_CreateFcn(hObject, eventdata, handles)
% hObject    handle to ArtifactAssetNumInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function IndAssetNumInput_Callback(hObject, eventdata, handles)
% hObject    handle to IndAssetNumInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of IndAssetNumInput as text
%        str2double(get(hObject,'String')) returns contents of IndAssetNumInput as a double


% --- Executes during object creation, after setting all properties.
function IndAssetNumInput_CreateFcn(hObject, eventdata, handles)
% hObject    handle to IndAssetNumInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function PlotLocationInput_Callback(hObject, eventdata, handles)
% hObject    handle to PlotLocationInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of PlotLocationInput as text
%        str2double(get(hObject,'String')) returns contents of PlotLocationInput as a double


% --- Executes during object creation, after setting all properties.
function PlotLocationInput_CreateFcn(hObject, eventdata, handles)
% hObject    handle to PlotLocationInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in BrowseButton.
function BrowseButton_Callback(hObject, eventdata, handles)
% hObject    handle to BrowseButton (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

%Initialize the browse directory and file name
% startDir = 'Z:\Aerotech USA\03. Aerotech USA\4. Manufacturing\Customer Information';
startDir = 'O:\';
if ~isempty(get(handles.PlotLocationInput,'String'))
    %If there is already something in the plot location field, start there
    startDir = get(handles.PlotLocationInput,'String');
elseif ~isempty(get(handles.OrderNumInput,'String'))
    %If there is an order number entered, start in customer folder
    %Start by trying to browse to the customer folder
    orderNum = get(handles.OrderNumInput,'String');
%     tempDir = sprintf('%s\\%s000-%s999',startDir,orderNum(1:3),orderNum(1:3));
%     if exist(tempDir,'dir')>0
%         startDir = tempDir;
        tempDir = dir(startDir);
        %Try to find the customer folder in the cell array
        ind = find(not(cellfun('isempty',strfind({tempDir(:).name},orderNum))),1);
        if ~isempty(ind)
            startDir = sprintf('%s\\%s',startDir,tempDir(ind).name);
            tempDir = sprintf('%s\\Customer Files\\System Documentation',startDir);
%             tempDir = sprintf('%s\\System Documentation',startDir);
            if exist(tempDir,'dir')>0
                startDir = tempDir;
            end            
        end
%     end
    %Now add on the file
    %Look at the Axis 1 serial number
    if ~isempty(get(handles.Axis1SerialNumInput,'String'))
        %Get the serial number and remove the drive designation
        sNum = get(handles.Axis1SerialNumInput,'String');
        ind = strfind(sNum,'-');
        if ~isempty(ind)
            sNum = sNum(1:ind(end)-1);
        end
        startDir = sprintf('%s\\%s_Alignment.pdf',startDir,sNum);
    else
        %No serial number, use order number
        startDir = sprintf('%s\\%s-A-1-1_Alignment.pdf',startDir,orderNum);
    end
else
    %Nothing to go on, just start in Customer Information
    startDir = sprintf('%s\\Alignment.pdf',startDir);
end

%Open a browse dialog
[fName,pName] = uiputfile('*.pdf','Plot File Name', startDir);

%If no file was selected, return out of function
if fName==0
    return
end

%Fill in file name field
set(handles.PlotLocationInput,'String',char([pName,fName]));



%Separate function to update the ortho display when any of the inputs are
%changed
function updateOrtho(handles)
%First read in the necessary variables
dist1 = str2double(get(handles.Axis1DistInput,'String'));
dist2 = str2double(get(handles.Axis2DistInput,'String'));
meas1 = str2double(get(handles.Axis1MeasInput,'String'))';
meas2 = str2double(get(handles.Axis2MeasInput,'String'))';
measUnits = get(handles.MeasUnitsInput,'Value');
distUnits = get(handles.DistUnitsInput,'Value');
%Make sure at least 2 data points are entered for each axis
if length(meas1)<2 || length(meas2)<2
    set(handles.OrthoDisplay,'String','ERR');
    return
end
%Convert everything to mm
switch measUnits
    case 1
        %Microns
        meas1 = meas1/1000;
        meas2 = meas2/1000;
    case 2
        %Thousandths
        meas1 = meas1*25.4/1000;
        meas2 = meas2*25.4/1000;
    case 3
        %Inches
        meas1 = meas1*25.4;
        meas2 = meas2*25.4;
end
if distUnits==2
    %Inches
    dist1 = dist1*25.4;
    dist2 = dist2*25.4;
end
%Calculate the angle between best fit lines
pos1 = linspace(0,dist1,length(meas1));
pos2 = linspace(0,dist2,length(meas2));
coef1 = polyfit(pos1,meas1,1);
coef2 = polyfit(pos2,meas2,1);

%For now always display arcsec
ang1 = atand(coef1(1))*3600; %arcsec
ang2 = atand(coef2(1))*3600; %arcsec
%Do this if the display should have other units
% if get(handles.ErrorUnitInput,'Value')==1
%     ang1 = atand(coef1(1))*3600; %arcsec
%     ang2 = atand(coef2(1))*3600; %arcsec
% else
%     ang1 = atand(coef1(1))*17453.29; %urad
%     ang2 = atand(coef2(1))*17453.29; %urad
% end

ortho = ang1 + ang2; %arcsec
%Set the display
if ~isnan(ortho)
    set(handles.OrthoDisplay,'String',sprintf('%1.1f',abs(ortho)));
else
    set(handles.OrthoDisplay,'String','ERR');
end


% --- Executes on selection change in ErrorUnitInput.
function ErrorUnitInput_Callback(hObject, eventdata, handles)
% hObject    handle to ErrorUnitInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns ErrorUnitInput contents as cell array
%        contents{get(hObject,'Value')} returns selected item from ErrorUnitInput

%FOR NOW ONLY DISPLAY ARCSEC, in the future maybe use this.
% if get(hObject,'Value')==1
%     set(handles.ErrorUnitLabel,'String','arcsec');
% else
%     set(handles.ErrorUnitLabel,'String','�rad');
% end
% updateOrtho(handles);


% --- Executes during object creation, after setting all properties.
function ErrorUnitInput_CreateFcn(hObject, eventdata, handles)
% hObject    handle to ErrorUnitInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function CommentsInput_Callback(hObject, eventdata, handles)
% hObject    handle to CommentsInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of CommentsInput as text
%        str2double(get(hObject,'String')) returns contents of CommentsInput as a double


% --- Executes during object creation, after setting all properties.
function CommentsInput_CreateFcn(hObject, eventdata, handles)
% hObject    handle to CommentsInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in AlignmentInput.
function AlignmentInput_Callback(hObject, eventdata, handles)
% hObject    handle to AlignmentInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns AlignmentInput contents as cell array
%        contents{get(hObject,'Value')} returns selected item from AlignmentInput

alignOptions = get(hObject,'String');
if strcmpi(alignOptions{get(hObject,'Value')},'Other')
    set(handles.AlignmentOtherInput,'Enable','on');
else
    set(handles.AlignmentOtherInput,'Enable','off');
end
if strcmpi(alignOptions{get(hObject,'Value')},'NPA')
    set(handles.OutputTypeInput,'Value',2);
    set(handles.OutputTypeInput,'Enable','off');
else
    set(handles.OutputTypeInput,'Enable','on');
end


% --- Executes during object creation, after setting all properties.
function AlignmentInput_CreateFcn(hObject, eventdata, handles)
% hObject    handle to AlignmentInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function AlignmentOtherInput_Callback(hObject, eventdata, handles)
% hObject    handle to AlignmentOtherInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of AlignmentOtherInput as text
%        str2double(get(hObject,'String')) returns contents of AlignmentOtherInput as a double


% --- Executes during object creation, after setting all properties.
function AlignmentOtherInput_CreateFcn(hObject, eventdata, handles)
% hObject    handle to AlignmentOtherInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in OutputTypeInput.
function OutputTypeInput_Callback(hObject, eventdata, handles)
% hObject    handle to OutputTypeInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns OutputTypeInput contents as cell array
%        contents{get(hObject,'Value')} returns selected item from OutputTypeInput


% --- Executes during object creation, after setting all properties.
function OutputTypeInput_CreateFcn(hObject, eventdata, handles)
% hObject    handle to OutputTypeInput (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on key press with focus on Axis1MeasInput and none of its controls.
function Axis1MeasInput_KeyPressFcn(hObject, eventdata, handles)
% hObject    handle to Axis1MeasInput (see GCBO)
% eventdata  structure with the following fields (see UICONTROL)
%	Key: name of the key that was pressed, in lower case
%	Character: character interpretation of the key(s) that was pressed
%	Modifier: name(s) of the modifier key(s) (i.e., control, shift) pressed
% handles    structure with handles and user data (see GUIDATA)

%If the user presses enter, update the ortho display
if strcmp(eventdata.Key,'return')
    %The string property only updates when the edit box loses focus
    uicontrol(handles.Axis1DistInput) %Set focus to another control
    uicontrol(hObject)  %Set it back
end
updateOrtho(handles);


% --- Executes on key press with focus on figure1 and none of its controls.
function figure1_KeyPressFcn(hObject, eventdata, handles)
% hObject    handle to figure1 (see GCBO)
% eventdata  structure with the following fields (see FIGURE)
%	Key: name of the key that was pressed, in lower case
%	Character: character interpretation of the key(s) that was pressed
%	Modifier: name(s) of the modifier key(s) (i.e., control, shift) pressed
% handles    structure with handles and user data (see GUIDATA)


% --- Executes on key press with focus on Axis2MeasInput and none of its controls.
function Axis2MeasInput_KeyPressFcn(hObject, eventdata, handles)
% hObject    handle to Axis2MeasInput (see GCBO)
% eventdata  structure with the following fields (see UICONTROL)
%	Key: name of the key that was pressed, in lower case
%	Character: character interpretation of the key(s) that was pressed
%	Modifier: name(s) of the modifier key(s) (i.e., control, shift) pressed
% handles    structure with handles and user data (see GUIDATA)

%If the user presses enter, update the ortho display
if strcmp(eventdata.Key,'return')
    %The string property only updates when the edit box loses focus
    uicontrol(handles.Axis2DistInput) %Set focus to another control
    uicontrol(hObject)  %Set it back
end
updateOrtho(handles);


% --- Executes on button press in ResetButton.
function ResetButton_Callback(hObject, eventdata, handles)
% hObject    handle to ResetButton (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

%Reset user inputs
set(handles.Axis1MeasInput,'String',{'0';'0'});
set(handles.Axis2MeasInput,'String',{'0';'0'});
set(handles.ErrorUnitInput,'Value',1);
set(handles.CustNameInput,'String','');
set(handles.OrderNumInput,'String','');
set(handles.Axis1SerialNumInput,'String','');
set(handles.Axis2SerialNumInput,'String','');
set(handles.CommentsInput,'String','');
set(handles.PlotLocationInput,'String','');

%Update ortho display
updateOrtho(handles);
