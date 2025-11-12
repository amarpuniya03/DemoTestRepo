/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 10-28-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-28-2025   Amar Puniya   Initial Version
**/
trigger ContentDocumentTrigger on ContentDocument(before insert) {
    System.debug('Trigger execute Content Document');
}