%Programa leva Subir Detenerse Bajar y Detenerse utilizando el polinomio
%3-4-5

clc
clear all

h=30;     % altura en in
hb=10;
BETA1=30; %subir
BETA2=100; %detenerse
BETA3=10; %bajar
BETA4=20; %detenerse el resto del movimiento
BETA5=20;
BETA6=180;
tiempo=4; %tiempo en segundos

rp=120; %radio primitivo en milimetros propuesto
eps=30; %Excentricidad en milimetros propuesta

beta1=BETA1*pi/180;
beta2=BETA2*pi/180;
beta3=BETA3*pi/180;
beta4=BETA4*pi/180;
beta5=BETA5*pi/180;
beta6=BETA5*pi/180;

inodos=360;
dtheta=(360)/inodos;
dtiempo=tiempo/inodos;
for i=1: inodos+1
    THETA(i)=(i-1)*dtheta;  %Este valor esta en grados
    theta(i)=THETA(i)*pi/180; %Este valor esta en radianes
    Tiempo(i)=(i-1)*dtiempo;
    
    if THETA(i)<=BETA1
        s(i)=h*(10*((theta(i))/beta1)^3-15*((theta(i))/beta1)^4+6*((theta(i))/beta1)^5);
        v(i)=(h/beta1)*(30*(theta(i)/beta1)^2-60*(theta(i)/beta1)^3+30*(theta(i)/beta1)^4);
        a(i)=(h/beta1^2)*(60*(theta(i)/beta1)-180*(theta(i)/beta1)^2+120*(theta(i)/beta1)^3);
        j(i)=(h/beta1^3)*(60-360*(theta(i)/beta1)+360*(theta(i)/beta1)^2);
        S(i)=s(i)+rp;
    end
    
    %detenimiento
    if THETA(i)>=BETA1
        if THETA(i)<=(BETA1+BETA2)
    s(i)=h;
    v(i)=0;
    a(i)=0;
    j(i)=0;
    S(i)=s(i)+rp;
        end
    end
   
    %Ecuaciones para bajar
    
    if THETA(i)>=(BETA1+BETA2)
        if THETA(i)<=(BETA1+BETA2+BETA3)
           s(i)=hb*(1-10*((theta(i)-(beta1+beta2))/beta3)^3+15*((theta(i)-(beta1+beta2))/beta3)^4-6*((theta(i)-(beta1+beta2))/beta3)^5)+20;
           v(i)=(hb/beta3)*(-30*((theta(i)-(beta1+beta2))/beta3)^2+60*((theta(i)-(beta1+beta2))/beta3)^3-30*((theta(i)-(beta1+beta2))/beta3)^4);
           a(i)=(hb/beta3^2)*(-60*((theta(i)-(beta1+beta2))/beta3)+180*((theta(i)-(beta1+beta2))/beta3)^2-120*((theta(i)-(beta1+beta2))/beta3)^3);
           j(i)=(hb/beta3^3)*(-60+360*((theta(i)-(beta1+beta2))/beta3)-360*((theta(i)-(beta1+beta2))/beta3)^2);
           S(i)=s(i)+rp;
        end
    end
    
     %detenimiento
    if THETA(i)>=(BETA1+BETA2+BETA3)
       
        s(i)=20;
        v(i)=0;
        a(i)=0;
        j(i)=0;
S(i)=s(i)+rp;
    end

     if THETA(i)>=(BETA1+BETA2+BETA3+BETA4)
       
       s(i)=20*(1-10*((theta(i)-beta1-beta2-beta3-beta4)/beta5)^3+15*((theta(i)-beta1-beta2-beta3-beta4)/beta5)^4-6*((theta(i)-beta1-beta2-beta3-beta4)/beta5)^5);
       v(i)=(20/beta5)*(-30*((theta(i)-beta1-beta2-beta3-beta4)/beta5)^2+60*((theta(i)-beta1-beta2-beta3-beta4)/beta5)^3-30*((theta(i)-beta1-beta2-beta3-beta4)/beta5)^4);  
       a(i)=(20/beta5^2)*(-60*((theta(i)-beta1-beta2-beta3-beta4)/beta5)+180*((theta(i)-beta1-beta2-beta3-beta4)/beta5)^2-120*((theta(i)-beta1-beta2-beta3-beta4)/beta5)^3);
       j(i)=(20/beta5^3)*(-60+360*((theta(i)-beta1-beta2-beta3-beta4)/beta5)-360*((theta(i)-beta1-beta2-beta3-beta4)/beta5)^2);
       S(i)=s(i)+rp;
       
     end
    
      if THETA(i)>=(BETA1+BETA2+BETA3+BETA4+BETA5)
       
       s(i)=0;
       v(i)=0;
       a(i)=0;
       j(i)=0;
       S(i)=s(i)+rp;

      end
%     
    %Calculo del angulo de presión
    phi(i)=atan((v(i)-eps)/(s(i)+(rp^2-eps^2)^(1/2)));
    PHI(i)=phi(i)*180/pi;
        
    %Calculo del radio de curvatura
    rho(i)=((rp+s(i))^2+v(i)^2)^(3/2)/((rp+s(i))^2+2*v(i)^2-a(i)*(rp+s(i)));
end


subplot(4,1,1)
plot(THETA,s)
xlabel('theta (grados)')
ylabel('desp. en in')
grid on

subplot(4,1,2)
plot(THETA,v)
xlabel('theta (grados)')
ylabel('vel. en in/rad')
grid on

subplot(4,1,3)
plot(THETA,a)
xlabel('theta (grados)')
ylabel('acel. en in/rad^2')
grid on

subplot(4,1,4)
plot(THETA,j)
xlabel('theta (grados)')
ylabel('sac. en in/rad^3')
grid on

figure(2)
plot(THETA,PHI)
xlabel('theta (grados)')
ylabel('angulo de presión en grados')
grid on

figure(3)
plot(THETA,rho)
xlabel('theta (grados)')
ylabel('radio de curvatura')
grid on

figure(4)
polar(theta,S)
