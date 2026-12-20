%{
mumax=0.4;
Ks=0.7;
Y=1.07e8;
S0=210;
Smcl=5e-3;
Xa=5e7;
 tspan=[0 10000];
 %}
 function [ta3]=lysiode1(mumax,Ks,Y,S0,Smcl,Xa)
    tspan=[0 10000];
    opts = odeset('RelTol', 1e-8, 'AbsTol', 1e-10, 'MaxStep', 1);
odefun= @(t,S) -(mumax/Y)*(S./(Ks+S)).* Xa;
  [t,S] = ode45(odefun,tspan,S0,opts);

u=find(S>0);
for i=1:length(u);
  Spos(i)=S(u(i));
  Tpos(i)=t(u(i));
end
for j=1:length(Spos);
  d(j)=abs(Spos(j)-Smcl);
end
p=find(d==min(d));

ta3=Tpos(p);
 endfunction




