% 2026-2027 Guz Ortalama
krediler = [4, 4, 5, 5, 5, 7];
notlar = {'B2', 'B1', 'A3', 'B3', 'B2', 'A2'}

puanlar = zeros(1, length(notlar));

for i = 1:length(notlar)
   switch notlar{i}
     case 'A1', puanlar(i) = 4.00;
     case 'A2', puanlar(i) = 3.75;
     case 'A3', puanlar(i) = 3.50;
     case 'B1', puanlar(i) = 3.25;
     case 'B2', puanlar(i) = 3.00;
     case 'B3', puanlar(i) = 2.75;
     case 'C1', puanlar(i) =  2.50;
     case 'C2', puanlar(i) = 2.25;
     case 'C3', puanlar(i) = 2.00;
     case 'D1', puanlar(i) = 1.75;
     case 'F1', puanlar(i) = 0.00;
 endswitch
end

donem_gpa = sum(krediler.*puanlar) / sum(krediler);

disp('Tahmini Donem GPA (4.00 uzerinden):')
disp(round(donem_gpa * 100) / 100)

% Bahar donemi Ortalama
hedef_gpa = 3.50;
mevcut_kredi = sum(krediler); %30
kalan_kredi = 30;

gereken_ort = (hedef_gpa * (mevcut_kredi + kalan_kredi) - sum(krediler .* puanlar)) / kalan_kredi;

disp('Hedef GPA için gelecek donem gereken ortalama:')
disp(round(gereken_ort * 100) / 100)
