import 'tugas.dart';

class Penyaringan {
  static Map<String, List<Tugas>> saringBerdasarkanEnergi(List<Tugas> daftarTugas, int energiTubuh){
    List<Tugas> lolos = [];
    List<Tugas> tunda = [];

    for(int i = 0; i < daftarTugas.length; i++){
      Tugas t = daftarTugas[i];
      if(t.kebutuhanEnergi <= energiTubuh){
        lolos.add(t);
      }else{
        tunda.add(t);
      }
    }
    return{'lolos' : lolos, 'tunda' : tunda};
  }

  static List<Tugas> urutkanBerdasarkanDeadline(List<Tugas> daftar){
    if(daftar.length <= 1){
      return daftar;
    }
    
    List<Tugas> listTugasTerurut = List.from(daftar);

    for(int i = 1; i < listTugasTerurut.length; i++){
      Tugas kunci = listTugasTerurut[i];
      int j = i - 1;

      while (j >= 0 && (
        listTugasTerurut[j].deadline.isAfter(kunci.deadline) || 
        (listTugasTerurut[j].deadline.isAtSameMomentAs(kunci.deadline) && listTugasTerurut[j].bobotPrioritas > kunci.bobotPrioritas)
      )) {
        listTugasTerurut[j + 1] = listTugasTerurut[j];
        j = j - 1;
      }
      
      listTugasTerurut[j + 1] = kunci;

    }
    return listTugasTerurut;
  }
}