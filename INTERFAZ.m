function varargout = INTERFAZ(varargin)
% INTERFAZ MATLAB code for INTERFAZ.fig

gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @INTERFAZ_OpeningFcn, ...
                   'gui_OutputFcn',  @INTERFAZ_OutputFcn, ...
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
% --------------------------------------------------------------------


% ================= OPENING FUNCTION =================
function INTERFAZ_OpeningFcn(hObject, eventdata, handles, varargin)

axes(handles.axes1);
img = imread('radar_techniques.png');
imshow(img);
axis image off;

handles.output = hObject;
guidata(hObject, handles);


% ================= OUTPUT FUNCTION =================
function varargout = INTERFAZ_OutputFcn(hObject, eventdata, handles)

varargout{1} = handles.output;


% ================= BOTÓN VENTANA Y NIVEL =================
function pushbutton1_Callback(hObject, eventdata, handles)

% ================= TOGGLE BUTTONS =================
function togglebutton1_Callback(hObject, eventdata, handles)
ayuda;

function togglebutton2_Callback(hObject, eventdata, handles)
ventana_nivel;   

function togglebutton3_Callback(hObject, eventdata, handles)
gitpunt;

function togglebutton4_Callback(hObject, eventdata, handles)
color;  

function togglebutton5_Callback(hObject, eventdata, handles)
Segmentacion;

function togglebutton6_Callback(hObject, eventdata, handles)
close;
