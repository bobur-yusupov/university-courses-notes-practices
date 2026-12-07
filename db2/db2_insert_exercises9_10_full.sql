SET DEFINE OFF
SET SQLBLANKLINES ON
-- Practices 9 and 10 only; preserves existing computer exercise rows.

INSERT INTO S (field1, field2) VALUES (
q'~Practice 9 | Exercise 17.1.1
Suppose that the consistency constraint on the database is 0 <= A <= B. 
Tell whether each of the following transactions preserves consistency.
a) A := A+B; B := A+B; A:=A-8
b) B := A+B; A := A+B; B:=B+10
c) A := B+1; B := A+2; A:=A+1~',
q'~a) doesn't preserve: at the end of transaction from A -> A+B-8, from B -> A+2B
b) doesn't preserve: A -> 2A+B, B -> A+B+10
c) preserves: A -> B+2, B -> B+3~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 9 | Exercise 17.1.2
For each of the transactions of Exercise 17.1.1, add the
read- and write-actions to the computation and show the effect of the steps on
main memory and disk. Assume that initially A = 5 and B = 10.
Transactions:
a) A := A+B; B := A+B; A:=A-8
b) B := A+B; A := A+B; B:=B+10
c) A := B+1; B := A+2; A:=A+1~',
q'~t   s   M-A   M-B   D-A   D-B
-----------------------------------------------
 1. READ(A,t)     5        5           5     10
 2. READ(B,s)     5   10   5     10    5     10
 3. t:=t+s       15   10   5     10    5     10
 4. WRITE(A,t)   15   10  15     10    5     10
 5. s:=t+s       15   25  15     10    5     10
 6. WRITE(B,s)   15   25  15     25    5     10
 7. t:=t-8        7   25  15     25    5     10  
 8. WRITE(A,t)    7   25   7     25    5     10 
 9. OUTPUT(A)     7   25   7     25    7     10
10. OUTPUT(B)     7   25   7     25    7     25
[Source provides only the worked solution for part a.]~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 9 | Exercise 17.2.1
Show the UNDO-LOG records for each of the transactions (call each T) 
of Exercise 17.1.1, assuming that initially A = 5 and B = 10.
Transactions:
a) A := A+B; B := A+B; A:=A-8
b) B := A+B; A := A+B; B:=B+10
c) A := B+1; B := A+2; A:=A+1~',
q'~Log records for a): <START, T>, <T,A,5>, <T,B,10>, <T,A,15>, <T,COMMIT>
[Source provides only the worked solution for part a.]~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 9 | Exercise 17.2.4
The following is a sequence of UNDO-LOG records written by transactions T, U and V: 
<start, T>
<T, A, 10> 
<start U> 
<U, B, 20> 
<T, C, 30> 
<U, D, 40>
<T, A, 11>
<U, B, 21>  
<commit, U>
<start, V>
<T, E, 50> 
<V, F, 15> 
<commit, T>
<abort, V>
Describe the action of the recovery manager, including changes to both disk and the log,
if there is a crash and the last log record to appear on disk is:
a) <start, U>
b) <commit, U>
c) <T, E, 50>
d) <commit, T>
e) <abort, V>~',
q'~a) <start, U>   -> WRITE(A,10), OUTPUT(A), <ABORT,T>, <ABORT,U>, FLUSH LOG
b) <commit, U>  -> WRITE(A,11), OUTPUT(A), WRITE(C,30), OUTPUT(C), WRITE(A,10) OUTPUT(A), <ABORT,T>, FLUSH LOG
c) <T, E, 50>   -> WRITE(E,50), OUTPUT(E), WRITE(A,11), OUTPUT(A), WRITE(C,30), OUTPUT(C), 
                   WRITE(A,10) OUTPUT(A), <ABORT,T>, <ABORT,V>, FLUSH LOG
d) <commit, T>  -> WRITE(F,15), OUTPUT(F), <ABORT,V>, FLUSH LOG
e) <abort, V>   -> Do nothing

