#include <iostream>
#include <vector>
using namespace std;

vector<int> gold(int x,int y){
    int rx[5],ry[5];
    for(int i=0;i<5;i++){
        rx[i]=(x>>(4-i))&1;
        ry[i]=(y>>(4-i))&1;
    }
    vector<int> s;
    for(int k=0;k<31;k++){
        s.push_back(rx[4]^ry[4]);
        int fx=rx[3]^rx[4];
        int fy=ry[1]^ry[4];
        for(int i=4;i>0;i--){
            rx[i]=rx[i-1];
            ry[i]=ry[i-1];
        }
        rx[0]=fx;
        ry[0]=fy;
    }
    return s;
}

int corr(vector<int> a,vector<int> b){
    int c=0;
    for(int i=0;i<(int)a.size();i++){
        if(a[i]==b[i])c++;
        else c--;
    }
    return c;
}
void bin(int v){
    for(int i=4;i>=0;i--)cout<<((v>>i)&1);
}
void show(vector<int> s){
    for(int b:s)cout<<b;
    cout<<endl;
}

int main(){
    int num=12;
    int x=num,y=num+7;
    vector<int> s=gold(x,y);
    int p=s.size();
    cout<<"x = ";bin(x);cout<<", y = ";bin(y);cout<<endl;
    cout<<"последовательность голда:"<<endl;
    show(s);

    cout<<"сдвиг | биты | автокорреляция"<<endl;
    vector<int> sh=s;
    for(int k=0;k<=p;k++){
        int c=corr(s,sh);
        cout<<k<<" | ";
        for(int b:sh)cout<<b;
        cout<<" | "<<c<<"/"<<p<<endl;
        sh.insert(sh.begin(),sh.back());
        sh.pop_back();
    }
    int x2=x+1,y2=y-5;
    vector<int> s2=gold(x2,y2);
    cout<<"x = ";bin(x2);cout<<", y = ";bin(y2);cout<<endl;
    cout<<"новая последовательность голда:"<<endl;
    show(s2);

    int c=corr(s,s2);
    cout<<"взаимная корреляция: "<<c<<"/"<<p<<" = "<<(double)c/p<<endl;
    return 0;
}
