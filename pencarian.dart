import 'tugas.dart';

class Pencarian {
  static int cariTugas(List<Tugas> daftarTugas, String namaDicari){
    for(int i = 0; i < daftarTugas.length; i++){
      if(daftarTugas[i].namaTugas.toLowerCase() == namaDicari.toLowerCase()){
        return i;
      }
    }
    return -1;
  }
}