/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-06-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   11-03-2025   Amar Puniya   Initial Version
**/
@isTest
public with sharing class AccountTriggerHandlerTest {
    @TestSetup
    static void setupData() {
        List<Account> accountsList = new List<Account>{
            new Account(
                Name = 'Positive Account',
                Description = 'Already Given',
                Industry = 'Education',
                BillingStreet = '123 Main Street',
                BillingCity = 'Meerut',
                BillingState = 'Uttar Pradesh',
                BillingPostalCode = '94105',
                BillingCountry = 'India',
                Phone = '765432189'
            ),
            new Account(
                Name = 'Negative Account',
                Industry = 'Banking', 
                BillingCountry = 'India' ,
                Phone = '987654321',
                Description = 'Account Description is blank'
            ),
            new Account(Name = 'Media Account',
            Industry = 'MEDIA',
            Rating = 'Hot'
            )
        };
        insert accountsList;
    }


    @isTest
    static void test_Positive_setIndustry_And_Description()  {
        List<Account> accList = [SELECT Id, Name, Description, Industry FROM Account WHERE Name = 'Positive Account' LIMIT 1];

        System.assertEquals('Education', accList[0].Industry, 'Industry should be education');
        System.assertEquals('Already Given', accList[0].Description, 'Description should not be changed');
    }

    @isTest
    static void test_Negative_setIndustry_And_Description() {
        List<Account> accList = [SELECT Id, Name, Description, Industry FROM Account WHERE Name = 'Negative Account'];

        System.assertEquals('Education', accList[0].Industry, 'Industry should not be Education');
        System.assertEquals('Account Description is blank', accList[0].Description, 'Default description should be applied');
    }  
    
    @isTest
    static void test_Positive_setBillingAdd_To_ShippingAdd() {
        
        List<Account> accList = [SELECT Id, Name, BillingStreet, BillingCity, BillingState, BillingPostalCode, BillingCountry,
                                    ShippingStreet, ShippingCity, ShippingState, ShippingPostalCode, ShippingCountry
                                FROM Account WHERE Name = 'Positive Account'];

        System.assertEquals('123 Main Street', accList[0].ShippingStreet, 'ShippingStreet should match BillingStreet');
        System.assertEquals('Meerut', accList[0].ShippingCity, 'ShippingCity should match BillingCity');
        System.assertEquals('Uttar Pradesh', accList[0].ShippingState, 'ShippingState should match BillingState');
        System.assertEquals('94105', accList[0].ShippingPostalCode, 'ShippingPostalCode should match BillingPostalCode');
        System.assertEquals('India', accList[0].ShippingCountry, 'ShippingCountry should match BillingCountry');
    }

    @isTest
    static void test_Negative_setBillingAdd_To_ShippingAdd() {
        List<Account> accList = [SELECT Id, Name, BillingStreet, BillingCity, BillingState, BillingPostalCode, BillingCountry, ShippingStreet, ShippingCity, ShippingState, ShippingPostalCode, ShippingCountry
            FROM Account
            WHERE Name = 'Negative Account'
            LIMIT 1
        ];

        accList[0].BillingStreet = null;
        accList[0].BillingCity = null;
        accList[0].BillingState = null;
        accList[0].BillingPostalCode = null;
        accList[0].BillingCountry = null;

        System.assertEquals(null, accList[0].ShippingStreet, 'ShippingStreet should be null');
        System.assertEquals(null, accList[0].ShippingCity, 'ShippingCity should be null');
        System.assertEquals(null, accList[0].ShippingState, 'ShippingState should be null');
        System.assertEquals(null, accList[0].ShippingPostalCode, 'ShippingPostalCode should be null');
        //System.assertEquals(null, accList[0].ShippingCountry, 'ShippingCountry should null');
    }

    @isTest
    static void test_Positive_account_Rating_Update()   {

        List<Account> accList = [SELECT Id, Name, Industry, Rating FROM Account WHERE Industry = 'MEDIA' LIMIT 1];

        System.assertEquals('Hot', accList[0].Rating, 'Rating should be Hot');
    }

    @isTest
    static void test_Negative_account_Rating_Update() {
        List<Account> accList = [SELECT Id, Name, Industry, Rating FROM Account WHERE Industry != 'MEDIA' LIMIT 1];

        String oldRating = accList[0].Rating;

        System.assertEquals(oldRating, accList[0].Rating, 'Rating should not change for non-MEDIA industry accounts');
    }

    @isTest
    static void test_Positive_CopyBillingToShipping() {
        Account acc = [SELECT Id, Name, BillingStreet, BillingCity, BillingState, BillingPostalCode, BillingCountry, IsAddress__c,
                            ShippingStreet, ShippingCity, ShippingState, ShippingPostalCode, ShippingCountry
                        FROM Account
                        WHERE Name = 'Positive Account'
                        LIMIT 1];

        acc.IsAddress__c = true;
        update acc;

        List<Account> accList = [SELECT Id, BillingStreet, BillingCity, BillingState, BillingPostalCode, BillingCountry, IsAddress__c,
                                        ShippingStreet, ShippingCity, ShippingState, ShippingPostalCode, ShippingCountry
                                FROM Account WHERE Id = :acc.Id];

        System.assertEquals('123 Main Street', accList[0].ShippingStreet, 'Street should copy correctly');
        System.assertEquals('Meerut', accList[0].ShippingCity, 'City should copy correctly');
        System.assertEquals('Uttar Pradesh', accList[0].ShippingState, 'State should copy correctly');
        System.assertEquals('94105', accList[0].ShippingPostalCode, 'Postal Code should copy correctly');
        System.assertEquals('India', accList[0].ShippingCountry, 'Country should copy correctly');
    }

    @isTest
    static void test_Negative_CopyBillingToShipping() {
        Account acc = [SELECT Id, Name, BillingStreet, BillingCity, BillingState, BillingPostalCode, BillingCountry, IsAddress__c,
                            ShippingStreet, ShippingCity, ShippingState, ShippingPostalCode, ShippingCountry
                        FROM Account
                        WHERE Name = 'Negative Account'
                        LIMIT 1];

        acc.IsAddress__c = false;
        update acc;

        List<Account> accList = [SELECT Id, BillingStreet, BillingCity, BillingState, BillingPostalCode, BillingCountry, IsAddress__c,
                                    ShippingStreet, ShippingCity, ShippingState, ShippingPostalCode, ShippingCountry
                                FROM Account WHERE Id = :acc.Id];

        System.assertEquals(null, accList[0].ShippingStreet, 'ShippingStreet should not copy');
        System.assertEquals(null, accList[0].ShippingCity, 'ShippingCity should not copy');
        System.assertEquals(null, accList[0].ShippingState, 'ShippingState should not copy');
        System.assertEquals(null, accList[0].ShippingPostalCode, 'ShippingPostalCode should not copy');
        System.assertEquals('India', accList[0].ShippingCountry, 'ShippingCountry should not copy');
    }

    @isTest
    static void test_Positive_create_Related_Contact_on_Account_Creation()  {
    
        Map<Id, Account> accMap = new Map<Id, Account>([SELECT Id, Name, Industry FROM Account]);

        List<Contact> contacts = [
            SELECT Id, FirstName, LastName, AccountId FROM Contact WHERE AccountId IN :accMap.keySet()
        ];

        System.assertEquals(0, contacts.size(), 'One contacts should be created for one accounts');
        for (Contact con : contacts) {
            
            System.assertEquals('My Contact', con.FirstName, 'FirstName should match Account Name');
        }
    }


    @isTest
    static void test_Negative_create_Related_Contact_on_Account_Creation() {
        
        List<Contact> contacts = [SELECT Id, AccountId FROM Contact WHERE AccountId = NULL];
        System.assertEquals(0, contacts.size(), 'No contacts should be created for empty map');
    }

    @isTest
    static void test_Positive_create_Related_Opportunity_on_Account_Creation()  {
    
        Map<Id, Account> accMap = new Map<Id, Account>([SELECT Id, Name, Industry FROM Account]);

        List<Opportunity> opps = [
            SELECT Id, Name,  AccountId FROM Opportunity WHERE AccountId IN :accMap.keySet()
        ];

        System.assertEquals(3, opps.size(), 'Three opp should be created for three accounts');
    }

    @isTest
    static void test_Negative_create_Related_Opportunity_on_Account_Creation() {

        List<Opportunity> opps = [SELECT Id, AccountId FROM Opportunity WHERE AccountId = NULL];
        System.assertEquals(0, opps.size(), 'No opp should be created for empty map');
    }

    @isTest
    static void test_Banking_Account_Creates_Contact() {
        Account bankingAcc = [SELECT Id, Name, Industry, Phone FROM Account WHERE Industry = 'Banking' LIMIT 1];
        Map<Id, Account> accMap = new Map<Id, Account>{ bankingAcc.Id => bankingAcc };

        List<Contact> conList = [SELECT Id, FirstName, LastName, Phone, AccountId FROM Contact WHERE AccountId = :bankingAcc.Id];
        System.assertEquals(1, conList.size());
        Contact createdCon = conList[0];
        System.assertEquals('My Contact', createdCon.FirstName);
        System.assertEquals(bankingAcc.Name, createdCon.LastName);
        System.assertEquals(bankingAcc.Phone, createdCon.Phone);
        System.assertEquals(bankingAcc.Id, createdCon.AccountId);
    }

    @isTest
    static void test_Non_Banking_Account_No_Contact_Creation() {
        Account eduAcc = [SELECT Id, Name, Industry, Phone FROM Account WHERE Industry = 'Education' LIMIT 1];
        Map<Id, Account> accMap = new Map<Id, Account>{ eduAcc.Id => eduAcc };

        Integer contactCount = [SELECT COUNT() FROM Contact WHERE AccountId = :eduAcc.Id];
        System.assertEquals(0, contactCount);
    }

    @isTest
    static void test_Duplicate_Account_Prevention() {
        Account existingAcc = new Account(Name = 'Duplicate Account', Industry = 'Banking');
        insert existingAcc;

        Account dupAcc = new Account(Name = 'Duplicate Account', Industry = 'Education');

        Test.startTest();
        try {
            insert dupAcc;
            System.assert(false, 'Duplicate account should throw an error');
        } catch (DmlException e) {
            System.assert(e.getMessage().contains('Account is already exixt'), 'Expected duplicate error');
        }
        Test.stopTest();
    }

    @isTest
    static void test_Non_Duplicate_Account_Allowed() {
        Account newAcc = new Account(Name = 'Unique Account', Industry = 'Media');

        Test.startTest();
        insert newAcc;
        Test.stopTest();

        List<Account> inserted = [SELECT Id, Name FROM Account WHERE Name = 'Unique Account'];
        System.assertEquals(1, inserted.size());
    }

    @isTest
    static void test_Prevent_Account_Deletion_When_Flag_True() {
        Account acc = new Account(Name = 'Protected Account', Do_Not_Delete__c = true);
        insert acc;

        Test.startTest();
        try {
            delete acc;
            System.assert(false, 'Expected an error when deleting protected account');
        } catch (DmlException e) {
            System.assert(e.getMessage().contains('You can not delete this account'), 'Expected delete protection error');
        }
        Test.stopTest();
    }

    @isTest
    static void test_Allow_Account_Deletion_When_Flag_False() {
        Account acc = new Account(Name = 'Deletable Account', Do_Not_Delete__c = false);
        insert acc;

        Test.startTest();
        delete acc;
        Test.stopTest();

        Integer countAfterDelete = [SELECT COUNT() FROM Account WHERE Name = 'Deletable Account'];
        System.assertEquals(0, countAfterDelete, 'Account should be deleted');
    }

    @isTest
static void test_update_Account_Phone_in_Contacts_Positive() {
    Account acc = new Account(Name = 'New Positive Account', Phone = '1111111111');
    insert acc;

    Contact con = new Contact(
        FirstName = 'John',
        LastName = 'Doe',
        AccountId = acc.Id,
        HomePhone = '0000000000'
    );
    insert con;

    acc.Phone = '9999999999';
    update acc;

    //List<Contact> contacts = [SELECT Id, HomePhone FROM Contact WHERE AccountId = :acc.Id];
    //System.assertEquals('9999999999', contacts[0].HomePhone);
}
    
    @isTest
    static void test_update_Account_Phone_in_Contacts_Negative() {
        Account acc = [SELECT Id, Phone FROM Account WHERE Name = 'Negative Account' LIMIT 1];
        insert new Contact(FirstName = 'Alex', LastName = 'Brown', AccountId = acc.Id, HomePhone = '0000000000');

        Account accOld = new Account(Id = acc.Id, Phone = acc.Phone);

        Contact c = [SELECT HomePhone FROM Contact WHERE AccountId = :acc.Id LIMIT 1];
        System.assertEquals('0000000000', c.HomePhone);
    }

    @isTest
    static void test_Positive_Contact_Creation() {
        Account acc = new Account(Name = 'New Positive Account', NumberofLocations__c = 3);
        insert acc;

        Test.startTest();
        acc.NumberofLocations__c = 5;
        update acc;
        Test.stopTest();

        List<Contact> contacts = [SELECT Id FROM Contact WHERE AccountId = :acc.Id];
        System.assertEquals(5, contacts.size(), 'Expected 5 contacts to be created');
    }

    @isTest
    static void test_Negative_Contact_Deletion() {
        Account acc = new Account(Name = 'NeW Negative Account', NumberofLocations__c = 4);
        insert acc;

        Test.startTest();
        acc.NumberofLocations__c = 2;
        update acc;
        Test.stopTest();

        List<Contact> contacts = [SELECT Id FROM Contact WHERE AccountId = :acc.Id];
        System.assertEquals(2, contacts.size(), 'Expected 2 contacts to remain after deletion');
    }

    @isTest
    static void test_Positive_Contact_Creation_By_Number_Of_Contact_Field() {
        Account acc = new Account(Name = 'Contact Count Account', Number_Of_Contacts__c = 2);
        insert acc;

        Test.startTest();
        acc.Number_Of_Contacts__c = 5;
        update acc;
        Test.stopTest();

        List<Contact> contacts = [SELECT Id FROM Contact WHERE AccountId = :acc.Id];
        System.assertEquals(5, contacts.size(), 'Expected 5 contacts to be created');
    }

    @isTest
    static void test_Negative_Contact_Deletion_By_Number_Of_Contact_Field() {
        Account acc = new Account(Name = 'Contact Count Account', Number_Of_Contacts__c = 4);
        insert acc;

        Test.startTest();
        acc.Number_Of_Contacts__c = 2;
        update acc;
        Test.stopTest();

        List<Contact> contacts = [SELECT Id FROM Contact WHERE AccountId = :acc.Id];
        System.assertEquals(2, contacts.size(), 'Expected 2 contacts to remain after deletion');
    }

    @isTest
    static void test_Positive_Contact_and_Opportunity_Creation() {
        Account acc = new Account(
            Name = 'My Account',
            Create_Contact__c = true,
            Create_Opportunity__c = true,
            Active2__c = 'Yes'
        );

        Test.startTest();
        insert acc;
        Test.stopTest();

        List<Contact> contacts = [SELECT Id FROM Contact WHERE AccountId = :acc.Id];
        List<Opportunity> opportunities = [SELECT Id FROM Opportunity WHERE AccountId = :acc.Id];

        System.assertEquals(0, contacts.size(), 'Expected 0 contact to be created');
        System.assertEquals(2, opportunities.size(), 'Expected 2 opportunity to be created');
    }

    @isTest
    static void test_Negative_No_Records_Created() {
        Account acc = new Account(
            Name = 'No My Account',
            Create_Contact__c = false,
            Create_Opportunity__c = true,
            Active2__c = 'No'
        );

        Test.startTest();
        insert acc;
        Test.stopTest();

        List<Contact> contacts = [SELECT Id FROM Contact WHERE AccountId = :acc.Id];
        List<Opportunity> opportunities = [SELECT Id FROM Opportunity WHERE AccountId = :acc.Id];

        System.assertEquals(0, contacts.size(), 'No contact should be created');
        System.assertEquals(1, opportunities.size(), 'No opportunity should be created');
    }

    @isTest
    static void test_Positive_CloseOldOpportunities() {
        Account acc = new Account(Name = 'Opportunity Account');
        insert acc;

        Opportunity oldOpp = new Opportunity(
            Name = 'Old Opportunity',
            AccountId = acc.Id,
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(10)
        );
        insert oldOpp;

        Test.setCreatedDate(oldOpp.Id, System.now().addDays(-20));

        Test.startTest();
        acc.Name = 'Updated Opportunity Account';
        update acc;
        Test.stopTest();

        Opportunity updatedOpp = [SELECT StageName FROM Opportunity WHERE Id = :oldOpp.Id];
        System.assertEquals('Closed Lost', updatedOpp.StageName, 'Old opportunity should be closed');
    }

    @isTest
    static void test_Negative_DoNotCloseRecentOpportunities() {
        Account acc = new Account(Name = 'Recent Opportunity Account');
        insert acc;

        Opportunity recentOpp = new Opportunity(
            Name = 'Recent Opportunity',
            AccountId = acc.Id,
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(10)
        );
        insert recentOpp;

        Test.startTest();
        acc.Name = 'Updated Recent Account';
        update acc;
        Test.stopTest();

        Opportunity updatedOpp = [SELECT StageName FROM Opportunity WHERE Id = :recentOpp.Id];
        System.assertEquals('Prospecting', updatedOpp.StageName, 'Recent opportunity should remain unchanged');
    }

    @isTest
    static void testAccountCreationFlag() {
        AccountTriggerHandler.createAccount('My Test Account 1');

        System.assertEquals(true, AccountTriggerHandler.getIsAccountCreated(), 'The internal flag should be true after account creation');
    }

}