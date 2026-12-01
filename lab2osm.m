pbs=46;
pue=24;
gbs=21;
feeder=2+0.4+0.5;
mimo=3;
im=1;
pen=15;

bwul=10e6;
noiseul=-174+10*log10(bwul)
sensbs=2.4+noiseul+4
maplul=pue-feeder+gbs+mimo-im-pen-sensbs


bwdl=20e6;
noisedl=-174+10*log10(bwdl)
sensue=6+noisedl+2
mapldl=pbs-feeder+gbs+mimo-im-pen-sensue


f=1800;
hbs=30;
hms=1;
d=0.01:0.001:5;

fspl=20*log10(4*pi*d*1000*f*1e6/3e8);

umi=26*log10(f/1000)+22.7+36.7*log10(d*1000);

a=3.2*(log10(11.75*hms))^2-4.97;
s1=44.9-6.55*log10(f);
s2=(47.88+13.9*log10(f)-13.9*log10(hbs))/log10(50);
s=s1*(d>=1)+s2*(d<1);
cost=46.3+33.9*log10(f)-13.82*log10(hbs)-a+s.*log10(d)+3;

h=20;
w=20;
b=40;
phi=30;
l0=32.44+20*log10(f)+20*log10(d);
l2=-16.9-10*log10(w)+10*log10(f)+20*log10(h-hms)-10+0.354*phi;
l11=-18*log10(1+hbs-h);
ka=54;
kd=18;
kf=-4+0.7*(f/925-1);
l1=l11+ka+kd*log10(d)+kf*log10(f)-9*log10(b);
walf=l0+(l1+l2).*(l1+l2>0);

figure;
plot(d,fspl,d,umi,d,cost,d,walf);
hold on;
plot([0 5],[maplul maplul],'k--');
plot([0 5],[mapldl mapldl],'k:');
grid on;
xlabel('d,км')
ylabel('PL,дБ')
legend('свободное пространство','umi nlos','cost231 hata','walfish-ikegami','mapl ul','mapl dl')

dul=max(d(cost<=maplul))
ddl=max(d(cost<=mapldl))
r=min(dul,ddl)
area=1.95*r^2
n=ceil(100/area)


dulf=max(d(umi<=maplul))
ddlf=max(d(umi<=mapldl))
rf=min(dulf,ddlf)
areaf=1.95*rf^2
nf=ceil(4/areaf)
