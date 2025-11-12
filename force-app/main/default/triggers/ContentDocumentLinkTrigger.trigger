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
trigger ContentDocumentLinkTrigger on ContentDocumentLink (before insert, after insert, before update, after update, before delete, after delete, after undelete) {
    System.debug('Trigger executed ContentDocumentLink');
    if(Trigger.isAfter) {
        if(Trigger.isInsert)    {
            //ContentDocumentLinkTriggerHandler.upload_Files_on_Contact_Reflected_on_Account(Trigger.new);
        }
        if(Trigger.isDelete)    {
            //ContentDocumentLinkTriggerHandler.file_Deletion_Updates_Checkbox(Trigger.old);
        }
    }
    if(Trigger.isBefore)    {
        if(Trigger.isInsert)    {
            //ContentDocumentLinkTriggerHandler.trigger_for_Specific_PDF_Upload_on_Account(Trigger.new);
        }
    }
}