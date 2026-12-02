#include <iostream>
#include <vector>
#include <cstdlib>
#include <ctime>
using namespace std;

vector<int> ost(vector<int> m,vector<int> g){
    int n=g.size();
    for(int i=0;i+n<=(int)m.size();i++){
        if(m[i]==1){
            for(int j=0;j<n;j++)m[i+j]^=g[j];
        }
    }
    return vector<int>(m.end()-(n-1),m.end());
}

vector<int> crc(vector<int> d,vector<int> g){
    for(int i=0;i<(int)g.size()-1;i++)d.push_back(0);
    return ost(d,g);
}

bool err(vector<int> r){
    for(int b:r)if(b==1)return true;
    return false;
}

void show(vector<int> v){
    for(int b:v)cout<<b;
    cout<<endl;
}

void run(int n,vector<int> g){
    vector<int> d(n);
    for(int i=0;i<n;i++)d[i]=rand()%2;
    vector<int> c=crc(d,g);
    cout<<"данные, n = "<<n<<":"<<endl;
    show(d);
    cout<<"crc: ";
    show(c);
    vector<int> p=d;
    p.insert(p.end(),c.begin(),c.end());
    vector<int> r=ost(p,g);
    cout<<"остаток на приемнике: ";
    show(r);
    cout<<(err(r)?"обнаружена ошибка":"ошибок нет")<<endl;
    p[n/2]^=1;
    r=ost(p,g);
    cout<<"искажен бит "<<n/2<<", остаток: ";
    show(r);
    cout<<(err(r)?"обнаружена ошибка":"ошибок нет")<<endl<<endl;
}

int main(){
    srand(time(0));
    int num=12;
    vector<int> g={1,1,0,1,1,1,1,0};
    cout<<"g = x7+x6+x4+x3+x2+x = ";
    show(g);
    cout<<endl;

    run(20+num,g);

    run(250,g);

    int n=250;
    vector<int> d(n);
    for(int i=0;i<n;i++)d[i]=rand()%2;
    vector<int> c=crc(d,g);
    vector<int> p=d;
    p.insert(p.end(),c.begin(),c.end());
    int yes=0,no=0;
    for(int i=0;i<(int)p.size();i++){
        p[i]^=1;
        if(err(ost(p,g)))yes++;
        else no++;
        p[i]^=1;
    }
    cout<<"искажений: "<<p.size()<<endl;
    cout<<"ошибка обнаружена: "<<yes<<endl;
    cout<<"ошибка не обнаружена: "<<no<<endl;
    return 0;
}
