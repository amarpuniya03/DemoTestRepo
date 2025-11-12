/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-10-2025
 * @last modified by  : Amar Puniya 
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   11-10-2025   Amar Puniya   Initial Version
**/
public with sharing class AnotherFutureHandler {
    @future
    public static void callFutureAgain(Id accId){
        FutureHandler.updateAccount(accId); // ❌ Error
    }
}