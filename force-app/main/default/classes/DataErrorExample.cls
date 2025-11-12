/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 10-30-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-30-2025   Amar Puniya   Initial Version
**/
public class DataErrorExample {
    public static void dataErrorDemo() {
        Account acc; // null reference
        // ⚡ Runtime error: trying to access property of null
        System.debug('Account Name: ' + acc.Name);
    }
}
/*Line: 15, Column: 1
System.NullPointerException: Attempt to de-reference a null object
*/
