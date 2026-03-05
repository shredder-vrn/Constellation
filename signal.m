clear;

% Точки в первой четверти (x, y) - обновленные координаты
x_q1 = [0.5, 1.5, 2.5, 3.5, 4.5, 3.5, 2.5, 1.5];
y_q1 = [2.5, 1.5, 0.5, 1.5, 2.5, 3.5, 4.5, 3.5];

% Отражаем по всем 4 четвертям
% Q1: (+x, +y), Q2: (-x, +y), Q3: (-x, -y), Q4: (+x, -y)
in = [ x_q1, -x_q1, -x_q1,  x_q1];  % In-Phase (ось X)
qu = [ y_q1,  y_q1, -y_q1, -y_q1];  % Quadrature (ось Y)

% Формируем комплексные точки созвездия
const = in + 1i*qu;

% Рисуем созвездие по вашему шаблону
figure;
scatterplot(const, 1, 0, '*');
grid on;
xlabel('In-Phase');
ylabel('Quadrature');
title('Custom 32-QAM Constellation');
axis equal;
axis([-5 5 -5 5]); % Немного расширил границы для лучшей видимости точек 4.5

% Дополнительно: подписать точки для наглядности (опционально)
% text(real(const), imag(const), num2str((1:length(const))'), ...
%      'FontSize', 8, 'Color', 'red');