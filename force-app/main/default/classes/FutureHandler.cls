/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-11-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   11-10-2025   Amar Puniya   Initial Version
**/
public with sharing class FutureHandler {

    @future
    public static void myFutureDemo()   {
        System.debug('Hi I am a future method of future handler class');
    }

    @future
    public static void myFutureDemo1(String name)    {
        System.debug('My future method with param : '+name);
    }

    @future
    public static void updateAccount(Id accId){
        Account acc = [SELECT Id, Description FROM Account WHERE Id = :accId];
        acc.Description = 'Updated by Future method';
        update acc;
    }

    /*@future
    public static void invalidFutureMethod(Account acc) { // ❌ SObject parameter not allowed
        System.debug(acc.Name);
    }*/

    @future
    public static void updateContactCount(List<Id> accountIds) {
        Map<Id, Integer> contactCountMap = new Map<Id, Integer>();

        for(AggregateResult ar : [SELECT AccountId, COUNT(Id) countContacts FROM Contact WHERE AccountId IN :accountIds GROUP BY AccountId]) {
            contactCountMap.put((Id)ar.get('AccountId'), (Integer)ar.get('countContacts'));
        }

        List<Account> accToUpdate = new List<Account>();
        for(Id accId : accountIds){
            accToUpdate.add(new Account(Id = accId, Number_of_Contacts__c = contactCountMap.containsKey(accId) ? contactCountMap.get(accId) : 0));
        }
        update accToUpdate;
    }

    @future
    public static void sendWelcomeEmail(List<Id> accountIds)    {
        List<Messaging.SingleEmailMessage> emails = new List<Messaging.SingleEmailMessage>();

        for(Account acc : [SELECT Id, Name, Owner.Email FROM Account WHERE Id IN : accountIds]) {
            Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
            email.setToAddresses(new String[]{acc.Owner.Email});
            email.setSubject('Welcome: '+acc.Name);
            email.setPlainTextBody('Account '+acc.Name+' has created.');
            emails.add(email);
        }
        if(!emails.isEmpty())   {
            Messaging.sendEmail(emails);
            System.debug('Future send sendWelcomeEmail for Accounts : '+accountIds);
        }
    }

    @future
    public static void sendTemplateEmailByUsingId(List<Id> accountIds) {
        System.debug('Method started');
        List<Messaging.SingleEmailMessage> emails = new List<Messaging.SingleEmailMessage>();

        Id templateId = '00lgL0000052qyv';
        System.debug('TempleteId : '+templateId);

        for(Account acc : [SELECT Id, Name, OwnerId FROM Account WHERE Id IN :accountIds]){
            Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
            mail.setTemplateId(templateId);        
            mail.setTargetObjectId(acc.OwnerId);   
            mail.setWhatId(acc.Id);                
            mail.setSaveAsActivity(true);          
            emails.add(mail);
            System.debug('Email added Succes fully');
        }

        if(!emails.isEmpty()) {
            System.debug('Emails not empty');
            Messaging.sendEmail(emails);
        System.debug('### Emails sent using template for Accounts: ' + accountIds);
        }
    }
}