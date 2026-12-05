% MAE 3270 torque wrench: reproduce baseline and analytical iterations 1-4.
% Reconstructed from the equations and inputs documented in the project notes.
clear; clc;
T = 600; a = 0.04; N = 1e5; R = -1; Y = 1.12;
delta_req = 1; X0_req = 2; XK_req = 2; XS_req = 1.5;
% Rows are [L h b E S KIC Sf rho price]. Units: inches, lbf, psi, lb, USD.
p = [16 .45 .50 32e6 370e3 15e3 150e3 .29 6;
     16 .45 .50 30.9e6 178e3 71.9e3 89.4e3 .285 .889;
     22 .40 .50 30.9e6 178e3 71.9e3 89.4e3 .285 .889;
     20 .40 .50 30.9e6 178e3 71.9e3 89.4e3 .285 .889;
     20 .40 .45 30.9e6 178e3 71.9e3 89.4e3 .285 .889];
% Add a row with verified final CAD moment arm and handle dimensions if desired.
for j = 1:size(p,1)
    L=p(j,1); h=p(j,2); b=p(j,3); E=p(j,4); S=p(j,5);
    KIC=p(j,6); Sf=p(j,7); rho=p(j,8); cost=p(j,9);
    F=T/L; I=b*h^3/12; c=h/2;
    sigma_max=T*c/I; delta=F*L^3/(3*E*I);
    X0=S/sigma_max; KI=Y*sigma_max*sqrt(pi*a); XK=KIC/KI;
    sigma_min=R*sigma_max; sigma_a=(sigma_max-sigma_min)/2;
    XS=Sf/sigma_a; V=L*b*h; weight=rho*V; total_cost=weight*cost;
    sensitivity=delta/T;
    fprintf('\nDesign %d (0 = baseline)\n',j-1);
    fprintf('L=%.3f, h=%.3f, b=%.3f in; F=%.3f lbf\n',L,h,b,F);
    fprintf('Stress=%.4f ksi, deflection=%.4f in\n',sigma_max/1000,delta);
    fprintf('Strength SF=%.4f, fracture SF=%.4f, fatigue SF=%.4f\n',X0,XK,XS);
    fprintf('Weight=%.4f lb, raw material cost=$%.4f, sensitivity=%.8f in/(in-lbf)\n',weight,total_cost,sensitivity);
    checks=[delta>=delta_req X0>=X0_req XK>=XK_req XS>=XS_req];
    fprintf('Deflection, strength, fracture, fatigue (1=pass): %d %d %d %d\n',checks);
end
