/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-06-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   11-01-2025   Amar Puniya   Initial Version
**/
trigger AccountContactTrigger on AccountContact__c (before insert, before delete, after insert, before update, after update, after delete, after undelete) {
    if(Trigger.isBefore)    {
        if(Trigger.isDelete)    {
            AccountContactsTriggerHandler.prevent_Deletion_On_Junction_Object(Trigger.oldMap);
        }
    }
    if(Trigger.isAfter) {
        if(Trigger.isInsert)    {
        AccountContactsTriggerHandler.populate_Contact_On_Parent_Account(Trigger.new);
        }
        
        if(Trigger.isInsert || Trigger.isUpdate || Trigger.isDelete || Trigger.isUndelete)  {
            AccountContactsTriggerHandler.count_Number_of_Accounts_To_Contact(Trigger.new, Trigger.old);
        }
    }
}