Recovery steps:
For incomplete transactions (no COMMIT, no ABORT) write back the old values in reverse order + <T, ABORT> + FLUSH LOG~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 9 | Exercise 17.3.1
Show the REDO-LOG records for each of the transactions (call each T) 
of Exercise 17.1.1, assuming that initially A = 5 and B = 10.
Transactions:
a) A := A+B; B := A+B; A:=A-8
b) B := A+B; A := A+B; B:=B+10
c) A := B+1; B := A+2; A:=A+1~',
q'~-> Log records for a): <START, T>, <T,A,15>, <T,B,25>, <T,A,7>, <T,COMMIT>, <T,END>
[Source provides only the worked solution for part a.]~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 9 | Exercise 17.3.3
Repeat Exercise 17.2.4 for REDO logging.
<start, T>
<T, A, 10> 
<start, U> 
<U, B, 20> 
<T, C, 30> 
<U, D, 40>
<T, A, 11>
<U, B, 21>  
<commit, U>
<T, E, 50> 
<commit, T>
<end, U>
<end, T>
Describe the action of the recovery manager, including changes to both disk and the log,
if there is a crash and the last log record to appear on disk is:
a) <start, U>
b) <commit, U>
c) <T, E, 50>
d) <commit, T>
e) <end, U>~',
q'~a) <start, U>   -> Do nothing
b) <commit, U>  -> WRITE(B,20), OUTPUT(B), WRITE(D,40) OUTPUT(D), WRITE(B,21) OUTPUT(B), <END,U>, FLUSH LOG
c) <T, E, 50>   -> same as in b)
d) <commit, T>  -> WRITE(A,10), OUTPUT(A), WRITE(B,20), OUTPUT(B), WRITE(C,30) OUTPUT(C), WRITE(D,40) OUTPUT(D), 
                   WRITE(A,11), OUTPUT(A), WRITE(B,21) OUTPUT(B), WRITE(E,50), OUTPUT(E), 
                   <END,U>, <END,T>, FLUSH LOG
e) <end, U>     -> WRITE(A,10), OUTPUT(A), WRITE(C,30) OUTPUT(C), WRITE(A,11), OUTPUT(A), 
                   WRITE(E,50), OUTPUT(E), <END,T>, FLUSH LOG

Recovery steps:
For completed transactions (with COMMIT, no END) write the new values in forward order + <T, END> + FLUSH LOG~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 9 | Exercise 17.4.1
Show the UNDO/REDO-LOG records for each of the transactions (call each T) 
of Exercise 17.1.1, assuming that initially A = 5 and B = 10.
Transactions:
a) A := A+B; B := A+B; A:=A-8
b) B := A+B; A := A+B; B:=B+10
c) A := B+1; B := A+2; A:=A+1~',
q'~-> Log records for a): <START, T>, <T,A,5,15>, <T,B,10,25>, <T,A,15,7>, <T,COMMIT>, <T,END>
[Source provides only the worked solution for part a.]~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 9 | Exercise 17.4.3
The following is a sequence of undo/redo-log records written by two transactions T and U: 
<START, T>
<T, A, 10, 11>
<START, U>
<U, B, 20, 21 >
<T, C, 30, 31> 
<U, D, 40, 41> 
<C0MMIT, U>
<T, E, 50, 51>
<C0MMIT, T>
<END U>
<END T>
Describe the action of the recovery manager, including changes to both disk and the log, 
if there is a crash and the last log record to appear on disk is:
a) <START, U>
b) <C0MMIT, U>
c) <T, E, 50, 51>
d) <C0MMIT, T>
e) <END, U>~',
q'~a) <START, U>       -> undo recovery steps for T and U
b) <C0MMIT, U>      -> undo recovery steps for T and redo recovery steps for U
c) <T, E, 50, 51>   -> undo recovery steps for T and redo recovery steps for U
d) <C0MMIT, T>      -> redo recovery steps for T and U
e) <END, U>         -> redo recovery steps for T

Recovery steps:
For incomplete transactions (no COMMIT, no ABORT) -> undo recovery + <ABORT, T> + FLUSH LOG
For committed transactions  (with COMMIT, no END) -> redo recovery + <END, T> + FLUSH LOG~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 10 | Exercise 1
We have the following 3 transactions. Give the possible values of data element X after
the execution of the transactions, if the schedule is serial and the initial value of X = 100.
T1: READ(X,t); t:=t+100; WRITE(X,t);
T2: READ(X,t); t:=t*2; WRITE(X,t);
T3: READ(X,t); t:=t+10; WRITE(X,t);~',
q'~T1,T2,T3 -> X = 410, T1,T3,T2 -> X = 420
T2,T1,T3 -> X = 310, T2,T3,T1 -> X = 310
T3,T1,T2 -> X = 420, T3,T2,T1 -> X = 320~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 10 | Exercise 18.1.2
If two transactions consist of 4 and 6 actions, respectively,
how many interleavings of these transactions are there?~',
q'~-> 10!/(6!*4!)~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 10 | Exercise 18.2.3
Suppose the transactions of Exercise 18.2.2 are changed to be:
T1: r1(A); w1(A); r1(B); w1(B);
T2: r2(A); w2(A); r2(B); w2(B);
That is, the transactions retain their semantics from Exercise 18.2.1, but T2 has been changed 
so A is processed before B. 
Give:
a) The number of conflict-serializable schedules.~',
q'~-> The number of schedules that are conflict-equvivalent to (T1,T2):  4!/(2!*2!) = 6
because we can swap elements only in the underlined part of the schedule
r1(A); w1(A); r1(B); w1(B);r2(A); w2(A); r2(B); w2(B);
              --------------------------

