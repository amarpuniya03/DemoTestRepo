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
public with sharing class StaticDemo {
    /*public static Integer counter = 0;

    public static void increaseCounter() {
        counter++;
        System.debug('Counter value: ' + counter);
    }*/
}
/* To test On Enonymous Window
On Same transaction
StaticDemo.increaseCounter();  // 1
StaticDemo.increaseCounter();  // 2
StaticDemo.increaseCounter();  // 3


On Different Transaction
First Execution
StaticDemo.increaseCounter();  // 1 again!

Second Execution
StaticDemo.increaseCounter();  // 1 again!

Explanation:

Each run in Developer Console is a new transaction.

So static variables are reset automatically.

The counter starts from 0 again.

Static variables do not persist across transactions

*/