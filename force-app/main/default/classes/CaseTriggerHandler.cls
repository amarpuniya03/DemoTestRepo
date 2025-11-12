/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-05-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-24-2025   Amar Puniya   Initial Version
**/
public with sharing class CaseTriggerHandler {

    //When a Case is created, the trigger updates the Account field Latest_Case_Number__c with the latest Case Number.
    public static void update_Latest_Case_Number_on_Account(Map<Id, Case> newCaseMap) {
 
        Set<Id> accountIds = new Set<Id>();

        if(newCaseMap != null && !newCaseMap.isEmpty())   {
            for(Case cs : newCaseMap.values())  {
                if(cs.AccountId != null)    {
                    accountIds.add(cs.AccountId);
                }                
            }
        }

        List<Account> accToUpdate = [SELECT Id, Latest_Case_Number__c FROM Account WHERE Id IN : accountIds];

        Map<Id, Case> caseByAccountIdMap = new Map<Id, Case>();
        for (Case cs : newCaseMap.values()) {
            if (cs.AccountId != null) {
                caseByAccountIdMap.put(cs.AccountId, cs);
            }
        }
        for (Account acc : accToUpdate) {            
            acc.Latest_Case_Number__c = caseByAccountIdMap.get(acc.Id).CaseNumber;
            
        }

        if (!accToUpdate.isEmpty()) {
            update accToUpdate;
        }
    } 


    //The trigger calculates counts of Cases on Account based on their Status field.
    public static void update_Case_Counts_by_Status_on_Account(List<Case> newCaseList, Map<Id, Case> oldCaseMap) {
    Set<Id> accIdsSet = new Set<Id>();

    if(newCaseList != null && !newCaseList.isEmpty())   {
        for (Case cs : newCaseList) {
            accIdsSet.add(cs.AccountId);
        }
    }
    
    if(oldCaseMap != null && !oldCaseMap.isEmpty()) {
        for (Case cs : oldCaseMap.values()) {
            accIdsSet.add(cs.AccountId);
        } 
    }  

    List<AggregateResult> results = [SELECT AccountId, Status, COUNT(Id) totalCaseByStatus FROM Case WHERE AccountId IN :accIdsSet GROUP BY AccountId, Status];

    Map<Id, Account> accUpdateMap = new Map<Id, Account>();

    for (Id accId : accIdsSet) {
        accUpdateMap.put(accId, new Account(Id = accId, New_Case_Count__c = 0, Working_Case_Count__c = 0, Escalated_Case_Count__c = 0, Closed_Case_Count__c = 0));
    }

    for (AggregateResult ar : results) {
        Id accId = (Id)ar.get('AccountId');
        String status = (String)ar.get('Status');
        Decimal count = (Decimal)ar.get('totalCaseByStatus');

        Account acc = accUpdateMap.get(accId);

        if(status == 'New')   {
            acc.New_Case_Count__c = count;
        }
        else if(status == 'Working')  {
            acc.Working_Case_Count__c = count;
        }
        else if(status == 'Closed')  {
            acc.Closed_Case_Count__c = count;
        }
        else if(status == 'Escalated')  {
            acc.Escalated_Case_Count__c = count;
        }
        else {
            System.debug('Not status');
        }   
    }
    update accUpdateMap.values();
}

}