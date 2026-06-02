function varargout = ventana_nivel(varargin)

gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @ventana_nivel_OpeningFcn, ...
                   'gui_OutputFcn',  @ventana_nivel_OutputFcn, ...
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


% ================= OPENING FUNCTION =================
function ventana_nivel_OpeningFcn(hObject, eventdata, handles, varargin)

% ---- Imagen original (AXES 1) ----
axes(handles.axes1);
A = imread('imagenOsc.jpg');
B = rgb2gray(A);
imshow(B);
axis image off;
title('Imagen Original');

% Guardar imagen y valores iniciales
handles.Agray  = B;
handles.nivel  = 128;   % valor inicial
handles.ventana = 80;   % valor inicial
handles.output = hObject;

guidata(hObject, handles);


% ================= OUTPUT =================
function varargout = ventana_nivel_OutputFcn(hObject, eventdata, handles)
varargout{1} = handles.output;


% ================= BOTÓN NIVEL =================
function pushbutton1_Callback(hObject, eventdata, handles)

prompt = {'Ingrese el valor de NIVEL (0 - 255):'};
dlgtitle = 'Nivel';
answer = inputdlg(prompt, dlgtitle, [1 35], {num2str(handles.nivel)});

if isempty(answer), return; end

nivel = str2double(answer{1});

if isnan(nivel) || nivel < 0 || nivel > 255
    errordlg('El nivel debe estar entre 0 y 255');
    return;
end

handles.nivel = nivel;
guidata(hObject, handles);


% ================= BOTÓN VENTANA =================
function pushbutton2_Callback(hObject, eventdata, handles)

prompt = {'Ingrese el valor de VENTANA (1 - 255):'};
dlgtitle = 'Ventana';
answer = inputdlg(prompt, dlgtitle, [1 35], {num2str(handles.ventana)});

if isempty(answer), return; end

ventana = str2double(answer{1});

if isnan(ventana) || ventana <= 0 || ventana > 255
    errordlg('La ventana debe estar entre 1 y 255');
    return;
end

handles.ventana = ventana;

% ---- PROCESO VENTANA / NIVEL ----
Agray = handles.Agray;
nivel = handles.nivel;

vi = nivel - ventana/2;
vf = nivel + ventana/2;

vi = max(vi, 0);
vf = min(vf, 255);

In  = im2double(Agray);
Vin = vi / 255;
Vfn = vf / 255;

In2 = (In - Vin) / (Vfn - Vin);
In2(In2 < 0) = 0;
In2(In2 > 1) = 1;

resultado = im2uint8(In2);

% ---- Mostrar SOLO en AXES 2 ----
axes(handles.axes2);
imshow(resultado);
axis image off;
title('Ventana y Nivel');

guidata(hObject, handles);


% ================= BOTÓN LIMPIAR =================
function pushbutton3_Callback(hObject, eventdata, handles)

axes(handles.axes2);
cla;
title('');


% ================= BOTÓN SALIR =================
function pushbutton4_Callback(hObject, eventdata, handles)
close(gcf);
