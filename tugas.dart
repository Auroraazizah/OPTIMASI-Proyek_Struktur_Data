import 'prosesLogikaKategori.dart';

class Tugas implements Comparable<Tugas>{
  final String _namaTugas;
  final DateTime _tenggatWaktuTugas;
  late final String _kategori;
  late final int _kebutuhanEnergi;
  late final int _bobotPrioritas;

  Tugas(this._namaTugas, this._tenggatWaktuTugas, int pilihanMenu){
    Map<String, dynamic> hasilBobot = ProseslogikaKategori.hitungBobot(pilihanMenu);
    this._kategori = hasilBobot['kategori'];
    this._kebutuhanEnergi = hasilBobot['energi'];
    this._bobotPrioritas = hasilBobot['prioritas'];
  }

  String get namaTugas => _namaTugas;
  DateTime get deadline => _tenggatWaktuTugas;
  String get kategori => _kategori;
  int get kebutuhanEnergi => _kebutuhanEnergi;
  int get bobotPrioritas => _bobotPrioritas;
  

  @override
  int compareTo(Tugas other) {
    if(this._tenggatWaktuTugas != other._tenggatWaktuTugas){
      return this._tenggatWaktuTugas.compareTo(other._tenggatWaktuTugas);
    }
    return this._bobotPrioritas.compareTo(other._bobotPrioritas);
  }

  String waktu(){
    int sisaHari = _tenggatWaktuTugas.difference(DateTime.now()).inDays; 
    if(sisaHari < 0){
      return "Waktu sudah terlewat";
    }else if(sisaHari == 0){
      return "Hari Ini, cepat dikerjakan";
    }else if(sisaHari == 1){
      return "Sisa waktu hanya hari besok!";
    }else{
      return "$sisaHari Hari lagi";
    }
  }

  void PrintTugas(){
    print("======= SPESIFIKASI TUGAS ANDA =======");
    print("Nama Tugas : $namaTugas");
    print("Deadline   : $deadline");
    print("Sisa Waktu : ${waktu()}");
    print("Kategori   : $kategori");
    print("Energi     : $_kebutuhanEnergi");
    print("Prioritas  : $_bobotPrioritas");
    print("======================================");
  }
}