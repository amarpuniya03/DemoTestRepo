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
public with sharing class SMSQueueable implements System.Queueable{
    /*Email Queueable -->  SMS Queueable --> Logger Queueable --> ContactRollupQueueable*/
    public void execute(QueueableContext context) {
        Id jobId = context.getJobId();
        System.debug('SMS Queueable : '+jobId);

        AsyncApexJob jobInfo = [SELECT Id, ApexClass.Name, CompletedDate, CreatedDate, Status, JobItemsProcessed, JobType FROM AsyncApexJob WHERE Id =: jobId];

        Id loggerJobId = System.enqueueJob(new LoggerQueueable());
    }
}