The number of schedules that are conflict-equvivalent to (T2,T1):  4!/(2!*2!) = 6,
because the cases are symmetric.

-> So, the number of conflict-serializable schedules is 6 + 6 = 12.~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 10 | Exercise 18.2.4
For each of the following schedules:
a) R1(A); R2(A); R3(B); W1(A); R2(C); R2(B); W2(B); W1(C);
b) R1(A); R2(A); W1(B); W2(B); R1(B); R2(B); W2(C); W1(D);
c) R1(A); R2(A); R1(B); R2(B); R3(A); R4(B); W1(A); W2(C);

Answer the following questions:
- What is the precedence graph for the schedule?
- Is the schedule conflict-serializable? If so, what are all the conflict-equivalent
  serial schedules?~',
q'~a) T1,T2,T3 transactions, so the nodes will be denoted by 1,2,3.
   Edges: 2->1, 3->2. Conflict-serializable. Conflict-equivalent serial schedules: T3,T2,T1
b) T1,T2 transactions, nodes: 1,2
   Edges: 1->2, 2->1. Not conflict-serializable (cycle in the graph).
c) T1,T2,T3,T4 transactions, nodes: 1,2,3,4.
   Edges: 2->1, 3->1. Conflict-serializable. 
   Conflict-equivalent serial schedules: 2,3,1 (and 4 can be anywhere) + 3,2,1 (and 4 can be anywhere), so 4+4 serial schedules~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 10 | Exercise 18.3.2
Here are the transactions of Exercise 18.3.1, with all unlocks moved to the end so 
they are two-phase-locked.
T1: l1(A); R1(A); W1(A); l1(B); R1(B); W1(B); u1(A); u1(B);
T2: l2(B); R2(B); W2(B); l2(A); R2(A); W2(A); u2(B); u2(A);
How many legal schedules of all the read and write actions of these transactions are there?~',
q'~-> Only 2, the 2 serial schedules: T1,T2 and T2,T1
   See Ex. 18.2.2, the transactions are the same as there. We saw that there were only 2 
   conflict-serializable schedules: T1,T2 and T2,T1.
   If we could find another legal schedule, it would be conflict-serializable. (legal, consistent, 2PL)~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 10 | Exercise 3
Give for the following schedules:
- Are they legal?
- Which transactions are consistent/two-phase-locked
a) l1(A); W1(A); l1(B); u1(A); l2(A); W2(A); u2(A); R1(B); l2(C); W2(C); u2(C); u1(B)
b) l1(A); W1(A); u1(A); l2(A); W2(A); l1(B); u2(A); R1(B); l2(C); W2(C); u2(C); u1(B)
c) l1(A); W1(A); l2(A); W2(A); l1(B); u1(a); u2(A); R1(B); l2(C); W2(C); u2(C); u1(B)~',
q'~--> see the definition of legal, consistent, two-phase-locked~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 10 | Exercise 4
Insert lock (l) and unlock (u) actions into the following sequence, if possible, in such a way
that the transactions be consistent, two-phase locked and the schedule be legal.
If it is not possible, explain why.
a) R2(A), W3(B), W1(A), W2(B), W1(C), R3(C)
b) R2(A), W3(B), W1(A), W2(B), R3(C), W1(C)~',
q'~-> if there exists a cycle in the precedence graph, then it is impossible (legal schedule of consistent 2PL transactions => conf. ser.), 
   otherwise you can probably find (not always)
