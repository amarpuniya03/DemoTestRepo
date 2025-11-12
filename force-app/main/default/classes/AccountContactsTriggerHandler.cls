/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-03-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   11-01-2025   Amar Puniya   Initial Version
**/
public with sharing class AccountContactsTriggerHandler {
    //Prevent deletion of a junction object record if a checkbox on either parent record is checked
    public static void prevent_Deletion_On_Junction_Object(Map<Id, AccountContact__c> oldAccConMap) {

        Set<Id> accIdsSet = new Set<Id>();
        Set<Id> conIdsSet = new Set<Id>();

        if(oldAccConMap != null && !oldAccConMap.isEmpty())  {
            for(AccountContact__c accCon : oldAccConMap.values())  {               
                accIdsSet.add(accCon.Account_Name__c);
                conIdsSet.add(accCon.Contact_Name__c);
            }
        }

        Map<Id, Account> accMap = new Map<Id, Account>([SELECT Id, Do_Not_Delete_Junc__c FROM Account WHERE Id IN : accIdsSet AND Do_Not_Delete_Junc__c = true]);
        Map<Id, Contact> conMap = new Map<Id, Contact>([SELECT Id, Prevent_Deletion__c FROM Contact WHERE Id IN : conIdsSet AND Prevent_Deletion__c = true]);

        for(AccountContact__c accCon : oldAccConMap.values())    {
            if ((accMap.containsKey(accCon.Account_Name__c) && accMap.get(accCon.Account_Name__c).Do_Not_Delete_Junc__c) || 
                (conMap.containsKey(accCon.Contact_Name__c) && conMap.get(accCon.Contact_Name__c).Prevent_Deletion__c)) {
                accCon.addError('You can not delete it because of its parents');
            }
        }
    }

    //When a junction object record is created, automatically populate a custom field on the parent Account with the Name of the related Contact
    public static void populate_Contact_On_Parent_Account(List<AccountContact__c> newList) {
        Set<Id> accountIds = new Set<Id>();
        if(newList != null && !newList.isEmpty())   {
            for (AccountContact__c ac : newList) {
            
                accountIds.add(ac.Account_Name__c);
            }
        }

        Map<Id, String> accountToContactNameMap = new Map<Id, String>();
        for (AccountContact__c ac : [SELECT Account_Name__c, Contact_Name__r.Name FROM AccountContact__c WHERE Id IN :newList AND Account_Name__c != null AND Contact_Name__c != null]) {
            accountToContactNameMap.put(ac.Account_Name__c, ac.Contact_Name__r.Name);
        }

        List<Account> accountsToUpdate = new List<Account>();
        for (Id accId : accountToContactNameMap.keySet()) {
            accountsToUpdate.add(new Account(
                Id = accId,
                Latest_Contact_Name__c = accountToContactNameMap.get(accId)
            ));
        }

        if (!accountsToUpdate.isEmpty()) {
            update accountsToUpdate;
        }
    }

    //When a junction object is inserted, update a field on the related Contact with the number of junction object records linked to it
    public static void count_Number_of_Accounts_To_Contact(List<AccountContact__c> newAccConList, List<AccountContact__c> oldAccConList)    {

        Set<Id> conIds = new Set<Id>();

        if(newAccConList != null && !newAccConList.isEmpty())   {
            for (AccountContact__c ac : newAccConList) {
                conIds.add(ac.Contact_Name__c);
            }
        }


        if(oldAccConList != null && !oldAccConList.isEmpty())   {
            for (AccountContact__c ac : oldAccConList) {
                conIds.add(ac.Contact_Name__c);
            }
        }

        Map<Id, Integer> contactAccountCountMap = new Map<Id, Integer>(); // this map will Count Contact islinked to How many Accounts 

        for (AggregateResult ar : [SELECT Contact_Name__c, COUNT(Id) cnt FROM AccountContact__c WHERE Contact_Name__c IN :conIds  GROUP BY Contact_Name__c]) {
            contactAccountCountMap.put((Id)ar.get('Contact_Name__c'), (Integer)ar.get('cnt'));
        }
        
        List<Contact> contactsToUpdate = new List<Contact>();
        
        for (Id conId : conIds) {            
            contactsToUpdate.add(new Contact(
                Id = conId,
                Number_of_Accounts__c = contactAccountCountMap.get(conId)
            ));
        }
        
        if (!contactsToUpdate.isEmpty()) {
            update contactsToUpdate;
        }
    }
}




