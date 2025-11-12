/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-05-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-28-2025   Amar Puniya   Initial Version
**/
trigger ContentVersionTrigger on ContentVersion (before insert, after insert) {
   // System.debug('Trigger executed Content Version');
    if(Trigger.isAfter) {
        if(Trigger.isInsert)    {
           // ContentVersionTriggerHandler.upload_Files_on_Contact_Reflected_on_Account(Trigger.new);
        }
    }
}