a) cycle
b) precedence graph: 3->2, 2->1, 3->1
Legal schedule with locks and unlocks: 
l2(A), R2(A), l3(B), W3(B), l3(C), u3(B), l2(B), u2(A), l1(A), W1(A), W2(B), u2(B), R3(C), u3(C), l1(C), W1(C), u1(C), u1(A)
Transactions:
T1: l1(A), W1(A), l1(C), W1(C), u1(C), u1(A)   --> Consistent, 2PL
T2: l2(a), R2(A), l2(B), u2(A), W2(B), u2(B)   --> Consistent, 2PL
T3: l3(B), W3(B), l3(C), u3(B), R3(C), u3(C)   --> Consistent, 2PL~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 10 | Exercise 5
Draw the wait-for graph of the following schedule (only locks and unlocks are listed)
after step 7 and after step 9. We can assume that locks are granted to waiting transactions
on a first-come first-served basis. 
(After an unlock by a transaction, the transaction that waits for the longest will get the lock.) 
l1(A); l2(B); l3(C); l1(D); l2(A); l3(D); l4(B); u1(A); l2(C); ...~',
q'~-> We continuously modify the graph; when a transaction has to wait, we draw an arc from the waiting 
node to the blocking one; when a lock is released, we delete the corresponding arc(s), and possibly 
draw new ones according to the new locks granted.~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 10 | Exercise 6
Draw the wait-for graph of the following schedule (only locks and unlocks are listed)
after step 8, step 10 and step 12. We can assume that locks are granted to waiting transactions
on a first-come first-served basis. 
(After an unlock by a transaction, the transaction that waits for the longest will get the lock.) 
sl1(A); xl2(B); sl3(C); sl3(D); sl1(B); xl4(C); sl2(D); xl3(A); u2(B); sl2(C); u1(A); u3(C) ...~',
q'~--> Similar to the previous exercise, but shared locks never wait for each other.~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 10 | Exercise 18.2.1
Below are two transactions, described in terms of their effect on two database elements A and B, 
which we may assume are integers.
T1: READ(A,t); t:= t+2; WRITE(A,t); READ(B,t); t:= t*3; WRITE(B,t);
T2: READ(B,s); s:= s*2; WRITE(B,s); READ(A,s); s:= s+3; WRITE(A.s);

We assume that, whatever consistency constraints there are on the database,
these transactions preserve them in isolation. Note that A = B is not the
consistency constraint.

a) It turns out that both serial orders have the same effect on the database;
   that is, (T1 ,T2) and (T2,T1) are equivalent. Demonstrate this fact by showing the effect 
   of the two transactions on an arbitrary initial database state.
b) Give examples of a serializable schedule and a nonserializable schedule of
   the 12 actions above.
c) How many serial schedules of the 12 actions are there?~',
q'~a) -> From any initial value for A the final result will be -> A+5, from B -> 6*B in both cases.
b) -> see db2_exercise10_help.pdf
c) -> There are only 2. (T1,T2) serial schedule and (T2,T1) serial schedule~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 10 | Exercise 18.2.2
The two transactions of Exercise 18.2.1 can be written in our notation that shows 
read- and write-actions only, as:
T1: R1(A); W1(A); R1(B); W1(B);
T2: R2(B); W2(B); R2(A); W2(A);

a) Among the possible schedules of the eight actions above, how many are
   conflict-equivalent to the serial order (T1,T2)?
b) How many schedules of the eight actions are conflict-equivalent to the serial order (T2,T1)?~',
q'~a) -> Only 1, the serial schedule itself.
   No other conflict-equivalent schedule, because we cannot swap adjacent elements without conflict.
(T1,T2):  R1(A); W1(A); R1(B); W1(B); R2(B); W2(B); R2(A); W2(A);
                               ------------ conflict
b) -> Only 1. No other, because the cases are symmetric.~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 10 | Exercise 2
Give the number of conflict-serializable schedules for the following pairs of transactions:
(Give some justification in several words too.)
a) T1: R1(A); W1(A); R1(B); W1(B);      T2: R2(C); W2(C); W2(D);
b) T1: W1(A); R1(B); W1(B);             T2: R2(B); W2(B); R2(A);
c) T1: R1(A); W1(A); R1(B);             T2: R2(B); W2(B); W2(A);~',
q'~a) T1: R1(A); W1(A); R1(B); W1(B);      T2: R2(C); W2(C); W2(D);  -> 7!/(4!*3!)
--> no conflicts, any schedule is conflict-serializable
b) T1: W1(A); R1(B); W1(B);             T2: R2(B); W2(B); R2(A);  -> 1 + 1 
--> we cannot swap neither in case (T1,T2), nor in (T2,T1)
c) T1: R1(A); W1(A); R1(B);             T2: R2(B); W2(B); W2(A);  -> 1 + 4
--> in case (T1,T2) we can put R2(B) into 4 places, in case (T2,T1) we cannot swap

(T1,T2):
R1(A); W1(A); R1(B); R2(B); W2(B); W2(A);
-------------------------- we can swap here
(T2,T1):
R2(B); W2(B); W2(A); R1(A); W1(A); R1(B);
              ------------conflict~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 10 | Exercise 18.3.4
