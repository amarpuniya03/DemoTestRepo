/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-06-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-27-2025   Amar Puniya   Initial Version
**/
trigger OpportunityLineItemTrigger on OpportunityLineItem (before insert, after insert, before update, after update, before delete, after delete, after undelete) {
    if(Trigger.isBefore)    {
        if(Trigger.isInsert)    {
            OpportunityLineItemTriggerHandler.increment_Serial_Number_on_Opportunity_Line_Item(Trigger.new);
        }
        if(Trigger.isDelete)    {
            
        }
    }
    if(Trigger.isAfter) {
        if(Trigger.isInsert)    {
            OpportunityLineItemTriggerHandler.opportunity_Product_Name_to_Opportunity_Description(Trigger.newMap);
        }
        if(Trigger.isDelete)    {
            OpportunityLineItemTriggerHandler.opportunity_Line_Item_Serial_Number_Sequence_After_Deletion(Trigger.oldMap);
        }
    }
}