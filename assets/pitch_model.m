function [A, B, C, D, info] = pitch_model(opts)
%PITCH_MODEL  Boeing 737-800 longitudinal state-space model (Lisa Chen), corrected.
%
%   [A,B,C,D,info] = pitch_model()        corrected model (default)
%   [A,B,C,D,info] = pitch_model(opts)    toggle individual corrections
%   [A,B,C,D] = pitch_model(struct('legacy',true))  reproduces the ORIGINAL
%                                          script (pitch_model_original.m)
%
%   States  x = [u; w; q; theta]
%     u, w  : forward / vertical velocity perturbations  [m/s]
%     q     : pitch rate                                  [rad/s]
%     theta : pitch-angle perturbation                    [rad]
%   Input   delta_e : elevator deflection [rad], positive TRAILING EDGE DOWN
%   Output  theta   [rad]
%
%   Assumptions: small perturbations about steady level flight (theta0 = 0),
%   stability axes, rigid aircraft, flat Earth, fixed thrust, longitudinal
%   motion decoupled from lateral-directional motion. Z_wdot and Z_q are
%   neglected (standard Nelson simplification for transports).
%
%   Equations follow Nelson [1], Ch. 4 (longitudinal state-space model):
%     du/dt = Xu u + Xw w - g theta                      (+ X_de de, = 0)
%     dw/dt = Zu u + Zw w + U0 q + Z_de de
%     dq/dt = (Mu + Mwd Zu) u + (Mw + Mwd Zw) w + (Mq + Mwd U0) q
%             + (M_de + Mwd Z_de) de
%     dtheta/dt = q
%
%   Changes from pitch_model_original.m are listed in CHANGES.md:
%     (1) compressibility C_Lu added to Z_u                       [Nelson]
%     (2) M_wdot (Cm_alphadot via tail downwash lag) added to A, B [Nelson]
%     (3) tail efficiency eta_H no longer computed from an Oswald
%         span-efficiency fit; it is an explicit assumption (opts.etaH)
%     (4) C_Du term made explicit in X_u (opts.CDM, default 0 = unsourced)
%     (5) script -> function: no clear/clc/close, no file writes,
%         'Q' renamed qbar, unsourced coefficients collected and labelled
%
%   References
%   [1] R. C. Nelson, Flight Stability and Automatic Control, 2nd ed.,
%       McGraw-Hill, 1998.
%   [2] Wolfram System Modeler, Aircraft library, Boeing737800 model
%       (mass, inertia and geometry values below). Exact file/version still
%       to be cited: the online example page could not be retrieved.

if nargin < 1, opts = struct(); end
legacy = getopt(opts, 'legacy', false);
% Defaults: all corrections on unless legacy mode is requested
use_CLu   = getopt(opts, 'include_CLu',   ~legacy);
use_Mwdot = getopt(opts, 'include_Mwdot', ~legacy);
etaH_in   = getopt(opts, 'etaH', 1.0);        % ASSUMPTION, see below
CDM       = getopt(opts, 'CDM', 0);           % dC_D/dM, UNSOURCED -> 0

%% 1) Aircraft data from [2]  (SI units)
m  = 66361;        % mass [kg]
Iy = 3394953;      % pitch moment of inertia [kg m^2]
S  = 124.6;        % wing reference area [m^2]
c  = 3.96;         % mean aerodynamic chord [m]
b  = 34.32;        % wing span [m]   (in Lisa's report table, from [2])
SH = 32.78;        % horizontal tail area [m^2]
lH = 16.22;        % tail moment arm [m]
Se = 6.55;         % elevator area [m^2]
g  = 9.81;         % gravity [m/s^2]

%% 2) Flight condition: cruise, 35,000 ft, Mach 0.78 (ISA)
h    = 10668;      % altitude [m]
Mach = 0.78;
rho  = 0.3796;     % ISA density at 10,668 m [kg/m^3]
U0   = 231.3;      % trim true airspeed = 0.78 * 296.5 m/s [m/s]
qbar = 0.5*rho*U0^2;            % dynamic pressure [Pa]  (was 'Q')

%% 3) Aerodynamic coefficients  (all per rad)
CL0 = m*g/(qbar*S);             % trim lift coefficient, L = W
% --- ASSUMED / UNSOURCED VALUES: each needs a citation before final use ---
CD0  = 0.035;      % trim drag coefficient          (assumed in original)
CLa  = 4.0;        % airplane lift-curve slope      (unsourced)
CDa  = 0.2;        % dC_D/dalpha                    (unsourced)
Cma  = -1.5;       % dC_m/dalpha                    (unsourced)
CmM  = -0.002;     % dC_m/dM                        (unsourced)
CLaH = 4.0;        % horizontal-tail lift slope     (unsourced)
% -------------------------------------------------------------------------

