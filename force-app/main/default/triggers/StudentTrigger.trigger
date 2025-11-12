/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 10-27-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-23-2025   Amar Puniya   Initial Version
**/
trigger StudentTrigger on Student__c (before insert, before update) {
    
    if(Trigger.isBefore){
        if(Trigger.isInsert){
            //StudentTriggerHandler.validateAge(Trigger.new);
        }
        if(Trigger.isUpdate){
            //StudentTriggerHandler.formatName(Trigger.new, Trigger.oldMap);
        }
    }
}