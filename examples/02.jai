#import,file "../module.jai";
#import "Basic";

main :: () {
   q: Queue(int);

   // Make the ring buffer wrap around: capacity 8, head ends up at 3, tail at 2.
   for 0..5  Enqueue(*q, it);
   for 1..3  Dequeue(*q);
   for 6..9  Enqueue(*q, it);

   print("forward:  ");
   for q  print("[%]=% ", it_index, it);
   print("\n");

   print("reverse:  ");
   for < q  print("[%]=% ", it_index, it);
   print("\n");

   for * q  it.* *= 10;
   print("x10:      ");
   for q  print("% ", it);
   print("\n");

   empty: Queue(int);
   for empty  print("should not print\n");
   print("done\n");
}