%% 4) Horizontal tail and elevator
VH = (SH/S)*(lH/c);                           % tail volume ratio [-]
if legacy
    % ORIGINAL: Oswald span-efficiency fit used as eta_H (wrong quantity;
    % sweep entered in rad into a fit that appears to expect degrees).
    bH = 14.35; dH = 2.21; CDHT0 = 0.03; lambdaH = pi/6;
    ARH  = bH^2/SH;
    kdH  = -3.333e-4*lambdaH^2 + 6.667e-5*lambdaH + 0.38;
    sdH  = 0.9998 + 0.0421*(dH/bH) - 2.6286*(dH/bH)^2 + 2*(dH/bH)^3;
    etaH = 1/(pi*ARH*kdH*CDHT0 + 1/(0.99*sdH));
else
    % CORRECTED: eta_H is the tail-to-free-stream dynamic-pressure ratio
    % Q_t/Q in Nelson's tail formulas. It is NOT a span efficiency. No
    % sourced 737-800 value is available, so it is an explicit assumption
    % (default 1.0 = no wake loss; a tail in the wing wake is usually < 1).
    etaH = etaH_in;
end
tauE = 1.129*(Se/SH)^0.4044 - 0.1772;         % elevator effectiveness (curve fit)

CLde = (SH/S)*etaH*CLaH*tauE;                 % [Nelson]
Cmde = -etaH*VH*CLaH*tauE;                    % [Nelson]
Cmq  = -2*etaH*CLaH*VH*(lH/c);                % tail contribution [Nelson]

% Downwash gradient, elliptic-wing estimate [Nelson]: de/da = 2 CLa_w/(pi AR)
ARw   = b^2/S;
deda  = 2*CLa/(pi*ARw);
Cmad  = -2*etaH*CLaH*VH*(lH/c)*deda;          % Cm_alphadot, tail lag [Nelson]
if ~use_Mwdot, Cmad = 0; end

% Speed (compressibility) derivatives [Nelson]
if use_CLu
    CLu = Mach^2/(1 - Mach^2)*CL0;            % Prandtl-Glauert estimate
else
    CLu = 0;
end
CDu = Mach*CDM;                               % 0 until dC_D/dM is sourced
Cmu = Mach*CmM;

%% 5) Dimensional derivatives [Nelson]
k  = qbar*S/(m*U0);
Xu = -k*(CDu + 2*CD0);
Xw =  k*(CL0 - CDa);
Zu = -k*(CLu + 2*CL0);
Zw = -k*(CLa + CD0);
Mu =  qbar*S*c/(Iy*U0)*Cmu;
Mw =  qbar*S*c/(Iy*U0)*Cma;
Mq =  qbar*S*c^2/(2*Iy*U0)*Cmq;
Mwd = qbar*S*c^2/(2*Iy*U0^2)*Cmad;            % M_wdot [1/m]

Xde = 0;                                      % neglected (as in original)
Zde = -qbar*S/m*CLde;
Mde =  qbar*S*c/Iy*Cmde;

%% 6) State space
A = [ Xu,          Xw,          0,            -g;
      Zu,          Zw,          U0,            0;
      Mu + Mwd*Zu, Mw + Mwd*Zw, Mq + Mwd*U0,   0;
      0,           0,           1,             0 ];
B = [ Xde; Zde; Mde + Mwd*Zde; 0 ];
C = [0 0 0 1];
D = 0;

info = struct('U0',U0,'g',g,'m',m,'Iy',Iy,'S',S,'c',c,'b',b,'h',h, ...
    'Mach',Mach,'rho',rho,'qbar',qbar,'CL0',CL0,'CLu',CLu,'CDu',CDu, ...
    'etaH',etaH,'tauE',tauE,'VH',VH,'deda',deda,'CLde',CLde,'Cmde',Cmde, ...
    'Cmq',Cmq,'Cmad',Cmad,'Xu',Xu,'Xw',Xw,'Zu',Zu,'Zw',Zw,'Mu',Mu, ...
    'Mw',Mw,'Mq',Mq,'Mwd',Mwd,'Zde',Zde,'Mde',Mde,'legacy',legacy, ...
    'de_sign',-1);
end

function v = getopt(s, name, default)
if isfield(s, name), v = s.(name); else, v = default; end
end
