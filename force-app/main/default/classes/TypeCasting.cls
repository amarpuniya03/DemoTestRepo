/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 10-13-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-13-2025   Amar Puniya   Initial Version
**/
public with sharing class TypeCasting {
    public void strtoint()  {
        String age = '12';
        Integer ageInt = Integer.valueOf(age);
        System.debug('Age is: ' + ageInt);
    }

    public void inttostr()  {
        Integer age = 12;
        String ageStr = String.valueOf(age);
        System.debug('Age is: ' + ageStr+1);
    }

    public void decitoint()  {
        Decimal price = 12.5;
        Integer priceInt = Integer.valueOf(price);
        System.debug
        ('Price is: ' + priceInt);
    }  

    public void sobjecttoAccount()  {
        sObject obj = [SELECT Id, Name FROM Account LIMIT 2];
        Account acc = (Account)obj; // Type casting sObject → Account
        System.debug(acc.Name);
    }

}