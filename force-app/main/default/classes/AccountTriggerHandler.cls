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
public with sharing class AccountTriggerHandler {
    //
    public static void setIndustry_And_Description(List<Account> newAccounts) {

        if(!newAccounts.isEmpty())  {
            for(Account acc : newAccounts)  {
            acc.Industry = 'Education';
                if(acc.Description == null){
                    acc.Description = 'Account Description is blank';
                }   
            }
        }        
    }

    public static void setBillingAdd_To_ShippingAdd(List<Account> newAccounts)   {
        if(!newAccounts.isEmpty())  {
            for(Account acc : newAccounts)  {
                acc.ShippingCity = acc.BillingCity;           
                acc.ShippingState = acc.BillingState;
                acc.ShippingStreet = acc.BillingStreet;
                acc.ShippingPostalCode = acc.BillingPostalCode;
                acc.ShippingCountry = acc.BillingCountry;
            }
        }        
    }

    //Whenever an Account is created or updated, if its Industry is set to "MEDIA", the trigger automatically sets the Rating field to "HOT"./
    public static void account_Rating_Update(List<Account> newAccount)  {
        if(newAccount!= null && !newAccount.isEmpty())   {
            for(Account acc : newAccount)   {
                if(acc.Industry == 'MEDIA') {
                    acc.Rating = 'Hot';
                }
            }
        }
    }

    //Copy Billing to Shipping Address: When a new Account is inserted and the copyBillingToShipping checkbox is checked, the trigger automatically copies the Billing Address into the Shipping Address.
    public static void copy_Billing_to_Shipping_Address(List<Account> newAccounts)   {
        if(!newAccounts.isEmpty())  {
            for(Account acc : newAccounts)  {
                //System.debug('Billing Country : '+acc.BillingCountry);
                if(acc.IsAddress__c == true)    {
                    //System.debug('Billing Country : '+acc.BillingCountry);
                    acc.ShippingStreet = acc.BillingStreet;
                    acc.ShippingCity = acc.BillingCity;
                    acc.ShippingCountry = acc.BillingCountry; //Ye filed null aata hai
                    acc.ShippingState = acc.BillingState;
                    acc.ShippingPostalCode = acc.BillingPostalCode;
                }
            }
        }
    }

    //Whenever a new Account is created, a related Contact record is automatically created.
    public static void create_Related_Contact_on_Account_Creation(Map<Id,Account> newAccountMap) {
        
        List<Contact> conToInsert = new List<Contact>();

        if(!newAccountMap.isEmpty())    {
            for(Account acc : newAccountMap.values())   {
                conToInsert.add(new Contact(FirstName = acc.Name,
                //LastName = acc.Industry,
                LastName = acc.Industry != null ? acc.Name : 'DefaultLastName',

                AccountId = acc.Id));        
            }
        }
        
        if(!conToInsert.isEmpty())  {
            insert  conToInsert;
        }
    }

    //Whenever a new Account is created, a related Opportunity record is automatically created.
    public static void create_Related_Opportunity_on_Account_Creation(Map<Id,Account> newAccountMap) {
        
        List<Opportunity> oppToInsert = new List<Opportunity>();
        if(!newAccountMap.isEmpty())    {
            for(Account acc : newAccountMap.values())    {
                oppToInsert.add(new Opportunity(Name = 'My Opp ',
                StageName = 'Qualification',
                CloseDate = Date.today()+2, 
                AccountId = acc.Id));
            }
        }
        if(!oppToInsert.isEmpty())  {
            insert oppToInsert;
        }
    }

   //If an Account is created with Industry as "Banking", the trigger creates a Contact for that Account, with the Contact’s Last Name as the Account Name and Contact Phone as the Account Phone.
    public static void  banking_Accounts_Contact_Creation(Map<Id, Account> newAccountMap) {

        List<Contact> conToInsert = new List<Contact>(); 
        if(!newAccountMap.isEmpty())    {
            for(Account acc : newAccountMap.values())   {
                if(acc.Industry == 'Banking')   {
                    conToInsert.add(new Contact(FirstName = 'My Contact',
                    LastName = acc.Name,
                    Phone = acc.Phone,
                    AccountId = acc.Id));
                }
            }
        }
        
        if(!conToInsert.isEmpty())  {
            insert conToInsert;
        }
    }

    //A trigger that prevents creation of an Account if another Account with the same Name already exists.
    public static void prevent_Duplicate_Account_by_Name(List<Account> newAccounts)  {

        Set<String> nameSet = new Set<String>();

        if(!newAccounts.isEmpty())  {
            for(Account acc : newAccounts)    {
                if(acc.Name != null)    {
                    nameSet.add(acc.Name);
                }
            }
        }

        Map<String, Account> existAccountMap = new Map<String, Account>();
        for(Account acc : [SELECT Id, Name FROM Account WHERE Name IN : nameSet])   {
            existAccountMap.put(acc.Name, acc);
        }

        for(Account acc : newAccounts)  {
            if(acc.Name != null && existAccountMap.containsKey(acc.Name))   {
                acc.addError('Account is already exixt');
            }
        }
    }

    //If an Account checkbox is checked (e.g.,Do_Not_Delete__c), the trigger prevents that Account from being deleted.
    public static void protect_Account_from_Deletion(List<Account> oldList)  {

        if(!oldList.isEmpty())  {
            for(Account acc : oldList)  {
                if(acc.Do_Not_Delete__c == true)   {
                    acc.addError('You can not delete this account');
                }  
            }
        }
    }
    
    //Update Account Phone in Contacts: When an Account Phone is updated, the trigger updates the Home Phone of all related Contacts.
    public static void update_Account_Phone_in_Contacts( Map<Id, Account> newMap, Map<Id, Account> oldMap) {  //Doubt 
    Set<Id> accIds = new Set<Id>();

    if(newMap != null && !newMap.isEmpty() && oldMap != null && !oldMap.isEmpty())  {
        for (Id accId : newMap.keySet()) {
        Account newAcc = newMap.get(accId);
        Account oldAcc = oldMap.get(accId);

        /*if (newAcc != null && oldAcc != null && newAcc.Phone != oldAcc.Phone) {
            accIds.add(accId);
        }*/
        if (newAcc != null && oldAcc != null && String.valueOf(newAcc.Phone) != String.valueOf(oldAcc.Phone)) {
    accIds.add(accId);
}
    }
    }  

    List<Contact> conToUpdate = new List<Contact>();
    if (!accIds.isEmpty()) {
        for (Contact con : [ SELECT Id, AccountId, HomePhone FROM Contact WHERE AccountId IN :accIds]) {
            con.HomePhone = newMap.get(con.AccountId).Phone;
            conToUpdate.add(con);
        }
    }

    if (!conToUpdate.isEmpty()) {
        update conToUpdate;
    }
}


    //When an Account is created or updated, the trigger creates a number of Contacts equal to the value in the Number_of_Location__c field. If the number is reduced, extra Contacts are deleted.
    public static void dynamic_Contact_Creation_by_Number_of_Locations(List<Account> newAccountList, Map<Id, Account> oldAccountMap) {

        List<Contact> conToInsert = new List<Contact>();
        List<Contact> conToDelete = new List<Contact>();
        Set<Id> accIds = new Set<Id>();

        if(!newAccountList.isEmpty())   {
            for(Account acc : newAccountList)   {
                accIds.add(acc.Id);
            }
        }
        
        Map<Id, List<Contact>> oldConMap = new Map<Id, List<Contact>>();
        for(Contact con :[SELECT Id, AccountId FROM Contact WHERE AccountId IN :accIds ORDER BY CreatedDate ASC])   {
            if(!oldConMap.containsKey(con.AccountId))   {
                oldConMap.put(con.AccountId, new List<Contact>());
            }

            oldConMap.get(con.AccountId).add(con);
        }       
        for (Account acc : newAccountList) {
            Integer newCount = 0;
            if (acc.NumberofLocations__c != null)  {
                newCount = Integer.valueOf(acc.NumberofLocations__c);
            }
            
            Integer oldCount = 0;
            if (oldAccountMap != null && oldAccountMap.containsKey(acc.Id))   {
                /*Account oldAcc = oldAccountMap.get(acc.Id);
                if(oldAcc.NumberofLocations__c != null) {
                oldCount = Integer.valueOf(oldAcc.NumberofLocations__c);
                }*/
                oldCount = (Integer)oldAccountMap.get(acc.Id).NumberofLocations__c;
            }

            List<Contact> oldCon = new List<Contact>();
            if (oldConMap.containsKey(acc.Id))    {
                oldCon = oldConMap.get(acc.Id);
            }
            Integer alreadyCount = oldCon.size();
            System.debug('AccountId: ' + acc.Id + ', newCount: ' + newCount + ', oldCount: ' + oldCount + ', alreadyCount: ' + alreadyCount);

            if(newCount != oldCount)    {
                System.debug('Value CHANGED:');
                if(newCount > alreadyCount) {
                    for(Integer i = 0; i < newCount - alreadyCount; i++)   {
                        conToInsert.add(new Contact(
                            FirstName = 'Demo',
                            LastName = acc.Name,
                            AccountId = acc.Id
                        ));
                    }
                }
                else if(newCount < alreadyCount)    {
                    for (Integer i = 0; i < alreadyCount - newCount; i++) {
                        conToDelete.add(oldCon[alreadyCount - 1 - i]);
                    }
                }
            }            
        }
        
        if(!conToInsert.isEmpty())  {
            insert conToInsert;
        }
        if(!conToDelete.isEmpty())  {
            delete conToDelete;
        }
    }
    /* To test bulk to above logic : Run this code on Enonymous Window
        List<Account> accToUpdate = [SELECT Id, NumberofLocations__c FROM Account LIMIT 2];
        for(Account acc : accToUpdate){
        for(Integer i = 1; i <= 4; i+= 2)	{
        acc.NumberofLocations__c = i;
        }
        }
update accToUpdate;
    */

    //The trigger maintains the exact number of Contacts based on the Number_of_Contacts__c field on the Account. It creates or deletes Contacts dynamically as the field is updated.
    public static void dynamic_Contact_Creation_by_Number_of_Contacts_Field(List<Account> newAccList, Map<Id, Account> oldAccMap) {

    List<Contact> conToInsert = new List<Contact>();
    List<Contact> conToDel = new List<Contact>();
    Set<Id> accIds = new Set<Id>();

    if(newAccList != null && !newAccList.isEmpty()) {
        for(Account acc : newAccList) {
            accIds.add(acc.Id);
        }
    }

    Map<Id, List<Contact>> accToConMap = new Map<Id, List<Contact>>();
    for(Contact con : [SELECT Id, AccountId FROM Contact WHERE AccountId IN :accIds ORDER BY CreatedDate DESC]) {
        if (!accToConMap.containsKey(con.AccountId)) {
            accToConMap.put(con.AccountId, new List<Contact>());
        }
        accToConMap.get(con.AccountId).add(con);
    }

    for(Account acc : newAccList) {
        Integer newConCount = 0;
        if (acc.Number_Of_Contacts__c != null) {
            newConCount = Integer.valueOf(acc.Number_Of_Contacts__c);
        }

        Integer oldConCount = 0;
        if (oldAccMap != null && oldAccMap.containsKey(acc.Id)) {
            if (oldAccMap.get(acc.Id).Number_Of_Contacts__c != null) {
                oldConCount = Integer.valueOf(oldAccMap.get(acc.Id).Number_Of_Contacts__c);
            }
        }

        List<Contact> oldCon = new List<Contact>();
        if (accToConMap.containsKey(acc.Id)) {
            oldCon = accToConMap.get(acc.Id);
        }

        Integer alreadyConCount = oldCon.size();
        //System.debug('Account Id:' + acc.Id +', newConCount : '+newConCount+', oldConCount: '+ oldConCount+', alreadyConCount: ' + alreadyConCount);

        if (newConCount != oldConCount) {
            //System.debug('Value CHANGED: ');

            if (newConCount > alreadyConCount) {
                for (Integer i = 0; i < newConCount - alreadyConCount; i++) {
                    conToInsert.add(new Contact(
                        FirstName = 'My Con',
                        LastName = acc.Name +' '+i,
                        AccountId = acc.Id
                    ));
                }
            } else if (newConCount < alreadyConCount) {
                for (Integer i = 0; i < alreadyConCount - newConCount; i++) {
                    conToDel.add(oldCon[alreadyConCount - 1 - i]);
                }
            }
        }
    }

    if (!conToInsert.isEmpty()) {
        insert conToInsert;
    }
    if (!conToDel.isEmpty()) {
        delete conToDel;
    }
}
   //When an Account is created with checkboxes for Contact and Opportunity, the trigger creates related records only if the checkboxes are true. Opportunities are created only if the Account Active picklist is set to "YES".
    public static void conditional_Contact_and_Opportunity_Creation(Map<Id, Account> newAccountMap)   {

        List<Contact> conToInsert = new List<Contact>();

        List<Opportunity> oppToInsert = new List<Opportunity>();

        if(newAccountMap != null && !newAccountMap.isEmpty())    {
            for(Account acc : newAccountMap.values())   {
                if(acc.Create_Contact__c == true)    {
                    conToInsert.add(new Contact(FirstName = 'My Contact',
                    LastName = acc.Name,
                    AccountId = acc.Id));
                }
                if(acc.Create_Opportunity__c == true && acc.Active2__c == 'Yes') {
                    oppToInsert.add(new Opportunity(Name = acc.Name,
                    AccountId = acc.Id,
                    StageName = 'Qualification',
                    CloseDate = Date.today()+3));
                }
            }
        }

        if(!conToInsert.isEmpty())  {
            insert conToInsert;
        }

        if(!oppToInsert.isEmpty())  {
            insert oppToInsert;
        }        
    }
    

    //When an Account is updated, all Opportunities older than 30 days are closed.
    public static void close_Old_Opportunities(Map<Id, Account> newAccMap, Map<Id, Account> oldAccMap) {


        Set<Id> accIdsSet = new Set<Id>();

        if (newAccMap != null && !newAccMap.isEmpty()) {
            for (Id accId : newAccMap.keySet()) {
                accIdsSet.add(accId);
            }
        }
        List<Opportunity> oppToUpdateList = [SELECT Id, AccountId, StageName, CreatedDate FROM Opportunity WHERE CreatedDate < LAST_N_DAYS:15 AND AccountId IN :accIdsSet]; //15 liya becoz hmare pass 30 se record nhi hai org new hai isiliye


        for (Account acc : newAccMap.values()) {
            Datetime newModifiedDate = acc.LastModifiedDate;
            Datetime oldModifiedDate = oldAccMap.get(acc.Id).LastModifiedDate;

            if (oldModifiedDate != newModifiedDate) {
                for (Opportunity opp : oppToUpdateList) {
                    if (opp.AccountId == acc.Id) {
                        opp.StageName = 'Closed Lost';
                    }
                }
            }
        }

        if (!oppToUpdateList.isEmpty()) {
            update oppToUpdateList;
        }
    }

    
    
    
    //When an Account Active field is changed from "YES" to "NO", all related Opportunities are updated to "Closed Lost", unless they are already Closed Won.
    public static void update_Opportunities_When_Account_Deactivated(Map<Id, Account> oldAccMap, Map<Id, Account> newAccMap) {

    Set<Id> deactiAccIds = new Set<Id>();

    for (Id accId : newAccMap.keySet()) {

        if (oldAccMap.get(accId).IsActive__c == 'YES' && newAccMap.get(accId).IsActive__c == 'NO') {
            deactiAccIds.add(accId);
        }
    }


    List<Opportunity> oppToUpdateList = [SELECT Id, StageName, AccountId FROM Opportunity WHERE AccountId IN :deactiAccIds AND StageName != 'Closed Won'];


    for (Opportunity opp : oppToUpdateList) {
        opp.StageName = 'Closed Lost';
    }

    if (!oppToUpdateList.isEmpty()) {
        update oppToUpdateList;
    }
}   
    

    //After insert and update, trigger creates or deletes Contacts to match the number specified on the Account.
    public static void dynamic_Contact_Creation_and_Deletion_by_Number_of_Contacts(List<Account> newAccList, Map<Id, Account> oldAccMap)  {

        List<Contact> conToInsert = new List<Contact>();
        List<Contact> conToDel = new List<Contact>();

        Set<Id> accIdsSet = new Set<Id>();

        if(newAccList != null && !newAccList.isEmpty()) {
            for(Account acc : newAccList)   {
                accIdsSet.add(acc.Id);
            }
        }

        
        Map<Id, List<Contact>> accToConMap = new Map<Id, List<Contact>>();

        for(Contact con : [SELECT Id, AccountId FROM Contact WHERE AccountId IN : accIdsSet ORDER BY CreatedDate DESC])  {
            if(!accToConMap.containsKey(con.AccountId)) {
                accToConMap.put(con.AccountId, new List<Contact>());
            }
            accToConMap.get(con.AccountId).add(con);
        }

        for (Account acc : newAccList) {
            Integer newConCount = 0;
            if (acc.Number_Of_Contacts2__c != null) {
                newConCount = Integer.valueOf(acc.Number_Of_Contacts2__c);
            }

            Integer oldConCount = 0;
            if (oldAccMap != null && oldAccMap.containsKey(acc.Id)) {
            if (oldAccMap.get(acc.Id).Number_Of_Contacts2__c != null) {
                oldConCount = Integer.valueOf(oldAccMap.get(acc.Id).Number_Of_Contacts2__c);
            }
        }
            
            List<Contact> oldConList = new List<Contact>();
            
            if(accToConMap.containsKey(acc.Id)) {
                oldConList = accToConMap.get(acc.Id);
            }

            Integer alreadyCount = oldConList.size();

            if(newConCount != oldConCount)  {
                if(newConCount > oldConCount)   {
                    for(Integer i = 0; i < newConCount - alreadyCount; i++) {
                        conToInsert.add(new Contact(
                            FirstName = 'My Contact',
                            LastName = acc.Name+' '+i,
                            AccountId = acc.Id
                        ));
                    }
                }
                else if(newConCount < oldConCount){
                    for(Integer i = 0; i < alreadyCount - newConCount; i++) {
                        conToDel.add(oldConList[alreadyCount - 1 - i]);
                    }
                }
            }
        }

        if(!conToInsert.isEmpty())  {
            insert conToInsert;
        }

        if(!conToDel.isEmpty()) {
            delete conToDel;
        }
    }

    @TestVisible
    private static Boolean isAccountCreated = false;

    public static void createAccount(String accName)    {
        Account acc = new Account(Name = accName);
        insert acc;
        isAccountCreated = true;
    }

    @TestVisible
    private static Boolean getIsAccountCreated()    {
        return isAccountCreated;
    }
    
    //We have two objects Account and Contact. If Account is Active then its all Contacts should be Active
    public static void active_CheckBox_Dependency_Between_Parent_and_Child(Map<Id, Account> newAccMap)  {
    
        Set<Id> accIdsSet = new Set<Id>();

        if(newAccMap != null && !newAccMap.isEmpty())  {
            for(Account acc : newAccMap.values()) {
                if(acc.Active3__c == true)  {
                    accIdsSet.add(acc.Id);
                }
            }
        }

        List<Contact> conToUpdate = [SELECT Id, AccountId, Active__c   FROM Contact  WHERE AccountId IN :accIdsSet AND Active__c = false ];

        for(Contact con : conToUpdate) {
            con.Active__c = true;
        }

        if(!conToUpdate.isEmpty())  {
            update conToUpdate;
        }        
    }
}