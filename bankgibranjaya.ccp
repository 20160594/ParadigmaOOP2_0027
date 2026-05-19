#include <iostream>
#include <vector>
using namespace std;


class RekeningBank {
protected:
    string namaNasabah;
    double saldo;

public:
    RekeningBank(string nama, double saldo) 
        : namaNasabah(nama), saldo(saldo) {}

    // Pure virtual function
    virtual void potongAdmin() = 0;

    void tampilInfo() {
        cout << "Nasabah : " << namaNasabah << endl;
        cout << "Saldo   : Rp " << saldo << endl;
    }

    virtual ~RekeningBank() {}
};
