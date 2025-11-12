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
public with sharing class MyQueueableJob implements System.Queueable {
    public void execute(QueueableContext context) {
        System.debug('My Queueble is executed');
    }
}