import 'dart:io';
import 'tugas.dart';
import 'menyimpanTugas.dart';

void main(){
  Menyimpantugas tugas = Menyimpantugas();
  bool berjalan = true;

  print("=========================================================");
  print("SISTEM MANAJEMEN WAKTU : OPTIMASI PRODUKTIVITAS MANUSIAWI");
  print("=========================================================");

  while(berjalan){
    print("\nMenu Utama Sistem Manajemen Waktu: ");
    print("1. Tampilkan Semua Tugas");
    print("2. Tambah Tugas Baru");
    print("3. Lihat Rekomendasi Tugas Berbasis Energi Real-Time");
    print("4. Selesaikan Tugas Teratas");
    print("5. Hapus Tugas");
    print("6. Edit Tugas");
    print("7. Cari Tugas Pada Daftar Tugas");
    print("8. Keluar Sistem");
    stdout.write("Pilih menu (Ketik 1-8 untuk memilih menu): ");
    int? pilihanmenu = int.tryParse(stdin.readLineSync()?? '');

    if(pilihanmenu == null || pilihanmenu < 1 || pilihanmenu > 8){
      print("Menu tidak tersedia! Silahkan pilih angka 1 sampai 8.");
      continue;
    }

    switch(pilihanmenu){
      case 1:
      tugas.TampilkanSemuaTugas();
      break;

      case 2:
      stdout.write("Masukkan nama Tugas: ");
      String namaTugas = stdin.readLineSync()?? " ";
      if(namaTugas.isEmpty){
        namaTugas = "Tugas Tanpa Nama";
      }
      DateTime? deadline;

      while(deadline == null){
        stdout.write("Masukkan Tanggal Deadline Tugas (Format YYYY-MM-DD, contoh 2026-05-30): ");
        String tanggal = stdin.readLineSync()?? "";
        deadline = DateTime.tryParse(tanggal);

        if(deadline == null){
          print("Format tanggal salah! Silahkan coba lagi.");
        }
      }

      int? pilihKategori;
      while(pilihKategori == null || pilihKategori < 1 || pilihKategori > 4){
        stdout.write("\nKATEGORI MATRIKS EISENHOWER TUGAS");
        print("\n1. Penting dan Mendesak (Kuadran 1)");
        print("2. Penting dan Tidak Mendesak (Kuadran 2)");
        print("3. Tidak Penting dan Mendesak (Kuadran 3)");
        print("4. Tidak Penting dan Tidak Mendesak (Kuadran 4)");

        stdout.write("Masukkan pilihan kategori (Ketik angka 1-4): ");
        pilihKategori = int.tryParse(stdin.readLineSync()?? ""); 

        if(pilihKategori == null || pilihKategori < 1 || pilihKategori > 4){
          print("Error : Pilihan tidak Valid!");
        }
      }

      Tugas tugasbaru = Tugas(namaTugas, deadline, pilihKategori);
      tugas.tambahTugas(tugasbaru);
      break;

      case 3:
      tugas.printRekomendasiTugas();
      break;

      case 4:
      tugas.tugasSelesaiTerdepan();
      break;

      case 5:
      print("\n======= TUGAS YANG INGIN ANDA HAPUS ======");
      stdout.write("Masukkan Nama Tugas yang ingin dihapus: ");
      String nama = stdin.readLineSync() ?? " ";
      tugas.TugasYangInginDiHapus(nama);
      break;

      case 6:
      print("\n======= TUGAS YANG INGIN ANDA EDIT ======");
      stdout.write("Masukkan nama Tugas lama yang ingin di edit dengan format nama tugas diberi tanda petik 2 "": ");
      String namaLama = stdin.readLineSync() ?? " ";

      if(namaLama.isEmpty){
        print("Nama tugas lama tidak boleh kosong!");
        break;
      }

      stdout.write("Masukkan Nama Tugas Baru: ");
      String namaBaru = stdin.readLineSync() ?? namaLama;

      DateTime? deadlineBaru;
      while(deadlineBaru == null){
        stdout.write("Masukkan Tanggal baru dengan format YYYY-MM-DD (contoh 2026-06-01): ");
        deadlineBaru = DateTime.tryParse(stdin.readLineSync() ?? "");
        if(deadlineBaru == null){
          print("Format Tanggal Salah! Silahkan Masukkan Kembali.");
        }
      }

      int? pilihKategoriBaru;
      while(pilihKategoriBaru == null || pilihKategoriBaru < 1 || pilihKategoriBaru > 4){
        stdout.write("\nKATEGORI MATRIKS EISENHOWER TUGAS");
        print("\n1. Penting dan Mendesak (Kuadran 1)");
        print("2. Penting dan Tidak Mendesak (Kuadran 2)");
        print("3. Tidak Penting dan Mendesak (Kuadran 3)");
        print("4. Tidak Penting dan Tidak Mendesak (Kuadran 4)");

        stdout.write("Masukkan pilihan kategori (Ketik angka 1-4): ");
        pilihKategoriBaru = int.tryParse(stdin.readLineSync()?? ""); 

        if(pilihKategoriBaru == null || pilihKategoriBaru < 1 || pilihKategoriBaru > 4){
          print("Error : Pilihan tidak Valid!");
        }
      }

      tugas.editTugas(namaLama, namaBaru, deadlineBaru, pilihKategoriBaru);
      break;

      case 7:
      stdout.write("Masukkan nama tugas yang Anda cari: ");
      String namaTugas = stdin.readLineSync() ?? "";

      if(namaTugas.isEmpty){
        print("Nama Tugas tidak boleh kosong!");
      }else{
        tugas.PencarianTugasBerdasarkanNama(namaTugas);
      }
      break;

      case 8:
      String? konfirmasi;
      while(konfirmasi != "y" && konfirmasi != "n"){
        stdout.write("Apakah Anda yakin ingin keluar dari sistem? (y/n): ");
        konfirmasi = stdin.readLineSync()?.trim().toLowerCase();

        if(konfirmasi == "y"){
          print("Terimkasih sudah menggunakan Sistem Produktivitas Manusiawi");
          berjalan = false;
        }else if(konfirmasi == "n"){
          print("Kembali ke menu utama!"); 
        }else{
          print("Inputan salah! Masukkan y untuk ya atau n untuk tidak");
        }
      }
      break;
    }
  }
}