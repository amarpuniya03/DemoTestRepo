/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-04-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-26-2025   Amar Puniya   Initial Version
**/
trigger LeadTrigger on Lead (before insert, before update) {
    
    if(Trigger.isBefore)    {
        if(Trigger.isUpdate)    {
            LeadTriggerHandler.restrict_Lead_Status_Update(Trigger.new, Trigger.oldMap);
        }
        if(Trigger.isUpdate || Trigger.isInsert)    {
            LeadTriggerHandler.prevent_Duplicate_Email_in_Leads(Trigger.new, Trigger.oldMap);
        }
    }
}