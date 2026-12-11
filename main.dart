import 'dart:io';
import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

void main(){
  bool jalan = true;
  List<Produk> Katalog = [];
  int nomor = 1;

  tampilmenu(){
    print('==================================');
    print('--Supermarket Apa Adanya--');
    print('==================================');
    print('1. Tambah Produk');
    print('2. Lihat Produk');
    print('3. Hapus Produk');
    print('==================================');
  }
  tambahproduk(){
    print('--Tambah Produk--');
    print('==================================');
    print('1. Produk Susu Steril');
    print('2. Produk Susu UHT');
    print('==================================');
    stdout.write('Pilih produk(1/2): ');
      var pilihproduk = int.parse(stdin.readLineSync()!);
    
    switch (pilihproduk){
      case 1:
        stdout.write('Nama Produk Susu Steril: ');
          var nama_produk = stdin.readLineSync()!;
        stdout.write('Harga Produk Susu Steril: ');
          var harga_produk = double.parse(stdin.readLineSync()!);
        stdout.write('Kemasan Produk Susu Steril (1. Kaca/2. Kaleng): ');
          var kemasan_produk = stdin.readLineSync()!;
          kemasan_produk = (kemasan_produk == '1') ? 'kaca' : (kemasan_produk == '2') ? 'kaleng' : '';
        stdout.write('Apakah Ada Diskon (ya/tidak): ');
          var verifdiskon = stdin.readLineSync()!;
        
        var inputdiskon = 0;
        if(verifdiskon.toLowerCase() == 'ya'){
          stdout.write('Berapa Persen Diskon? (Tanpa %): ');
            inputdiskon = int.parse(stdin.readLineSync()!);
        }

        var produkbaru = Produksususteril(
          id: nomor,
          nama: nama_produk,
          harga: harga_produk,
          kemasan: kemasan_produk,
        );

        if(inputdiskon > 0){
          produkbaru.sethargadiskon = produkbaru.hargaDiskon(inputdiskon, produkbaru.getharga);
        }
        
        Katalog.add(produkbaru);
        break;

      case 2:
        stdout.write('Nama Produk Susu UHT: ');
          var nama_produk = stdin.readLineSync()!;
        stdout.write('Harga Produk Susu UHT: ');
          var harga_produk = double.parse(stdin.readLineSync()!);
        stdout.write('Rasa Produk Susu Steril: ');
          var rasa_produk = stdin.readLineSync()!;
        
        var produkbaru = Produksusuuht(
          id: nomor,
          nama: nama_produk,
          harga: harga_produk,
          rasa: rasa_produk
        );

        Katalog.add(produkbaru);
        break;
    }

    nomor++;
    print('Produk Berhasil Ditambahkan!');
  }

  lihatproduk(){
    var nomor = 1;
    print('==================================');
    print('--Lihat Produk--');
    if(Katalog.isEmpty){
      print('Belum ada produk yang ditambahkan!');
    } else { 
      for(var element in Katalog){
        if (element is Produksususteril){
          print('${nomor}. id: ${element.getid} | nama: ${element.getnama} | harga: ${element.getharga} | kemasan: ${element.getkemasan} | diskon: ${element.gethargadiskon > 0 ? element.gethargadiskon : 'Tidak Ada Diskon'}');
        } else if (element is Produksusuuht){
          print('${nomor}. id: ${element.getid} | nama: ${element.getnama} | harga: ${element.getharga} | rasa: ${element.getrasa}');
        }
      nomor++;
      }
    }
    print('==================================');

  }

  hapusproduk(){
    lihatproduk();
    if(Katalog.length > 0){
      stdout.write('Pilih id produk yang ingin dihapus (1/2/3/...)');
        var input_hapus = int.parse(stdin.readLineSync()!);
      var posisi = -1;
      var produkterpilih;
      for(int i = 0; i < Katalog.length; i++){
        if(Katalog[i].getid == input_hapus){
          produkterpilih = Katalog[i];
          posisi = i;
        }
      }

      if(posisi == -1){
        print('Produk tidak ada dalam list!');
      } else {
        stdout.write('Apakah Anda yakin ingin menghapus produk ${produkterpilih.getnama}? (ya/tidak): ');
          var verifhapus = stdin.readLineSync()!;
        if(verifhapus.toLowerCase() == 'ya'){
          Katalog.removeAt(posisi);
          print('Produk berhasil dihapus!');
        } else {
          print('produk tidak jadi dihapus!');
        }
      }
    }
    
  }

  while (jalan == true){
    tampilmenu();
    stdout.write('Pilih menu (1/2/3): ');
      var pilihmenu = int.parse(stdin.readLineSync()!);
    switch(pilihmenu){
      case 1:
        tambahproduk();
        break;
      case 2:
        lihatproduk();
        break;
      case 3:
        hapusproduk();
        break;
    }
  }
}