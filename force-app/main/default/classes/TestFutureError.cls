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
public with sharing class TestFutureError {
    @future
    public static void parentFuture(Id accId){
        // ye async thread hai
        AnotherFutureHandler.callFutureAgain(accId); // ❌ yahan error aayega
    }
}