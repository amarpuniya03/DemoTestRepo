/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-11-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-23-2025   Amar Puniya   Initial Version
**/
trigger ContactTrigger on Contact (before insert, after insert , after delete, after update, after undelete, before delete, before update) {
    // if(!TriggerHelper.hasRun)   {
    //           TriggerHelper.hasRun = true;
    if(Trigger.isAfter) {
        if(Trigger.isInsert || Trigger.isUpdate || Trigger.isDelete || Trigger.isUndelete)    {
            //ContactTriggerHandler.count_Contacts_on_Account(Trigger.oldMap, Trigger.new);
            
        }
        if(Trigger.isUpdate)    {
            //ContactTriggerHandler.parent_Description_Update_from_Contact(Trigger.oldMap, Trigger.newMap);
            //ContactTriggerHandler.primary_Contact_Assignment(Trigger.new);
            //ContactTriggerHandler.delete_Contact_if_Inactive(Trigger.new, Trigger.old);
        }
        if(Trigger.isUpdate || Trigger.isInsert)    {
            ContactTriggerHandler.active_CheckBox_Dependency_Between_Parent_and_Child(Trigger.oldMap, Trigger.newMap);
        }
        if(Trigger.isInsert)    {
            for(Contact con : Trigger.new){
                FutureHandler.updateAccount(con.AccountId);
            }

            List<Id> contactIds = new List<Id>();
            for(Contact con : Trigger.New){
                contactIds.add(con.Id);
            }
            System.enqueueJob(new SendWelcomeEmailQueueable(contactIds));
        }
    }
    if(Trigger.isBefore)    {
        if(Trigger.isUpdate)    {
            //ContactTriggerHandler.update_Contact_Salutation_Based_on_Gender(Trigger.oldMap, Trigger.newMap);
        }
        if(Trigger.isDelete)    {
        }
        if(Trigger.isInsert) {
            //ContactTriggerHandler.prevent_Contact_Without_Parent_Account(Trigger.new);
        }
    //}
}
}