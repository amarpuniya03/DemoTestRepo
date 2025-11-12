/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-05-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-23-2025   Amar Puniya   Initial Version
**/
trigger OpportunityTrigger on Opportunity(before insert, after insert, after update, before update, before delete, after delete, after undelete ) {
    if(Trigger.isBefore)    {
        if(Trigger.isInsert)    {
            OpportunityTriggerHandler.opportunity_Description_Update_on_Amount(Trigger.new);
            OpportunityTriggerHandler.update_Opportunity_Description_by_Stage(Trigger.new);
            OpportunityTriggerHandler.close_Opportunities_Automatically(Trigger.new);
            OpportunityTriggerHandler.allow_Only_One_Opportunity_per_Account_per_Day(Trigger.new);
        }
        if(Trigger.isUpdate)    {
            OpportunityTriggerHandler.update_Opportunity_Description_by_Stage(Trigger.new);
            OpportunityTriggerHandler.close_Opportunities_Automatically(Trigger.new);
        }
    }
    if(Trigger.isAfter) {
        if(Trigger.isInsert)    {
            OpportunityTriggerHandler.recent_Opportunity_Amount_on_Account(Trigger.newMap);
        }
        if(Trigger.isUpdate)    {
            OpportunityTriggerHandler.recent_Opportunity_Amount_on_Account(Trigger.newMap);

        }
        if(Trigger.isInsert || Trigger.isUpdate || Trigger.isDelete || Trigger.isUndelete)    {
            OpportunityTriggerHandler.total_Opportunities_Sum(Trigger.new, Trigger.oldMap);
        }
    }
}