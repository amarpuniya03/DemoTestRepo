/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 10-23-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-23-2025   Amar Puniya   Initial Version
**/
trigger TriggerContextVariablesDemo on Contact (before insert, before update, before delete, after insert, after update, after delete, after undelete) {

    if(Trigger.isBefore)    {
        if(Trigger.isInsert)    {
            System.debug('Before Insert : ');
            System.debug(Trigger.New);
            //System.debug(Trugger.old);
            System.debug(Trigger.NewMap);
            //System.debug(Trigger.oldMap);
        }
        if(Trigger.isUpdate)    {
            System.debug('Before Update : ');
            System.debug(Trigger.New);
            //System.debug(Trugger.old);
            System.debug(Trigger.NewMap);
            //System.debug(Trigger.oldMap);
        }
        if(Trigger.isDelete)    {
            System.debug('Before Delete : ');
            System.debug(Trigger.New);
            //System.debug(Trugger.old);
            System.debug(Trigger.NewMap);
            //System.debug(Trigger.oldMap);
        }       
    }
    if(Trigger.isAfter) {
        System.debug('After Insert');
        if(Trigger.isInsert)    {
            System.debug(Trigger.New);
            //System.debug(Trugger.old);
            System.debug(Trigger.NewMap);
            //System.debug(Trigger.oldMap);
        }
        if(Trigger.isUpdate)    {
            System.debug('After Update');
            System.debug(Trigger.New);
            //System.debug(Trugger.old);
            System.debug(Trigger.NewMap);
            //System.debug(Trigger.oldMap);
        }
        if(Trigger.isDelete)    {
            System.debug('After Delete');
            System.debug(Trigger.New);
            //System.debug(Trugger.old);
            System.debug(Trigger.NewMap);
            //System.debug(Trigger.oldMap);
        } 
        if(Trigger.isUnDelete)  {
            System.debug('After Undelete');
            System.debug(Trigger.New);
            //System.debug(Trugger.old);
            System.debug(Trigger.NewMap);
            //System.debug(Trigger.oldMap);
        } 
    }
   /* 
    System.debug(Trigger.Old);
    System.debug(Trigger.NewMap);
    System.debug(Trigger.oldMap);
    System.debug(Trigger.isBefore);
    System.debug(Trigger.isAfter);
    System.debug(Trigger.isDelete);
    System.debug(Trigger.isUnDelete);
    System.debug(Trigger.isUpdate);
    System.debug(Trigger.isInsert);
    System.debug(Trigger.isExecuting);
    System.debug(Trigger.operationType );   */
 }