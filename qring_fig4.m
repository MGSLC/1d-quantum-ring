% % MATLAB Code: Persistent Current vs V0 and alpha
clear; close all; clc;
q_sign = -1;                            
N = 201;
hbar = 1;m = 1;R = 1;I = m*R^2;
theta = linspace(0, 2*pi, N+1);
theta(end) = [];
dtheta = theta(2) - theta(1);
alpha_range = linspace(0,1,200);
V0_vals = linspace(0,0.5,6);
E0 = zeros(length(V0_vals), length(alpha_range));
persistent_current = zeros(size(E0));
e = ones(N,1);
D2 = spdiags([e -2*e e], -1:1, N, N) / dtheta^2;
D2(1,N) = 1/dtheta^2;
D2(N,1) = 1/dtheta^2;
D1 = spdiags([-e e], [-1 1], N, N) / (2*dtheta);
D1(1,N) = -1/(2*dtheta);
D1(N,1) = 1/(2*dtheta);
for iv = 1:length(V0_vals)
    V0 = V0_vals(iv);
    V_theta = V0 * (1 + cos(theta));
    V = spdiags(V_theta(:), 0, N, N);
    for i = 1:length(alpha_range)
        alpha = alpha_range(i);
        alpha_eff = -q_sign*alpha;
        T_alpha = -hbar^2/(2*I) * (D2 + 2i*alpha_eff*D1 - alpha_eff^2 * speye(N));
        H_alpha = T_alpha + V;
        [~, E_alpha] = eigs(H_alpha, 1, 'smallestreal');
        E0(iv,i) = real(E_alpha);
    end
    persistent_current(iv,:) = -gradient(E0(iv,:), alpha_range);
end
Imax = max(abs(persistent_current),[],2);

figure('Color','w')
hold on
clr = lines(length(V0_vals));
for iv = 1:length(V0_vals)
    plot(alpha_range, persistent_current(iv,:), 'LineWidth',2.3, 'Color',clr(iv,:));
end
xlabel('$\alpha$','Interpreter','latex','FontSize',14)
ylabel('$I_g(\alpha)$ (units of $I_0$)','Interpreter','latex','FontSize',14)
ax = gca;
ax.XTick = 0:0.2:2;
ax.YTick = -0.5:0.1:0.5;
grid on
ax.FontSize = 12;
ax.LineWidth = 1;
ax.Box = 'on';
legend(arrayfun(@(v)sprintf('$V_0 = %.2f$',v),  V0_vals,'UniformOutput',false), 'Interpreter','latex', 'Location','best', 'Box','on');
text(0.02,0.97,'(a)','Units','normalized','FontSize',16,'VerticalAlignment','top');
figure('Color','w')
b = bar(V0_vals, Imax, 0.65);
b.FaceColor = [0.3 0.5 0.9];
b.EdgeColor = 'none';
hold on;
plot(V0_vals,Imax,'-o','LineWidth',2.5,'MarkerSize',7,'MarkerFaceColor','k','Color','k');
xlabel('$V_0$','Interpreter','latex','FontSize',14)
ylabel('$|I_g|^{max}$','Interpreter','latex','FontSize',14)
ax = gca;
ax.XTick = 0:0.1:2;
ax.FontSize = 12;
ax.LineWidth = 1;
ax.Box = 'on';
grid on
text(0.02,0.97,'(b)','Units','normalized','FontSize',16,'VerticalAlignment','top');