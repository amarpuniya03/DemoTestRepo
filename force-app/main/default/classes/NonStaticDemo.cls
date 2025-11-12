/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-06-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-30-2025   Amar Puniya   Initial Version
**/
public class NonStaticDemo {
    /*public Integer counter = 0;

    public void increaseCounter() {
        counter++;
        System.debug('Counter value: ' + counter);
    }*/
}

/* To test On Enonymous Window
Test in Same Transaction

Run this in Anonymous Window 👇

NonStaticDemo obj1 = new NonStaticDemo();
obj1.increaseCounter();   // 1
obj1.increaseCounter();   // 2
obj1.increaseCounter();   // 3

Multiple Objects in Same Transaction
NonStaticDemo obj1 = new NonStaticDemo();
NonStaticDemo obj2 = new NonStaticDemo();

obj1.increaseCounter();  // 1 (obj1)
obj2.increaseCounter();  // 1 (obj2)
obj1.increaseCounter();  // 2 (obj1)

On Different Transaction
First Execution
NonStaticDemo obj1 = new NonStaticDemo();
obj1.increaseCounter();   // 1

Second Execution
NonStaticDemo obj1 = new NonStaticDemo();
obj1.increaseCounter();   // 1 again!taticDemo.increaseCounter();  // 1 again!

Explanation:

Each anonymous execution is a new transaction.

Every time, a new instance is created.

Non-static variables never persist outside object or transaction
*/