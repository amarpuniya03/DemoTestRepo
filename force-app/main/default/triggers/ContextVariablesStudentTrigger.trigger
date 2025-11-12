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
trigger ContextVariablesStudentTrigger on Student__c(before insert, before update, before delete, after insert, after update, after delete, after undelete) {

    System.debug('-------     Context Variables    ------');

    //isExecuting
    System.debug('isExecuting : '+Trigger.isExecuting);

    //DML Operation Checks
    System.debug('isInsert :'+Trigger.isInsert);
    System.debug('isUpdate :'+Trigger.isUpdate);
    System.debug('isDelete :'+Trigger.isDelete);
    System.debug('isUndelete :'+Trigger.isUndelete);

    //Before / After context
    System.debug('isBefore : '+Trigger.isBefore);
    System.debug('isAfter :'+Trigger.isAfter);

    //New / old
    System.debug('Trigger.new :'+Trigger.new);
    System.debug('Trigger.newMap : '+Trigger.newMap);
    System.debug('Trigger.old :'+Trigger.old);
    System.debug('Trigger.oldMap : '+Trigger.oldMap);

    //Operation Type
    System.debug('operationType : '+Trigger.operationType);

    //size
    System.debug('size : '+Trigger.size);

}