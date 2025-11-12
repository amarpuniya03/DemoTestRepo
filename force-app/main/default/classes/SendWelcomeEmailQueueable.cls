/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-12-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   11-11-2025   Amar Puniya   Initial Version
**/
public with sharing class SendWelcomeEmailQueueable implements Queueable{
    
    private List<Id> contactIds;

    public SendWelcomeEmailQueueable(List<Id> contactIds)   {
        this.contactIds = contactIds;
    }

    public void execute(QueueableContext context)   {
        List<Contact> contacts = [SELECT Id, FirstName, LastName, Email FROM Contact WHERE Id IN : contactIds];

        List<Messaging.SingleEmailMessage> emails = new List<Messaging.SingleEmailMessage>();

        for(Contact con : contacts) {
            if(String.isNotBlank(con.Email)){
                Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
                mail.setToAddresses(new String[] { con.Email });
                mail.setSubject('Welcome to Our Company!');
                mail.setPlainTextBody('Hi ' + con.FirstName + ',\n\nWelcome to our company!');
                emails.add(mail);
            }
            System.debug('My class is changed');
        }

        try {
            if(!emails.isEmpty()) {
                Messaging.sendEmail(emails);
                System.debug('Updated my class');
            }
        } catch (Exception ex) {
            System.debug('Email sending failed: ' + ex.getMessage());
            // optionally insert a custom Log__c record
        }
    }
}