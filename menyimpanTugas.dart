import 'dart:io';
import 'queue.dart';
import 'tugas.dart';
import 'energi.dart';
import 'penyaringan.dart';
import 'pencarian.dart';

class Menyimpantugas {
  List<Tugas> _daftarMasterTugas = [];
  final EnergiBiologis _pengukurEnergi = EnergiBiologis();
  final File _filePenyimpanan = File("daftarTugas.csv");

  Menyimpantugas(){
    muatDariFile();
  }

  void tambahTugas(Tugas newTugas){
    _daftarMasterTugas.add(newTugas);
    print("Tugas ${newTugas.namaTugas} berhasil ditambahkan!");
    simpanKeFile();
  }

  void simpanKeFile(){
    try{
        String dataTeks = "";
        dataTeks += "nama_tugas,deadline,pilihan_kategori\n";
        
        for(var tugas in _daftarMasterTugas){
          String namaAman = '"${tugas.namaTugas.replaceAll(',', '-')}"';
          int pilihanKategori = 4;
          if(tugas.kategori == 'Penting dan Mendesak'){
            pilihanKategori = 1;
          }else if(tugas.kategori == 'Penting dan Tidak Mendesak'){
            pilihanKategori = 2;
          }else if(tugas.kategori == 'Tidak Penting dan Mendesak'){
            pilihanKategori = 3;
          }else if(tugas.kategori == 'Tidak Penting dan Tidak Mendesak'){
            pilihanKategori = 4;
          }else{
            print("Kategori yang dipilih tidak terdaftar");
          }
          dataTeks += "$namaAman,${tugas.deadline},$pilihanKategori\n";
        }
        _filePenyimpanan.writeAsStringSync(dataTeks);
    }catch (e){
        print("Gagal Menyimpan Data Tugas ke File : $e");
    }
  } 

  void muatDariFile(){
    try{
        if(!_filePenyimpanan.existsSync()) return;
        List<String> barisData = _filePenyimpanan.readAsLinesSync();
        _daftarMasterTugas.clear();

        if(barisData.isEmpty) return;

        for(int i = 1; i < barisData.length; i++){
          String baris = barisData[i].trim();
          if(baris.isEmpty)continue;

          List<String> potongan = [];
          String kata = "";
          bool diDalamKutip = false;

          for(int j = 0; j < baris.length; j++){
            String karakter = baris[j];

            if(karakter == '""'){
              diDalamKutip = !diDalamKutip;
            }else if(karakter == ','){
              potongan.add(kata.trim());
              kata = "";
            }else{
              kata += karakter;
            }
          }
          potongan.add(kata.trim());
          if(potongan.length < 3) continue;

          String nama = potongan[0].trim();
          DateTime deadline = DateTime.parse(potongan[1].trim());
          int pilihanKategori = int.parse(potongan[2].trim());
          _daftarMasterTugas.add(Tugas(nama, deadline, pilihanKategori));
        }
    }catch (e){
      print("Gagal membaca data dari file $e");
    }
  }

  void printRekomendasiTugas(){
    print("==========================================================================================");
    if(_daftarMasterTugas.isEmpty){
      print("\nBelum ada tugas yang disimpan.");
      return;
    }

    int energiTubuhSaatIni = _pengukurEnergi.HitungEnergiSaatIni();
    print("Energi anda saat ini : $energiTubuhSaatIni /4");

    Map<String, List<Tugas>> hasilPenyaringan = Penyaringan.saringBerdasarkanEnergi(_daftarMasterTugas, energiTubuhSaatIni);
    List<Tugas> tugasLolosSaring = hasilPenyaringan['Lolos'] ?? hasilPenyaringan['lolos'] ?? [];
    List<Tugas> tugasDiTangguhkan = hasilPenyaringan['Tunda'] ?? hasilPenyaringan['tunda'] ?? [];

    if(tugasLolosSaring.isEmpty){
      print("Energi Anda saat ini terlalu rendah $energiTubuhSaatIni /4 untuk tugas yang tersedia.");
      print("Sistem menyarankan Anda untuk ISTIRAHAT TOTAL demi menghindari burnout.");
    }

    if(tugasDiTangguhkan.isNotEmpty){
      print("Daftar Tugas yang di tangguhkan sementara: ");
      for(var tugas in tugasDiTangguhkan){
        print("- ${tugas.namaTugas} membutuhkan energi ${tugas.kebutuhanEnergi} /4 untuk mengerjakannya");
      }
    }

    List<Tugas> tugasTerurut = Penyaringan.urutkanBerdasarkanDeadline(tugasLolosSaring);
    AntreanTugas antreanRekomendasi = AntreanTugas();
    for(var t in tugasTerurut){
      antreanRekomendasi.enqueue(t);
    }

    print("\nREKOMENDASI TUGAS UNTUK ANDA SAAT INI: ");
    Tugas? tugasTerbaik =antreanRekomendasi.peek();
    if(tugasTerbaik != null){
      tugasTerbaik.PrintTugas();
    }

    if(antreanRekomendasi.length > 1){
      print("REKOMENDASI TUGAS LAIN SESUAI DENGAN ENERGI ANDA SAAI INI!");
      for(int i = 1; i < antreanRekomendasi.length; i++){
        Tugas? tuganLain = antreanRekomendasi.Mengambiltugas(i);
        if(tuganLain != null){
          print("- ${tuganLain.namaTugas} sisa waktu ${tuganLain.waktu()}");
        }
      }
    }
  }
  
