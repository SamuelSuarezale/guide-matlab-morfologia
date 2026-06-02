function varargout = color(varargin)

gui_Singleton = 1;
gui_State = struct( ...
    'gui_Name',       mfilename, ...
    'gui_Singleton',  gui_Singleton, ...
    'gui_OpeningFcn', @color_OpeningFcn, ...
    'gui_OutputFcn',  @color_OutputFcn, ...
    'gui_LayoutFcn',  [], ...
    'gui_Callback',   [] );

if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end

% ================= OPENING FUNCTION =================
function color_OpeningFcn(hObject, eventdata, handles, varargin)

I = imread('imagenColor.jpg');
axes(handles.axes1);
imshow(I);
title('Imagen Original');

handles.I = I;
handles.output = hObject;
guidata(hObject, handles);

% ================= OUTPUT =================
function varargout = color_OutputFcn(hObject, eventdata, handles)
varargout{1} = handles.output;

% ================= BOTÓN GENERAR =================
function pushbutton3_Callback(hObject, eventdata, handles)

% Pedir colores RGB al usuario
prompt = {'Ingrese colores RGB separados por comas (ej: 255-0-0,0-255-0,0-0-255)'};
dlgtitle = 'Colores RGB';
answer = inputdlg(prompt, dlgtitle, [1 100], {'0-255-255'});

if isempty(answer), return; end

colores_input = strsplit(answer{1}, ',');
num_valores = numel(colores_input);

% Convertir a matriz RGB
colores = zeros(num_valores,3,'uint8');
for k = 1:num_valores
    rgb = str2double(strsplit(colores_input{k}, '-'));
    if any(isnan(rgb)) || any(rgb<0) || any(rgb>255)
        errordlg('Colores deben ser valores entre 0 y 255, separados por guiones');
        return;
    end
    colores(k,:) = uint8(rgb);
end

I = handles.I;
[m,n,~] = size(I);

% Máscara del fondo (píxeles claros)
fondo_mascara = sum(I,3) > 700;
num_pixeles_fondo = sum(fondo_mascara(:));

% Mezclar los colores si hay más de uno
if num_valores > 1
    colores_pool = colores(randperm(num_valores), :);
else
    colores_pool = colores;
end

% Asignar colores a los píxeles del fondo usando módulo
RGB = I;
indices = 1:num_pixeles_fondo;
for c = 1:3
    canal = RGB(:,:,c);
    canal(fondo_mascara) = colores_pool(mod(indices-1,num_valores)+1,c);
    RGB(:,:,c) = canal;
end

% Mostrar imagen
axes(handles.axes2);
imshow(RGB);


% --- Executes on button press in togglebutton3.
function togglebutton3_Callback(hObject, eventdata, handles)
close;
