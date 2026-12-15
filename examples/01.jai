#import,file "../module.jai";
#import "Basic";

main :: () {
   q: Queue(int);

   for 0..5 {
      Enqueue(*q, it);
   }

   while true {
      success, item := Dequeue(*q);
      if (!success) break;

      print("item: %\n", item);
   }
}

