**What data does a single life event need to carry?**
1- type of log which will decide which description to write (strategy pattern)
2- duration of task


**You want to print an event AND write it to a file at the same time, without putting both in the same class.** How do you structure that?
create multiple independent “outputs” that all implement the same interface

**What is the one thing every output must have in common** so the router can call them all without knowing which specific output it is talking to?
outputs' should implement IObserver interface while the task manager should implemet ISubject (observer pattern)


**If adding a new output requires opening and editing the router — which SOLID principle breaks, and how does the architecture diagram above prevent that?**
open/closed principal

