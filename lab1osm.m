
% пункты 1-3. генерация сигнала
f=9;
fmax=9;
fkot=2*fmax;
Tkot=1/fkot;

% пункт 4. дискретизация
tdiscret=0:Tkot:1-Tkot;
y=@(t)6*sin(2*pi*f*t+pi/5);
t=0:0.001:1;
y_sample=y(tdiscret);

% пункт 5. преобразование фурье
Y=fft(y_sample);
N=length(y_sample);
info=whos('y_sample');
info.bytes


% пункт 6. сравнение сигналов
figure;
plot(t,y(t));
hold on;
plot(tdiscret,y_sample,'o-');
grid on;
xlabel('t,c')
ylabel('y(t)')
legend('исходный сигнал','восстановленный сигнал')


% пункт 7. увеличение частоты дискретизации в 4 раза
fkot2=4*fkot;
Tkot2=1/fkot2;
tdiscret2=0:Tkot2:1-Tkot2;
y_sample2=y(tdiscret2);

Y2=fft(y_sample2);
N2=length(y_sample2);
freq2=fkot2*(0:N2/2)/N2;
figure;
plot(t,y(t));
hold on;
plot(tdiscret2,y_sample2,'o-');
grid on;
xlabel('t,c')
ylabel('y(t)')
legend('исходный сигнал','восстановленный сигнал')

info2=whos('y_sample2');
info2.bytes


% пункт 8. запись и анализ голоса в audacity


% пункт 9. загрузка и визуализация голоса
[voice,Fs]=audioread('voice.wav');
Nvoice=size(voice,1);
tvoice=(0:Nvoice-1)/Fs;

figure;
plot(tvoice,voice);
grid on;
xlabel('t,c')
ylabel('amplitude')
title('голосовой сигнал')


% пункт 10. количество отсчетов и частота дискретизации
[voice,Fs]=audioread('voice.wav');
Nvoice=size(voice,1)
Fs


% пункт 11. прореживание голоса
voice1=downsample(voice,10);
Fs1=Fs/10;
zvuk=audioplayer(voice1,Fs1);
play(zvuk);

figure;
plot(voice1);
grid on;
xlabel('номер отсчета')
ylabel('амплитуда')
title('голос после прореживания')


% пункт 12. спектр исходного голоса
N=length(voice);
Y=fft(voice(:,1));
freq=Fs*(0:floor(N/2))/N;

figure;
plot(freq,abs(Y(1:length(freq))));
grid on;
xlabel('f,Гц')
ylabel('amplitude')

% спектр прореженного голоса
N1=length(voice1);
Y1=fft(voice1(:,1));
freq1=Fs1*(0:floor(N1/2))/N1;

figure;
plot(freq1,abs(Y1(1:length(freq1))));
grid on;
xlabel('f,Гц')
ylabel('amplitude')


% пункт 13. влияние разрядности ацп
x=y_sample2;
N=length(x);
freq=fkot2*(0:N/2)/N;

% спектр исходного сигнала
Y=fft(x);
figure;
plot(freq,abs(Y(1:N/2+1)),'k','LineWidth',2);
hold on;

% квантование при разной разрядности
for b=[3 4 5 6]
    levels=2^b-1;
    code=round((x+6)/12*levels);
    code=max(0,min(levels,code));
    xq=code/levels*12-6;

    % средняя ошибка квантования
    error=mean(abs(x-xq));
    fprintf('%d бит: ошибка = %.4f\n',b,error);

    % спектр квантованного сигнала
    Yq=fft(xq);
    plot(freq,abs(Yq(1:N/2+1)));
end

grid on;
xlabel('f,Гц')
ylabel('amplitude')
legend('исходный','3 бита','4 бита','5 бит','6 бит')
