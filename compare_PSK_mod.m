EbNoVec = [-2:1:20];
steps=1e8;
SERVec_PSK = [];
load_system('compare_PSK');
opts = simset('SrcWorkspace','Current','DstWorkspace','Current');
set_param('compare_PSK/AWGN Channel','EsNodB','EbNodB+10*log10(5)');
set_param('compare_PSK/Error Rate Calculation PSK','numErr','1e4');
set_param('compare_PSK/Error Rate Calculation PSK','maxBits','steps');

for n = 1:length(EbNoVec)
    fprintf (1,'Running %2d step from %d\n',n,length(EbNoVec));
    EbNodB = EbNoVec(n);
    sim('compare_PSK',steps,opts);
    SERVec_PSK(n,:) = PSK_SER;    
    semilogy(EbNoVec(n),SERVec_PSK(n,1),'go-');
    hold on;
    drawnow;
end

hold off;

Asq = sum((abs(const)).^2) / length(const);
bps = log2(length(const));

% Расстояния для вашего созвездия (нормализованные на 2):
% Минимальное расстояние: sqrt(2) ≈ 1.414 (диагональ между соседними точками)
% Расстояние по осям: 2.0
% Другие расстояния: 2*sqrt(2), sqrt(8), sqrt(10), и т.д.

a1 = 1                /2;  % расстояние 1,     8 пар
a2 = sqrt(2)          /2;  % расстояние √2,    38 пар
a3 = 2                /2;  % расстояние 2,     32 пары
%a4 = 2 * sqrt(2)      /2;  % расстояние 2√2,   20 пар
%a5 = 3                /2;  % расстояние 3,     24 пары


x = 10.^(EbNoVec ./ 10);

p1 = 4  * erfc(sqrt(2 * a1^2 / Asq * bps * x) / sqrt(2));
p2 = 32 * erfc(sqrt(2 * a2^2 / Asq * bps * x) / sqrt(2));
p3 = 16 * erfc(sqrt(2 * a3^2 / Asq * bps * x) / sqrt(2));
%p4 = 20  * erfc(sqrt(2 * a4^2 / Asq * bps * x) / sqrt(2));
%p5 = 20  * erfc(sqrt(2 * a5^2 / Asq * bps * x) / sqrt(2));

pe = p1 + p2 + p3;

BER_PSK_32 = pe / length(const);

semilogy(EbNoVec,SERVec_PSK(:,1),'go',EbNoVec,BER_PSK_32,'mx:','LineWidth',1.2);
set(gca, ...
'XAxisLocation','bottom', ...
'XTickMode','auto', ...
'YTickMode','auto', ...
'FontSize',14, ...
'FontName','Arial Unicode MS', ...
'Box','on');
legend('PSK sim','PSK analit');
grid off;
xlabel('Eb/No (dB)','FontSize',14); ylabel('SER','FontSize',14);
hold off;