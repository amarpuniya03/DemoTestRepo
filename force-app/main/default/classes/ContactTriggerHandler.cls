/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-08-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-23-2025   Amar Puniya   Initial Version
**/
public with sharing class ContactTriggerHandler {
    //When a Contact's Description field is updated, the parent Account’s Description is also updated.
    public static void parent_Description_Update_from_Contact(Map<Id, Contact> oldMap, Map<Id, Contact> newMap) { //Use Map and Map instead of list

        Map<Id, Account> accMapToUpdate = new Map<Id, Account>();

        for(Id conId : newMap.keySet())    {
            Contact newCon = newMap.get(conId);
            Contact oldCon = oldMap.get(conId);

            if(newCon.AccountId != null && newCon.Description != oldCon.Description)    {
                accMapToUpdate.put(newCon.AccountId,new Account(
                Id = newCon.AccountId,
                Description = newCon.Description));
            }
        }
        update accMapToUpdate.values();       
    }

//When the Gender picklist on Contact is updated, the trigger sets the Salutation field automatically.
    public static void update_Contact_Salutation_Based_on_Gender(Map<Id, Contact> oldMap, Map<Id, Contact> newMap) {
        for (Id conId : newMap.keySet()) {
            if (newMap.get(conId).Gender__c != oldMap.get(conId).Gender__c) {
                if (newMap.get(conId).Gender__c == 'Male') {
                    newMap.get(conId).Salutation = 'Mr.';
                } else if (newMap.get(conId).Gender__c == 'Female') {
                    newMap.get(conId).Salutation = 'Ms.';
                } else {
                    newMap.get(conId).Salutation = null;
                    System.debug('Gender is null');
                }
            }
        }
    }


    //If the "Active" checkbox on a Contact is unchecked, the trigger deletes that Contact.
    public static void delete_Contact_if_Inactive(List<Contact> newCon, List<Contact> oldCon) {
        List<Contact> conToDel = new List<Contact>(); // List to store contacts to delete

        Map<Id, Contact> oldContactMap = new Map<Id, Contact>();
        for (Contact oldContact : oldCon) {
            oldContactMap.put(oldContact.Id, oldContact);
        }

        for (Contact newContact : newCon) {
            Contact oldContact = oldContactMap.get(newContact.Id);

            if (newContact.AccountId != null && oldContact != null && newContact.IsActive__c == false && oldContact.IsActive__c == true) {
                conToDel.add(newContact); 
            }
        }

        if (!conToDel.isEmpty()) {
            delete conToDel; 
        }
    }
    
    //If a Contact is created without a parent Account, the trigger prevents creation.
    public static void prevent_Contact_Without_Parent_Account(List<Contact> newContact) {
        for(Contact con : newContact)   {
            if(con.AccountId == null)   {
                con.addError('AccountId can not be null');
            }
        }
    }

    //The trigger counts all Contacts related to an Account.
    public static void count_Contacts_on_Account(Map<Id, Contact> oldConMap, List<Contact> newConList) {

    Set<Id> accIdsSet = new Set<Id>();

    System.debug('New Contact : '+newConList);
    System.debug('Old Contact : '+oldConMap);
        if(newConList != null && !newConList.isEmpty())   {
            for (Contact con : newConList) {
                if (con.AccountId != null) {
                    accIdsSet.add(con.AccountId);
                }
            }
        }

        if(oldConMap != null && !oldConMap.isEmpty()) {
            for(Contact con : oldConMap.values()) {
                if(con.AccountId != null) {
                    accIdsSet.add(con.AccountId);
                }
            }
        }

        List<AggregateResult> results = [SELECT AccountId, COUNT(Id) totalCon FROM Contact WHERE AccountId IN :accIdsSet  GROUP BY AccountId];

        Map<Id,Account> accToUpdateMap = new Map<Id,Account>();

        for(Id accId : accIdsSet)  {
            accToUpdateMap.put(accId, new Account(Id = accId, Total_Number_Of_Contacts__c = 0));
        }

        for (AggregateResult ar : results) {
            /*accToUpdate.add(new Account(
                Id = (Id)ar.get('AccountId'),
                Total_Number_Of_Contacts__c = (Decimal)ar.get('totalCon')
            ));*/
            Id accId = (Id)ar.get('AccountId');
            //if(accToUpdateMap.containsKey(accId))   {
                accToUpdateMap.get(accId).Total_Number_Of_Contacts__c = (Decimal)ar.get('totalCon');
            //}
        }

        /*if (!accToUpdate.isEmpty()) {
            update accToUpdate;
        }*/
        if(!accToUpdateMap.isEmpty())   {
            update accToUpdateMap.values();
        }
    }

    //When a Contact’s IsPrimary__c checkbox is checked, the Account’s Primary_Contact__c lookup is updated to that Contact. Only one Contact can be primary.
    public static void primary_Contact_Assignment(List<Contact> conList) {
        
        Set<Id> conIdsSet = new Set<Id>();

        if(conList != null && !conList.isEmpty())   {
            for(Contact con : conList)  {
                if(con.IsPrimary__c == true)    {
                    conIdsSet.add(con.Id);
                }
            }
        }

        List<Contact> conToUpdateList = [SELECT Id, Name , AccountId, IsPrimary__c FROM Contact WHERE Id IN : conIdsSet];
        
        Map<Id, Account> accToUpdateMap = new Map<Id, Account>();
        
        /*for(Contact con : conToUpdateList)  {
            accToUpdateMap.put(con.AccountId, new Account(Primary_Contact__c = con.Id, // Id use ki naki Name kyuki Lookup Id se hota hai naam se nhi
            Id = con.AccountId));
        }*/

        for (Contact con : conToUpdateList) {
            if (con.AccountId != null) {
                accToUpdateMap.put(con.AccountId, new Account(
                    Id = con.AccountId,
                    Primary_Contact__c = con.Id
                ));
            }
        }

        if(!accToUpdateMap.isEmpty())   {
            update accToUpdateMap.values();
        }        
    }
    //When Contacts are created with roles (HR / Dev / QA / Admin), the corresponding numeric fields on Account (No. of HR / Dev / QA / Admin) are updated dynamically.
    public static void dynamic_Contact_Counts_by_Role(List<Contact> newConList, Map<Id, Contact> oldConMap) {

        Set<Id> accIdsSet = new Set<Id>();
        System.debug('New Contact : '+newConList);
        System.debug('Old Contact : '+oldConMap);

        if(newConList != null && !newConList.isEmpty()) {
            for(Contact con : newConList)   {
                accIdsSet.add(con.AccountId);
            }
        }

        if(oldConMap != null && !oldConMap.isEmpty())   {
            for(Contact con2 : oldConMap.values()) {
                accIdsSet.add(con2.AccountId);
            }
        }

        List<AggregateResult> result = [SELECT AccountId, Role__c, Count(Id) totalConByRole FROM Contact WHERE AccountId IN : accIdsSet GROUP BY AccountId, Role__c];


        Map<Id, Account> accToUpdateMap = new Map<Id,Account>();
        for (Id accId : accIdsSet) {
            //We Initialize Number fields with zero to avoid null pointer exception.
            accToUpdateMap.put(accId, new Account(Id = accId, Number_of_HR__c = 0, Number_of_Dev__c = 0, Number_of_Admin__c = 0, Number_of_QA__c = 0));
        }

        for(AggregateResult ar : result)    {
            // Id accId = (Id)ar.get('AccountId');
            // //System.debug('AccountId : '+accId);
            // String role = (String)ar.get('Role__c');
            // //System.debug('Role : '+role);
            // Decimal count = (Decimal)ar.get('totalConByRole');
            // //System.debug('Count : '+count);
            // Account acc = accToUpdateMap.get(accId);
            // //System.debug('Account : '+acc);
            // if(role == 'HR')    {
            //     acc.Number_of_HR__c = count;

            // }
            // else if(role == 'Dev')  {
            //     acc.Number_of_Dev__c = count;
            // }
            // else if(role == 'QA')   {
            //     acc.Number_of_QA__c = count;
            // }
            // else if(role == 'Admin'){
            //     acc.Number_of_Admin__c = count;
            // }
            // else {
            //     System.debug('Contact Created with no role');
            // }

            Decimal count = (Decimal)ar.get('totalConByRole');
            Id accId = (Id)ar.get('AccountId');
            if(ar.get('Role__c') == 'HR')   {
                accToUpdateMap.get(accId).Number_of_HR__c = count;
            }
            else if(ar.get('Role__c') == 'Dev')   {
                accToUpdateMap.get(accId).Number_of_Dev__c = count;
            }
            else if(ar.get('Role__c') == 'QA')   {
                accToUpdateMap.get(accId).Number_of_QA__c = count;
            }
            else if(ar.get('Role__c') == 'Admin')   {
                accToUpdateMap.get(accId).Number_of_Admin__c = count;
            }
            else {
                System.debug('Contact Created with no role');
            }
        } 
        if(!accToUpdateMap.isEmpty())   {
            update accToUpdateMap.values();
        }     
    }

    public static void active_CheckBox_Dependency_Between_Parent_and_Child(Map<Id, Contact> oldConMap, Map<Id, Contact> newConMap) {
        Set<Id> accIdsSet = new Set<Id>();

        if (oldConMap != null && newConMap != null && !newConMap.isEmpty() ) {
            for (Id conId : newConMap.keySet()) {
                if (oldConMap.get(conId).Active__c == true && newConMap.get(conId).Active__c == false && newConMap.get(conId).AccountId != null) {
                    accIdsSet.add(newConMap.get(conId).AccountId);
                }
                if(oldConMap.get(conId).AccountId != newConMap.get(conId).AccountId)    {
                    if(oldConMap.get(conId).AccountId != null)  {
                        accIdsSet.add(oldConMap.get(conId).AccountId);
                    }
                    if (newConMap.get(conId).AccountId != null) {
                        accIdsSet.add(newConMap.get(conId).AccountId);
                    }
                }
            }
        }

        
        List<Account> accList = [SELECT Id, Active3__c FROM Account WHERE Id IN :accIdsSet];

        List<Account> accToUpdateList = new List<Account>();
        for (Account acc : accList) {
            if(acc.Active3__c == true)  {
                accToUpdateList.add(new Account(Id = acc.Id, Active3__c = false));
            }
        }

        if (!accToUpdateList.isEmpty()) {
            update accToUpdateList;
        }
    }
}

