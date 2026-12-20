gelir = 39000;
gider = 30930;
net_aylik = gelir - gider; %8070

aylar = 1:12;
birikim_sabit = net_aylik * aylar;
birikim_tasarruf15 = (gelir - gider * 0.85) * aylar;

disp('Aylik net kalan (TL):')
disp(net_aylik)

disp('12. ay mevcut birikim (TL):')
disp(birikim_sabit(end))

disp('12.ay %15 tasarruflu birikim(TL):')
disp(round(birikim_tasarruf15(end)))

plot(aylar, birikim_sabit, '-o', aylar, birikim_tasarruf15, '--s');
grid on;
xlabel('Ay');
ylabel('Birikim(TL)');
legend('Mevcut Net Kalan', '%15 Gider Azaltma', 'Location', 'northwest');
title('12 Aylık Birikim Senaryosu');
saveas(gcf, 'birikim_grafik.png');

