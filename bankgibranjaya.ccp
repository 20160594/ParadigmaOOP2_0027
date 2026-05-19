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

   
    virtual void potongAdmin() = 0;

    void tampilInfo() {
        cout << "Nasabah : " << namaNasabah << endl;
        cout << "Saldo   : Rp " << saldo << endl;
    }

    virtual ~RekeningBank() {}
};


class RekeningBank_Syariah : public RekeningBank {
public:
    RekeningBank_Syariah(string nama, double saldo)
        : RekeningBank(nama, saldo) {}

    void potongAdmin() override {
        cout << "[Syariah] Tidak ada potongan admin." << endl;
    }
};


class RekeningBank_Konvensional : public RekeningBank {
public:
    RekeningBank_Konvensional(string nama, double saldo)
        : RekeningBank(nama, saldo) {}

    void potongAdmin() override {
        saldo -= 15000;
        cout << "[Konvensional] Potongan admin Rp 15.000 berhasil." << endl;
    }
};


class RekeningPremium : public RekeningBank {
public:
    RekeningPremium(string nama, double saldo)
        : RekeningBank(nama, saldo) {}

    void potongAdmin() override {
        if (saldo > 10000000) {
            cout << "[Premium] Saldo > Rp 10.000.000 → Bebas biaya admin." << endl;
        } else {
            saldo -= 50000;
            cout << "[Premium] Saldo ≤ Rp 10.000.000 → Potongan admin Rp 50.000." << endl;
        }
    }
};


int main() {
    vector<RekeningBank*> rekening = {
        new RekeningBank_Syariah("Aisyah", 3000000),
        new RekeningBank_Konvensional("Budi", 2500000),
        new RekeningPremium("Citra", 15000000),  // bebas admin
        new RekeningPremium("Dani", 8000000)     // kena potongan
    };

    cout << "===== PROSES AKHIR BULAN - Bank Gibran Jaya =====" << endl;

    for (RekeningBank* rek : rekening) {
        cout << "-------------------------------------------------" << endl;
        rek->tampilInfo();
        rek->potongAdmin();
        rek->tampilInfo();
        cout << endl;
    }

    // Bersihkan memori
    for (RekeningBank* rek : rekening) delete rek;

    return 0;
}