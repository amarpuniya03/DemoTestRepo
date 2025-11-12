/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-11-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   11-11-2025   Amar Puniya   Initial Version
**/
/* To test below claas run on Anonymous Window this code
List<String> emails = new List<String>{'test@gmail.com', 'demo@gmail.com'};
String subject = 'Welcome!';
String body = 'Thank you for joining!';

// Create and enqueue the first Queueable job
EmailQueueable emailJob = new EmailQueueable(emails, subject, body);
Id jobId = System.enqueueJob(emailJob);

System.debug('Email Queueable Job Id: ' + jobId);

*/
public with sharing class EmailQueueable implements System.Queueable, Database.AllowsCallouts{
    
    final Integer DELAY_IN_MINUTES = 1;
    List<String> emails;
    String emailSubject;
    String emailBody;
    
    public EmailQueueable() {}

    public EmailQueueable(List<String> emails, String emailSubject, String emailBody)    {
        this.emails = emails;
        this.emailSubject = emailSubject;
        this.emailBody = emailBody;
    }

    public void addParams(List<String> emails, String emailSubject, String emailBody)   {
        this.emails = emails;
        this.emailSubject = emailSubject;
        this.emailBody = emailBody;
    }

    /*
        //Method 1 - Not recommended
        EmailQueueable queueable = new EmailQueueable();
        queueable.execute(null);

        //Method 2 - Recommended
        EmailQueueable queueble = new EmailQueueable();
        Id jobId = System.enqueueJob(queuable);
        //jobId - to track
    */

    public void execute(QueueableContext context) {
        //Business Logic
        System.debug('Queueable Apex ');
        System.debug('emails '+emails);
        System.debug('emailSubject '+emailSubject);
        System.debug('emailBody '+emailBody);

        Id jobId = context.getJobId();
        AsyncApexJob jobInfo = [SELECT Id, ApexClass.Name, CompletedDate, CreatedDate, Status, JobItemsProcessed, JobType FROM AsyncApexJob WHERE Id =: jobId];

        System.debug('jobInfo '+jobInfo);

        FutureHandler.myFutureDemo();
        Id childJobId = System.enqueueJob(new SMSQueueable());
        //FutureHandler.myFutureDemo1('Chaudhary Veer Puniya');
        //Id loggerJobID = System.enqueueJob(new LoggerQueueable());
    }
}