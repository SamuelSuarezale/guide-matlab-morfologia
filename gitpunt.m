function varargout = gitpunt(varargin)
% GITPUNT MATLAB code for gitpunt.fig

gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @gitpunt_OpeningFcn, ...
                   'gui_OutputFcn',  @gitpunt_OutputFcn, ...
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


% ================= OPENING =================
function gitpunt_OpeningFcn(hObject, eventdata, handles, varargin)

% ----- CARGA DIRECTA -----
imagen = imread('luna.png');          % ORIGINAL COLOR
imagenGris = rgb2gray(imagen);        % UNA SOLA CONVERSIÓN

% ----- AXES 1: IMAGEN GRIS -----
axes(handles.axes1);
imshow(imagenGris);
title('Imagen en Gris');

% Guardar datos
handles.imagenColor = imagen;
handles.imagenGris  = imagenGris;
handles.output = hObject;

set(handles.popupmenu1,'Value',1);
guidata(hObject, handles);


% ================= OUTPUT =================
function varargout = gitpunt_OutputFcn(hObject, eventdata, handles)
varargout{1} = handles.output;


% ================= POPUP MENU =================
function popupmenu1_Callback(hObject, eventdata, handles)

opcion = get(hObject,'Value');

if opcion == 2
    recortarImagen(handles);
elseif opcion == 3
    funcionMeta(handles);
elseif opcion == 4
    reemplazarImagen(handles); 
end

set(hObject,'Value',1);


function popupmenu1_CreateFcn(hObject, eventdata, handles)
if ispc
    set(hObject,'BackgroundColor','white');
end


% ================= BOTÓN SALIR =================
function togglebutton1_Callback(hObject, eventdata, handles)
close(handles.figure1);


% ================= RECORTE =================
function recortarImagen(handles)

axes(handles.axes1);
title('Seleccione centro del recorte');

I = handles.imagenGris;
ventana = 120;

[x, y] = ginput(1);
x = round(x); y = round(y);

[f,c] = size(I);

x1 = max(1, x-ventana/2);
x2 = min(c, x+ventana/2);
y1 = max(1, y-ventana/2);
y2 = min(f, y+ventana/2);

subImagen = I(y1:y2, x1:x2);

axes(handles.axes2);
imshow(subImagen);
title('Imagen Recortada (Gris)');

handles.subImagen = subImagen;
handles.offset = [x1 y1];

guidata(handles.figure1, handles);


% ================= FUNCIÓN META =================
function funcionMeta(handles)

if ~isfield(handles,'subImagen')
    errordlg('Primero recorte la imagen');
    return;
end

subImagen = handles.subImagen;
offset = handles.offset;

axes(handles.axes2);
imshow(subImagen);
hold on;

k = 0;
while true
    [x,y,btn] = ginput(1);
    if btn == 3
        break;
    end
    k = k + 1;
    X(k) = x;
    Y(k) = y;
    plot(x,y,'r*');
end

% Cerrar curva
X(end+1:end+4) = X(1:4);
Y(end+1:end+4) = Y(1:4);

% Beta Spline
[yb, xb] = Int_Beta_Spline(X, Y, 0.25);

% ===== AXES 3: IMAGEN ORIGINAL COLOR + SEGMENTACIÓN =====
axes(handles.axes3);
imshow(handles.imagenColor);
hold on;
plot(xb + offset(1), yb + offset(2), 'g', 'LineWidth', 2);


% ================= REEMPLAZAR =================
function reemplazarImagen(handles)
if ~isfield(handles,'subImagen')
    errordlg('Primero recorte la imagen');
    return;
end

% Leer imagen a insertar
imgNueva = imread('imag.png');

subImagen = handles.subImagen;
offset = handles.offset;

% Redimensionar la nueva imagen al tamaño de la subimagen
imgNueva = imresize(imgNueva, [size(subImagen,1), size(subImagen,2)]);

% Copiar la imagen original
imagenModificada = handles.imagenColor;

% Obtener coordenadas del recorte
y1 = offset(2); y2 = y1 + size(subImagen,1) - 1;
x1 = offset(1); x2 = x1 + size(subImagen,2) - 1;

% Reemplazar la región
imagenModificada(y1:y2, x1:x2, :) = imgNueva;

% Mostrar en axes3
axes(handles.axes3);
imshow(imagenModificada);
title('Imagen Original con Reemplazo');

% Guardar cambios
handles.imagenColor = imagenModificada;
guidata(handles.figure1, handles);