For the transaction described below, suppose that we insert one lock and one unlock 
action for each database element that is accessed.
r1(A); w1(B); 
Tell how many orders of the lock, unlock, read, and write actions give a transaction with the following property:
a) Consistent
b) Consistent, but not two-phase locked
c) Consistent and two-phase locked.
d) Two-phase locked.
e) Neither consistent nor two-phase locked.~',
q'~a) Consistent  -> 6!/(3!*3!)=20  (l,r,u), (l,w,u) in any interleavings
b) Consistent, but not two-phase locked -> 2  only l,r,u,l,w,u and l,w,u,l,r,u  
c) Consistent and two-phase locked. -> a) - b) that is 20-2=18
d) Two-phase locked. --> 2*2*5*6.  l,l then u,u (2*2), put r (into 5 places), put w (into 6 places)
e) Neither consistent nor two-phase locked. -> 6! - d) - b)~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 10 | Exercise 18.4.7
Here is a schedule with one action missing:
R1(A); R2(B); ???; W1(C); W2(A);
Figure out what actions of certain types could replace the ??? and make the schedule not conflict-serializable. 
Tell all possible non conflict-serializable replacements for each of the following types of action:
(a) Read
(b) Write~',
q'~(a) Read   -> find read actions in such a way that the precedence graph contains a cycle
(b) Write  -> find write actions in such a way that the precedence graph contains a cycle~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 9 | Theory: Basic operations~',
q'~Basic operations:
Input (x):   DBMS reads block containing x into memory
Output (x):  DBMS writes block containing x to disk
Read (x,t):  read x into transaction's local variable t (input(x) if necessary)
Write (x,t): write value of t into x in memory (input(x) if necessary)
t:= ...      give new value to local variable t

+ operation on logs:
FLUSH LOG: DBMS writes all log entries to disk~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 9 | Theory: Rules of UNDO log~',
q'~Rules of UNDO log:
1. write log entries to disk (Write Ahead Log) [<T, ...> ... + FLUSH LOG]
2. write modified data elements to disk [output(X)] (-> problem: too frequent output)
3. write COMMIT log entry to log file on disk [<T, commit> + FLUSH LOG]~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 9 | Theory: UNDO checkpoints and recovery~',
q'~Checkpoint in UNDO LOG (simple) 
  Decide the Checkpoint
  Wait till all active transaction finish (no new transactions)
  <CKPT> + FLUSH LOG

Checkpoint in UNDO LOG (non-quiescent) 
  <START CKPT(T1, T2, ... Tk)> + FLUSH LOG
  Wait till all active transaction finish (new transactions can work)
  <END CKPT> + FLUSH LOG

For Recovery:
Last <END CKPT> - <START CKPT> pair (-> we don't need the log before <START CKPT>)
If we find <START CKPT(Ti)> -> first <START, Ti>~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 9 | Theory: Rules of REDO log~',
q'~Rules of REDO log:
1. write log entries to disk (Write Ahead Log) [<T, ...> ... + FLUSH LOG]
2. write COMMIT log entry to log file on disk [<T, commit> + FLUSH LOG]
3. write modified data elements to disk [output(X)] (-> problem: too late output)
4. write END log entry to log file on disk [<T, end> + FLUSH LOG]~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 9 | Theory: REDO checkpoints and recovery~',
q'~Checkpoint (in REDO LOG)
  <START CKPT(T1, T2, ... Tk)> + FLUSH LOG
  Write dirty buffers of transactions committed before START CKPT to disk
  <END CKPT> + FLUSH LOG

For Recovery enough: last <END CKPT> - <START CKPT(Ti)> pair --> earliest <START Ti>~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 9 | Theory: Rules of UNDO/REDO log~',
q'~Rules of UNDO/REDO log:
1. write log entries of X to disk before writing modified value of X to disk (Write Ahead Log)
   <T, COMMIT> can be written before OUTPUT or after OUTPUT
2. A <C0MMIT T> record must be flushed to disk as soon as it appears in the log.~'
);

INSERT INTO S (field1, field2) VALUES (
q'~Practice 9 | Theory: UNDO/REDO checkpoints and recovery~',
q'~Checkpoint (in UNDO/REDO LOG)
  <START CKPT(T1, T2, ... Tk)> + FLUSH LOG
  Write all dirty buffers to disk
  <END CKPT> + FLUSH LOG

For Redo recovery enough: last <END CKPT> - <START CKPT(Ti)> pair
For Undo recovery enough: last <END CKPT> - <START CKPT(Ti)> pair --> earliest <START Ti>~'
);

COMMIT;
