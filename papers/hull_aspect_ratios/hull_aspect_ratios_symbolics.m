clear
clc

syms Kt Rw bd Lw Jd w N Km real
syms Zi Fexc complex

Zd = bd + 1j*w*Jd;
Zw = Rw + 1j*w*Lw;

Z = [Zd*N^2, -1*Kt*N; Kt*N, Zw];

Zth = Z(2,2) - Z(2,1)*Z(1,2)/(Zi + Z(1,1));
Fth = Z(2,1)/(Zi + Z(1,1))*Fexc;

Plmax = abs(Fth)^2 / (8*real(Zth));

pretty(simplify(Plmax))

% pretty(Plmax)

%%

f = @(Rw,Kt) abs(Kt)^2/(4*(4*Kt^2 + 8*Rw));
Km = @(Rw,Kt) Kt/sqrt(Rw);
cost = @(Rw,Kt) Km(Rw,Kt)^2/Rw;


fp = @(Rw,Kt) f(Rw,Kt)/f(10,10);
Kmp = @(Rw,Kt) Km(Rw,Kt)/Km(10,10);
costp = @(Rw,Kt) cost(Rw,Kt)/cost(10,10);

close all

figure
ax(1) = subplot(1,3,1);
fsurf(ax(1),fp,[1,10,1,10])

xlabel('$R_w$ [$\Omega$]','Interpreter','latex')
ylabel('$K_\tau$ [Nm/A]','Interpreter','latex')
% zlabel('Max. elec. pow., $\mathcal{P}_{\ell,\textrm{max}}$ [W]','Interpreter','latex')
title(ax(1),'Power')

set(gca,'ZTickLabel',[])
set(gca,'XTickLabel',[])
set(gca,'YTickLabel',[])


ax(2) = subplot(1,3,2);
fsurf(ax(2),Kmp,[1,10,1,10]);

xlabel('$R_w$ [$\Omega$]','Interpreter','latex')
ylabel('$K_\tau$ [Nm/A]','Interpreter','latex')
% zlabel('Max. elec. pow., $\mathcal{P}_{\ell,\textrm{max}}$ [W]','Interpreter','latex')
title(ax(2),'Km')

set(gca,'ZTickLabel',[])
set(gca,'XTickLabel',[])
set(gca,'YTickLabel',[])

ax(3) = subplot(1,3,3);
fsurf(ax(3),costp,[1,10,1,10]);

xlabel('$R_w$ [$\Omega$]','Interpreter','latex')
ylabel('$K_\tau$ [Nm/A]','Interpreter','latex')
% zlabel('Max. elec. pow., $\mathcal{P}_{\ell,\textrm{max}}$ [W]','Interpreter','latex')
title(ax(3),'Cost')

set(gca,'ZTickLabel',[])
set(gca,'XTickLabel',[])
set(gca,'YTickLabel',[])

Link = linkprop(ax,{'CameraUpVector', 'CameraPosition', 'CameraTarget', ...
    'XLim', 'YLim', 'ZLim'});
setappdata(gcf, 'StoreTheLink', Link);

%%

f1 = @(Rw,Kt) f(Rw,Kt) / cost(Rw,Kt)

figure
fsurf(f1,[1,10,1,10])
xlabel('Winding resistance, $R_w$ [$\Omega$]','Interpreter','latex')
ylabel('Torque const., $K_\tau$ [Nm/A]','Interpreter','latex')
zlabel('P/$')

% set(gca,'ZTickLabel',[])
% set(gca,'XTickLabel',[])
% set(gca,'YTickLabel',[])
% set(gca,'zscale','log')


