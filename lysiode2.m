%{
mumax=0.4;
Ks=0.7;
Y=1.07e8;
S0=250;
Smcl=5e-3;
%Xa=5e7;
tgoal=182.5;
%}
function [Xa3]=lysiode2(mumax,Ks,Y,S0,Smcl,tgoal)
 tspan=[0 tgoal/2 tgoal];
 Xarx=10000;
 opts = odeset('RelTol', 1e-8, 'AbsTol', 1e-10);
  S=[S0];
  while S(end)>Smcl
    Xarx=Xarx+1e6;
    odefun= @(t,S) -(mumax/Y)*(S./(Ks+S)).* Xarx;
     [~,S] = ode45(odefun,tspan,S0,opts);
  endwhile
  Xarx=Xarx-1e6;
  S=[S0];
  while S(end)>Smcl
    Xarx=Xarx+10000;
    odefun= @(t,S) -(mumax/Y)*(S./(Ks+S)).* Xarx;
     [~,S] = ode45(odefun,tspan,S0,opts);
  endwhile
Xa3=Xarx;
endfunction
