% initialize some variables:
U0 = 1;         % pulse peak value
T = 1;          % pulse duration
t = -1:0.001:6; % time vector for plotting
tau = 1;        % R*C time constant

% rectangular input signal:
Uin = 0*t;       % initialize Uin with zeros
Uin(t>0) = U0;   % set to U0 for t>0
Uin(t>T) = 0;    % reset to 0 for t>T

% output signal:
Uout = 0*t;      % initialize Uout with zeros

% Uout after upward step (from t=0 to t=T):
Uout(t>0) = U0 * (1 - exp(-t(t>0)/tau));

% Uout after downward step (for t>T, using superposition):
% We take the signal that was rising, and subtract the delayed rising signal
Uout(t>T) = U0 * (1 - exp(-t(t>T)/tau)) - U0 * (1 - exp(-(t(t>T)-T)/tau));

% theoretical impulse response for comparison:
h = 0*t;
h(t>0) = 1/tau * exp(-(t(t>0))/tau);

% generate plot:
figure(1);
plot(t, Uin, 'r', t, Uout, 'b');
grid on; ylabel('signals'); xlabel('time t');
legend('Uin', 'Uout'); title('Exercise 1e');
