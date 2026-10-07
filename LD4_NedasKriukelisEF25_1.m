clear; close all;


r = @(x, y) sqrt(x.^2 + y.^2);
z = @(r) exp(r.^2);

x = -1:0.05:1;
y = -1:0.05:1;
[X, Y] = meshgrid(x, y);
R = r(X, Y);
Z = z(R);

figure('Name', '1a) Pavirsiaus grafikas');
surf(X, Y, Z);
colormap(cool);
shading interp;
colorbar;
grid on;
view(10, 30);
xlabel('x');
ylabel('y');
zlabel('z');
title('Pavirsius z = e^{r^2}, r = \surd(x^2 + y^2)');

%% 

f = @(x, y) sin((x.^2 + y.^2) / 20) .* exp(-(x.^2 + y.^2));

xv = linspace(-2, 2, 20);
yv = linspace(-2, 2, 20);
zv = linspace(-1, 1, 20);
[Xv, Yv, Zv] = meshgrid(xv, yv, zv);
V = f(Xv, Yv);

figure('Name', '1b) Turio grafikas');
h = slice(Xv, Yv, Zv, V, [-1 0 1], [-1 0 1], [-0.5 0 0.5]);  % pjūviai
set(h, 'EdgeColor', 'none');
colormap(cool);
shading interp;
colorbar;
grid on;
axis tight;
view(15, 30);
xlabel('x');
ylabel('y');
zlabel('z');
title('Turio grafikas f(x,y) = sin((x^2+y^2)/20) \cdot e^{-(x^2+y^2)}');
%% 

zf = @(x, y) 1 - (x.^2 + y.^2);

xs = -2:0.1:2;
ys = -2:0.1:2;
[Xs, Ys] = meshgrid(xs, ys);
Zs = zf(Xs, Ys);

figure('Name', '5 variantas');
s = surf(Xs, Ys, Zs);
set(s, 'FaceColor', 'b', 'EdgeColor', 'none');
alpha(s, 0.5);
grid on;
view(-37.5, 30);
xlabel('x');
ylabel('y');
zlabel('z');
title('Pavirsius z = 1 - (x^2 + y^2)');