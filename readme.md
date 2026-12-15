Original: https://github.com/dotnet/dotnet/blob/b0f34d51fccc69fd334253924abd8d6853fad7aa/src/runtime/src/libraries/System.Private.CoreLib/src/System/Collections/Generic/Queue.cs

## Example Program
```jai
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
```