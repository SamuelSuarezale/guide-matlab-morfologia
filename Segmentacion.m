function varargout = Segmentacion(varargin)
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @Segmentacion_OpeningFcn, ...
                   'gui_OutputFcn',  @Segmentacion_OutputFcn, ...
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

% --- Executes just before Segmentacion is made visible.
function Segmentacion_OpeningFcn(hObject, eventdata, handles, varargin)
handles.output = hObject;
% ------------------- 1. Cargar imagen original -------------------
handles.y = imread('pajaro.png');       
axes(handles.axes1);                     
imshow(handles.y);
% ------------------- 2. Procesamiento de la imagen -------------------
handles.y1 = ycbcr2rgb(handles.y);      % Imagen RGB
r = handles.y1(:,:,1);
g = handles.y1(:,:,2);
b = handles.y1(:,:,3);
G = r - b;

% ------------------- 3. Binarización manual con bucles -------------------
[m,n] = size(G);
handles.b1 = zeros(m,n);                
for i = 1:m
    for j = 1:n
        if G(i,j) > 0 && G(i,j) < 160
            handles.b1(i,j) = 255;
        else
            handles.b1(i,j) = 0;
        end
    end
end
% ------------------- 4. Operaciones morfológicas -------------------
se = strel('disk',15);
BW2 = imdilate(handles.b1,se);
BW3 = bwmorph(BW2,'fill');
handles.BW4 = imerode(BW3,se);

% ------------------- 5. Extracción de borde -------------------
handles.BW5 = bwmorph(handles.BW4,'remove');

% Guardar en handles
guidata(hObject, handles);

% --- Outputs from this function are returned to the command line.
function varargout = Segmentacion_OutputFcn(hObject, eventdata, handles) 
varargout{1} = handles.output;

% --- Executes on button press in togglebutton1.
function togglebutton1_Callback(hObject, eventdata, handles)
axes(handles.axes2);           
imshow(handles.y1);

% --- Executes on button press in togglebutton2.
function togglebutton2_Callback(hObject, eventdata, handles)
axes(handles.axes3);           
imshow(handles.b1);

% --- Executes on button press in togglebutton3.
function togglebutton3_Callback(hObject, eventdata, handles)
axes(handles.axes3);           
imshow(handles.BW4);

% --- Executes on button press in togglebutton4.
function togglebutton4_Callback(hObject, eventdata, handles)
axes(handles.axes3);           
imshow(handles.BW5);
