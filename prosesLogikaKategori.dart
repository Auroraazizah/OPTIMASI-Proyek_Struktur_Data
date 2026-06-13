class ProseslogikaKategori {
  static Map<String, dynamic> hitungBobot(int pilihanMenu){
    int energi = 3;
    int prioritas = 3;
    String namaKategori = 'Tidak ditemukan!';

    switch(pilihanMenu){
      case 1 :
        energi = 4;
        prioritas = 1;
        namaKategori = 'Penting dan Mendesak';
      break;
      case 2 :
        energi = 3;
        prioritas = 2;
        namaKategori = 'Penting dan Tidak Mendesak';
      break;
      case 3 :
        energi = 2;
        prioritas = 3;
        namaKategori = 'Tidak Penting dan Mendesak';
      break;
      case 4 :
        energi = 1;
        prioritas = 4;
        namaKategori = 'Tidak Penting dan Tidak Mendesak';
      break;
      default :
      break;
    }
    return{
      'energi' : energi,
      'prioritas' : prioritas,
      'kategori' : namaKategori
    };
  }
}