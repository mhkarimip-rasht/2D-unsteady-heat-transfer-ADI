% ADI Scheme
clc
clear all
%------------------------------------------------------------------------
% Sharayete avvalie
nx=20;
ny=20;
Lx=1;
Ly=1;
dx=Lx/(nx-1);
dy=Ly/(ny-1);
tend=2;
dt=0.1;
T=zeros(nx);
T(1,:)=100; T(nx,:)=100 ; T(:,1)=100; T(:,nx)=100;
for i=2:nx-1
    for j=2:ny-1
        T(i,j)=150;
    end
end
A=zeros(nx*ny,nx*ny);
B=zeros(nx*ny,1);
H=zeros(nx*ny,nx*ny);
G=zeros(nx*ny,1);
alpha=.01;
d1=0.5*alpha*dt/(dx^2);
a=1+2*d1;
b=1-2*d1;
d2=0.5*alpha*dt/(dy^2);
c=1+2*d2;
d=1-2*d2;
%  matrix sabet baraye mohasebeye dama dar marze shar sabet
m=nx-2;
for i=1:m-1
    dbala(i)=1;
end
for i=1:m-1
    dpaen(i)=1;
end
for i=1:m
    d3(i)=-4;
end
A1=diag(dbala,1);
A2=diag(d3,0);
A3=diag(dpaen,-1);
Ae=A1+A2+A3;
q=5;
    for j=2:ny-1
        if j-1==1;
            S(j-1)=-T(1,j-1)-q-2*T(2,j);
        elseif j+1==ny;
            S(j-1)=-T(1,j+1)-q-2*T(2,j);
        else
            S(j-1)=-q-2*T(2,j);
        end
    end
    W=Ae\S';
    for j=2:ny-1
    T(1,j)=W(j-1,1);
    end
%---------------------------------------
%  mohasbeye matrix sabet dar samte chape moadele marhaleye avval
for i=1:nx
for j=1:ny
r=(i-1)*nx+j;
if(i~=1&&i~=nx&&j~=1&&j~=ny)
A(r,r-nx)=-d1;
A(r,r)=a;
A(r,r+nx)=-d1;
else
A(r,r)=1; 
B(r)=100; 
end
end
end
%---------------------------------------
% mohasbeye matrix damaye malum dar samte raste moadele marhaleye avval
T=T(:);
for i=2:nx-1,
for j=2:ny-1,
r=(i-1)*nx+j;
B(r)=d2*T(r+1)+d*T(r)+d2*T(r-1);
end
end
for j=2:ny-1
    p=nx*(j-1)+1;
    B(p)=W(j-1,1);
end
T=A\B;
%---------------------------------------
%  mohasbeye matrix sabet dar samte chape moadele marhaleye dovvom
for t=0:tend/dt
for i=1:nx
for j=1:ny
r=(i-1)*nx+j;
if(i~=1&&i~=nx&&j~=1&&j~=ny)
H(r,r-nx)=-d2;
H(r,r)=c;
H(r,r+nx)=-d2;
else
H(r,r)=1; 
G(r)=100; 
end
end
end
%---------------------------------------
% mohasbeye matrix damaye malum dar samte raste moadele marhaleye dovvom
for i=2:nx-1,
for j=2:ny-1,
r=(i-1)*nx+j;
G(r)=d1*T(r+1)+b*T(r)+d1*T(r-1);
end
end
for j=2:ny-1
    p=nx*(j-1)+1;
    G(p)=W(j-1,1);
end
T=H\G;
end
for i=1:nx,
for j=1:ny,
r=(i-1)*nx+j;
Tfinal(i,j)=T(r);
end
end
%---------------------------------------
% Rasme Contour dama
[i,j]=meshgrid(1:1:nx,1:1:ny);
contourf (i,j,Tfinal);



