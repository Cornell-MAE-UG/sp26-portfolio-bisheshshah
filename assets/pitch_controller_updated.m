%% MAE 3260 – Boeing 737-800 feedback controller
% Use Lisa's official model when available; otherwise use the full-precision
% reconstruction from Weiyi's supplied verify.py (b738, etaH=1).
clear; clc; close all;
s = tf('s');
here = fileparts(mfilename('fullpath'));
if isfolder(fullfile(here,'..','lisa_model'))
    addpath(fullfile(here,'..','lisa_model'));
end
if exist('pitch_model','file') == 2
    [A,B,C,D] = pitch_model();
    disp('Using Lisa''s pitch_model.m');
else
    A = [-0.005769989214749627 0.02592676789115448 0 -9.81; -0.1507179962083123 -0.3325986640216392 231.3 0; 6.834650355045864e-05 -0.009397885415805786 -0.5662392823784476 0; 0 0 1 0];
    B = [0; -8.255406548191257; -2.613101400192577; 0];
    C = [0 0 0 1]; D = 0;
    disp('Using full-precision reconstruction from verify.py');
end
G = tf(ss(A,B,C,D));
% Drop numerical noise in the theoretically zero leading coefficients.
[num,den] = tfdata(G,'v');
num(abs(num)<1e-12) = 0;
G = tf(num,den);
P = -G;                        % nose-up-positive equivalent input
Kp = 2; Ki = 1; Kd = 2; Tf = 0.1;
Cr = Kp + Ki/s;                % reference PI path
Cpid = pid(Kp,Ki,Kd,Tf);          % full feedback path; derivative on measurement
T0 = P/dcgain(P);             % nominal open-loop feedforward tracking
TP = feedback(Kp*P,1);        % proportional-only feedback
S = feedback(tf(1),P*Cpid);      % sensitivity 1/(1+PC)
% Build PID channels over the same characteristic polynomial to avoid
% retaining a canceled integrator in a transfer-function multiplication.
[n,d] = tfdata(P,'v');
nc = [Kp*Tf+Kd, Kp+Ki*Tf, Ki]; dc = [Tf 1 0];
q = conv(d,dc); q(end-numel(conv(n,nc))+1:end) = q(end-numel(conv(n,nc))+1:end) + conv(n,nc);
Tpid = tf(conv(n,conv([Kp Ki],[Tf 1])),q);
D0 = P; DP = feedback(P,Kp); Dpid = tf(conv(n,dc),q);
assert(all(real(pole(Tpid))<0),'PID closed loop is unstable');
disp('PID closed-loop poles:'); disp(pole(Tpid));
t = (0:0.02:3000)';
tracking = {T0,TP,Tpid}; disturbance = {D0,DP,Dpid};
names = {'Open loop','P only','PID'};
fprintf('\n%-12s %10s %12s %12s %12s %12s\n','Controller','Final deg','Settling s','Overshoot %','Peak d deg','Final d deg');
for k=1:3
    y = squeeze(step(tracking{k},t)); yd = squeeze(step(disturbance{k},t));
    yf = dcgain(tracking{k});
    j = find(abs(y-yf)>0.02*abs(yf),1,'last');
    if isempty(j), ts=0; elseif j==numel(t), ts=NaN; else, ts=t(j+1); end
    os=100*max(0,(max(y)-yf)/abs(yf));
    fprintf('%-12s %10.4f %12.2f %12.2f %12.4f %12.4f\n',names{k},yf,ts,os,max(abs(yd)),dcgain(disturbance{k}));
end
fprintf('\nDisturbance magnitude at phugoid frequency (rad/rad):\n');
for k=1:3, fprintf('%s: %.4f\n',names{k},abs(evalfr(disturbance{k},1j*0.0773))); end
% Numeric response to a 1-degree input in a rad/rad LTI model is in degrees.
tplot=(0:0.02:120)';
f=figure('Color','w','Position',[100 100 1000 380]);
tiledlayout(1,2,'TileSpacing','compact','Padding','compact');
nexttile; hold on; grid on;
for k=1:3, plot(tplot,squeeze(step(tracking{k},tplot)),'LineWidth',1.5); end
yline(1,'k--','Command'); xlabel('Time (s)'); ylabel('Pitch angle (deg)'); title('1-degree pitch command'); legend(names,'Location','best');
nexttile; hold on; grid on;
for k=1:3, plot(tplot,squeeze(step(disturbance{k},tplot)),'LineWidth',1.5); end
yline(0,'k--'); xlabel('Time (s)'); ylabel('Pitch deviation (deg)'); title('1-degree equivalent elevator disturbance'); legend(names,'Location','best');
exportgraphics(f,'pitch_controller_responses_updated.png','Resolution',300);