  void tugasSelesaiTerdepan(){
    if(_daftarMasterTugas.isEmpty){
      print("Tugas Masih Kosong");
      return;
    }
    int energiTubuhSaatIni = _pengukurEnergi.HitungEnergiSaatIni();
    Map<String, List<Tugas>> hasilSaring = Penyaringan.saringBerdasarkanEnergi(_daftarMasterTugas, energiTubuhSaatIni);
    List<Tugas> tugasLolosSaring = hasilSaring['lolos']!;

    if(tugasLolosSaring.isEmpty){
      print("Tidak ada tugas aktif yang sesuai dengan energi anda saat ini");
      return;
    }

    List<Tugas> tugasTerurut = Penyaringan.urutkanBerdasarkanDeadline(tugasLolosSaring);
    AntreanTugas antreanRekomendasi = AntreanTugas();
    for(var t in tugasTerurut){
      antreanRekomendasi.enqueue(t);
    }

    Tugas? tugasSelesai = antreanRekomendasi.dequeue();
    if(tugasSelesai != null){
      _daftarMasterTugas.removeWhere((t) => t.namaTugas.toLowerCase() == tugasSelesai.namaTugas.toLowerCase());
      print("\nBERHASIL MENYELESAIKAN TUGAS ANDA!");
      print("Tugas ${tugasSelesai.namaTugas} telah sukses diselesaikan dan akan dihapus otomatis dari antrean");
      simpanKeFile();
    }
  }

  void TugasYangInginDiHapus(String namaTugasDihapus){
    int indexDitemukan = -1;

    for(int i = 0; i < _daftarMasterTugas.length; i++){
      if(_daftarMasterTugas[i].namaTugas.toLowerCase() == namaTugasDihapus.toLowerCase()){
      indexDitemukan = i;
      break;
      }
    }

    if(indexDitemukan == -1){
      print("Tugas $namaTugasDihapus tidak ditemukan");
    }else{
      _daftarMasterTugas.removeAt(indexDitemukan);
      print("Tugas $namaTugasDihapus berhasil dihapus");
    }

    simpanKeFile();
  }

  void editTugas(String namaTugasLama, String namaTugasBaru, DateTime deadlineBaru, int kategoriBaru){
    int indexDitemukan = -1;

    for(int i = 0; i < _daftarMasterTugas.length; i++){
      if(_daftarMasterTugas[i].namaTugas.toLowerCase() == namaTugasLama.toLowerCase()){
      indexDitemukan = i;
      break;
      }
    }

    if(indexDitemukan == -1){
      print("Tugas $namaTugasLama tidak ditemukan");
    }else{
      _daftarMasterTugas[indexDitemukan] = Tugas(namaTugasBaru, deadlineBaru, kategoriBaru);
      print("Tugas $namaTugasBaru berhasil di edit!");
    }

    simpanKeFile();
  }

  void TampilkanSemuaTugas(){
    if(_daftarMasterTugas.isEmpty){
      print("Tidak ada Tugas");
      return;
    }

    print("\n======= DAFTAR SELURUH TUGAS YANG ANDA MILIKI =======");
    print("Tugas yang Anda miliki sebanyak: ${_daftarMasterTugas.length} Tugas");
    for(int i = 0; i < _daftarMasterTugas.length; i++){
      Tugas t = _daftarMasterTugas[i];
      print("${i + 1}. Nama Tugas: ${t.namaTugas}");
      print("- Deadline Tugas : ${t.deadline.day}-${t.deadline.month}-${t.deadline.year}");
      print("- Beban Fisik    : ${t.kebutuhanEnergi}/4");
      print("- Sisa Waktu     : ${t.waktu()}");
      print("- Kategori Tugas : ${t.kategori}");
      print("===================================================");
    }
  }

  void PencarianTugasBerdasarkanNama(String namaDicari){
    if(_daftarMasterTugas.isEmpty){
      print("Daftar Tugas Masih Kosong");
      return;
    }

    int indexDitemukan = Pencarian.cariTugas(_daftarMasterTugas, namaDicari);
    if(indexDitemukan == -1){
      print("Tugas $namaDicari tidak ditemukan di daftar tugas");
    }else{
      print("Tugas $namaDicari terdapat di dalam daftar tugas");
      _daftarMasterTugas[indexDitemukan].PrintTugas();
    }
  }
}