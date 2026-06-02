%FUNCION QUE CALCULA LA INTERPOLACION BETA_SPLINE.

%yb=Coordenada y de los puntos interpolados.
%xb=Coordenada x de los puntos interpolados.
%XXn=Coordenada x de los puntos a interpolar.
%YYn=Coordenada y de los puntos a interpolar.
%FPaso=Permite estimar el numero de puntos, que se calcularan entre cada
%par de puntos iniciales. ej: si se quiere interpolar a una relacion de 1:4
%entonces nuestro factor de paso seria 1/4 = 0.25.


function [yb,xb]=Int_Beta_Spline(XXn,YYn,Fpaso)

m=length(XXn);
t=0;
t2=0;
t3=0;

T=Fpaso:Fpaso:1;%el primer valor de T es el factor de paso y no cero, con el objetivo de que la cantidad de valores entre cero y uno sea la exacta.
cont=0;
for iDS=2:m-2
     for H=1:length(T)
         cont=cont+1;
         t=T(H);
         t2=T(H).^2;
         t3=T(H).^3;
         ybb(cont)=1/6*((1-t).^3*YYn(iDS-1)+(3*t3-6*t2+4)*YYn(iDS)+(-3*t3+3*t2+3*t+1)*YYn(iDS+1)+t3*YYn(iDS+2));
         xbb(cont)=1/6*((1-t).^3*XXn(iDS-1)+(3*t3-6*t2+4)*XXn(iDS)+(-3*t3+3*t2+3*t+1)*XXn(iDS+1)+t3*XXn(iDS+2)); 
     end
end
%plot(xbb,ybb,'.');

xb=xbb;
yb=ybb;
