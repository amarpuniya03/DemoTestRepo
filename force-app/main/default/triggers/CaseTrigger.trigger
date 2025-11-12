/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-06-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-24-2025   Amar Puniya   Initial Version
**/
trigger CaseTrigger on Case (before insert, after insert, before update, after update, before delete, after delete, after undelete ) {
    if(Trigger.isAfter) {
        if(Trigger.isInsert)    {
            CaseTriggerHandler.update_Latest_Case_Number_on_Account(Trigger.newMap);
        }
        if(Trigger.isInsert || Trigger.isUpdate || Trigger.isDelete)    {
            CaseTriggerHandler.update_Case_Counts_by_Status_on_Account(Trigger.new, Trigger.oldMap);
        }
    }
}