num=12;
x=num;
y=num+7;
s=gold(x,y);
p=length(s);
fprintf('x = %s, y = %s\n',dec2bin(x,5),dec2bin(y,5));
disp('последовательность голда:')
disp(num2str(s,'%d'))

r=zeros(1,p+1);
fprintf('сдвиг | биты | автокорреляция\n');
for k=0:p
    sh=circshift(s,k);
    c=sum(sh==s)-sum(sh~=s);
    r(k+1)=c/p;
    fprintf('%2d | %s | %d/%d\n',k,num2str(sh,'%d'),c,p);
end

x2=x+1;
y2=y-5;
s2=gold(x2,y2);
fprintf('x = %s, y = %s\n',dec2bin(x2,5),dec2bin(y2,5));
disp('новая последовательность голда:')
disp(num2str(s2,'%d'))

c=sum(s==s2)-sum(s~=s2);
fprintf('взаимная корреляция: %d/%d = %.4f\n',c,p,c/p);

a=2*s-1;
b=2*s2-1;
xc=xcorr(a,b,0)/p
ac=autocorr(a,'NumLags',p-1)


figure;
plot(0:p,r,0:p-1,ac);
grid on;
xlabel('lag')
ylabel('R')
legend('циклическая','autocorr')
title('автокорреляция последовательности голда')


function s=gold(x,y)
rx=bitget(x,5:-1:1);
ry=bitget(y,5:-1:1);
s=zeros(1,31);
for k=1:31
    s(k)=xor(rx(5),ry(5));
    fx=xor(rx(4),rx(5));
    fy=xor(ry(2),ry(5));
    rx=[fx rx(1:4)];
    ry=[fy ry(1:4)];
end
end
