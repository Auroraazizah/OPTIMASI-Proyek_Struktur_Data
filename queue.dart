import 'tugas.dart';

class AntreanTugas {
  Map<int, Tugas> _antreanTugas = {}; 
  int front = 0;
  int rear = -1; 
  int maxQueue = 100; 

  AntreanTugas() {
    front = 0;
    rear = -1;
    _antreanTugas = {};
  }

  bool isEmpty() {
    return rear == -1;
  }

  bool isFull() {
    return rear == maxQueue - 1;
  }

  void enqueue(Tugas tugasBaru) {
    if (isFull()) {
      print("Antrean Penuh! (Queue Overflow)");
    } else {
      rear += 1;
      _antreanTugas[rear] = tugasBaru; 
    }
  }

  Tugas? peek() {
    if (isEmpty()) return null;
    return _antreanTugas[front];
  }

  Tugas? dequeue() {
    if (isEmpty()) {
      print("Antrean Kosong! (Queue Underflow)");
      return null;
    } else {
      Tugas? data = _antreanTugas[front];
    
      for (int i = front; i < rear; i++) {
        _antreanTugas[i] = _antreanTugas[i + 1]!;
      }
      
      _antreanTugas.remove(rear); 
      rear--;
      
      return data;
    }
  }

  Tugas?  Mengambiltugas(int index){
    if(index < 0 || index > rear){
      return null;
    }
    return _antreanTugas[index];
  }
  
  int get length => rear + 1;
}
