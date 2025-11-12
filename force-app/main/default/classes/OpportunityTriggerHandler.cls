/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-06-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-23-2025   Amar Puniya   Initial Version
**/
public with sharing class OpportunityTriggerHandler {
   //When an Opportunity is created, if the Amount is greater than 10,000, the trigger updates the Description field with "HOT OPPORTUNITY".
    public static void  opportunity_Description_Update_on_Amount(List<Opportunity> newOppo) {
        if(!newOppo.isEmpty())  {
            for(Opportunity opp : newOppo)  {
                if(opp.Amount > 100000) {
                    opp.Description = 'HOT OPPORTUNITY';
                }
            }
        }
    }

    //Whenever an Opportunity is created for an Account, the Account field Recent_Opportunity_Amount__c is updated with the latest Opportunity Amount.
    public static void recent_Opportunity_Amount_on_Account(Map<Id,Opportunity> newOppMap)   {
        Set<Id> accIds = new Set<Id>();
        
        if(newOppMap != null && !newOppMap.isEmpty())    {
            for(Opportunity opp : newOppMap.values())   {
                if(opp.AccountId != null)   {
                    accIds.add(opp.AccountId);
                }                
            }
        }
        List<Account> accToUpdate = [SELECT Id, Recent_Opportunity_Amount__c FROM Account WHERE Id IN : accIds];

        Map<Id, Opportunity> oppByAccountIdMap = new Map<Id, Opportunity>();

        for(Opportunity opp : newOppMap.values())   {
            if(opp.AccountId != null)   {
                oppByAccountIdMap.put(opp.AccountId, opp);
            }
        }
        
        for(Account acc : accToUpdate)  {
            /*Opportunity relatedOpp = oppByAccountIdMap.get(acc.Id);
            if(relatedOpp != null)  {
                acc.Recent_Opportunity_Amount__c = relatedOpp.Amount;
            }*/
            
            acc.Recent_Opportunity_Amount__c = oppByAccountIdMap.get(acc.Id).Amount;
        }

        if(!accToUpdate.isEmpty())  {
            update accToUpdate;
        }
    }
    /*public static void recent_Opportunity_Amount_on_Account(Map<Id,Opportunity> newOppMap) {
        
        Set<Id> accIds = new Set<Id>();
        if(!newOppMap.isEmpty())    {
            for(Opportunity opp : newOppMap.values()) {
                if (opp.AccountId != null) {
                    accIds.add(opp.AccountId);
                }
            }
        }

        List<Account> accsToUpdate = [ SELECT Id, Recent_Opportunity_Amount__c, (SELECT Id, Amount FROM Opportunities ORDER BY CreatedDate DESC 
                LIMIT 1
            ) 
            FROM Account 
            WHERE Id IN :accIds
        ];

        for(Account acc : accsToUpdate) {
            if (acc.Opportunities != null && !acc.Opportunities.isEmpty()) {
                acc.Recent_Opportunity_Amount__c = acc.Opportunities[0].Amount;
            } else {
                acc.Recent_Opportunity_Amount__c = null;
            }
        }

        if(!accsToUpdate.isEmpty()){
            update accsToUpdate;
        }
    }*/
    
    //When an Opportunity is created or updated, the trigger updates its Description field based on Stage (Closed Won / Closed Lost / Open).
    public static void update_Opportunity_Description_by_Stage(List<Opportunity> oppList)    {

        if(oppList != null && !oppList.isEmpty())  {
            for (Opportunity opp : oppList) {
                if(opp.StageName == 'Closed Won')   {
                    opp.Description = 'Closed Won';
                }
                else if(opp.StageName == 'Closed Lost') {
                    opp.Description = 'Closed Lost';
                }
                else if(opp.StageName != 'Closed Won' && opp.StageName != 'Closed Lost'){
                    opp.Description = 'Open';
                }
                //opp.Description = opp.StageName;
            }
        }
    }

    //If an Account checkbox is checked and the Opportunity Probability is greater than 70%, the trigger closes the Opportunity automatically.
    public static void close_Opportunities_Automatically(List<Opportunity> oppList) {
        Set<Id> accIds = new Set<Id>();

        if(oppList != null && !oppList.isEmpty())  {
            
            for(Opportunity opp : oppList)  {
                if(opp.Probability >= 70)   {
                    accIds.add(opp.AccountId);
                }
            }
        }

        Map<Id, Account> accountMap = new Map<Id, Account>([SELECT Id, Auto_Close__c FROM Account WHERE Id IN : accIds]);

        for(Opportunity opp : oppList)  {
            if (opp.AccountId != null && accountMap.containsKey(opp.AccountId) && accountMap.get(opp.AccountId).Auto_Close__c == true && opp.Probability >= 70 && opp.StageName != 'Closed Won')    {
                opp.StageName = 'Closed Won';
            }
        }  
    }

    //The trigger calculates the total sum of all related Opportunity amounts for an Account.
    public static void total_Opportunities_Sum(List<Opportunity> newOppList, Map<Id, Opportunity> oldOppMap)    {

        Set<Id> accIdsSet = new Set<Id>();

        if(newOppList != null && !newOppList.isEmpty())   {
            for(Opportunity opp : newOppList)   {
                accIdsSet.add(opp.AccountId);
            }            
        }
        //System.debug('newOppList : '+newOppList);
        //System.debug('oldOppMap : '+oldOppMap);
        /*if(oldOppMap == null) {
            System.debug('Old map is null');
        }
        else if(!oldOppMap.isEmpty())    {
            for(Id id : oldOppMap.keySet()) {
                accIdsSet.add(id);
            }
        }*/
        if(oldOppMap != null && !oldOppMap.isEmpty()) {
            for(Opportunity opp : oldOppMap.values()) {
                if(opp.AccountId != null) {
                    accIdsSet.add(opp.AccountId);
                }
            }
        }

        List<AggregateResult> result = [SELECT  AccountId, SUM(Amount) totalOppSumPerAcc FROM Opportunity WHERE AccountId IN : accIdsSet GROUP BY AccountId];

        List<Account> accToUpdateList = new List<Account>();

        /*for(AggregateResult ar : result)    {
            accToUpdateList.add(new Account(
                Total_Opportunities_Amount__c = (Decimal)ar.get('totalOppSumPerAcc'),
            Id = (Id)ar.get('AccountId')));
        }*/
        for (AggregateResult ar : result) {
        Id accId = (Id)ar.get('AccountId');
        if (accId != null) {
            accToUpdateList.add(new Account(
                Id = accId,
                Total_Opportunities_Amount__c = (Decimal)ar.get('totalOppSumPerAcc')
            ));
        }
}


        if(!accToUpdateList.isEmpty())  {
            update accToUpdateList;
        }
    }

    //The trigger ensures that only one Opportunity can be created per Account each day.
    public static void allow_Only_One_Opportunity_per_Account_per_Day(List<Opportunity> newOppList) {
        //System.debug('Method started.');

        Set<Id> accIdsSet = new Set<Id>();
        for (Opportunity opp : newOppList) {
            if (opp.AccountId != null) {
                accIdsSet.add(opp.AccountId);
            }
        }

        //System.debug('AccountId Set : ' + accIdsSet);

        Datetime today1 = Date.today();
        Datetime today2 = today1.addDays(1);

        Map<Id, Opportunity> accIdToOppTodayMap = new Map<Id, Opportunity>([SELECT Id, AccountId, CreatedDate  FROM Opportunity WHERE AccountId IN :accIdsSet AND CreatedDate >= :today1 AND CreatedDate < :today2 AND Id NOT IN :newOppList]);
        
        for (Opportunity opp : accIdToOppTodayMap.values()) {
            accIdToOppTodayMap.put(opp.AccountId, opp);
        }

        //System.debug('Oppo created today: ' + accIdToOppTodayMap);

        for (Opportunity newOpp : newOppList) {
            if (newOpp.AccountId != null && accIdToOppTodayMap.containsKey(newOpp.AccountId)) {
                newOpp.addError('You can only create one Opportunity per Account per day.');
                //System.debug('Error added for Opportunity');
            }
        }
    }
}