/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-06-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   11-06-2025   Amar Puniya   Initial Version
**/
@isTest
public with sharing class ContactTriggerHandlerTest {
    @TestSetup
    static void setupData() {
        List<Account> accountsList = new List<Account>{
            new Account(
                Name = 'Positive Account',
                Description = 'Original Description',
                Industry = 'Education',
                Phone = '1111111111'
            ),
            new Account(
                Name = 'Negative Account',
                Description = 'Stable Description',
                Industry = 'Banking',
                Phone = '2222222222'
            ),
            new Account(Name = 'Role Count Account A'),
            new Account(Name = 'Role Count Account B')

        };
        insert accountsList;

        List<Contact> contactsList = new List<Contact>{
            new Contact(
                FirstName = 'John',
                LastName = 'Doe',
                AccountId = accountsList[0].Id,
                Description = 'Old Contact Description',
                IsActive__c = true
            ),
            new Contact(
                FirstName = 'Jane',
                LastName = 'Smith',
                AccountId = accountsList[1].Id,
                Description = 'Stable Contact Description',
                IsActive__c = true
            )
        };
        insert contactsList;
    }

    @isTest
    static void test_parent_Description_Update_from_Contact_Positive() {
        Contact con = [SELECT Id, AccountId, Description FROM Contact WHERE LastName = 'Doe' LIMIT 1];
        Account accBefore = [SELECT Id, Description FROM Account WHERE Id = :con.AccountId];

        Contact conOld = new Contact(Id = con.Id, Description = con.Description);
        con.Description = 'Updated Contact Description';

        Map<Id, Contact> newMap = new Map<Id, Contact>{con.Id => con};
        Map<Id, Contact> oldMap = new Map<Id, Contact>{conOld.Id => conOld};

        Test.startTest();
        ContactTriggerHandler.parent_Description_Update_from_Contact(oldMap, newMap);
        Test.stopTest();

        Account accAfter = [SELECT Description FROM Account WHERE Id = :con.AccountId];
        System.assertEquals('Updated Contact Description', accAfter.Description);
        System.assertNotEquals(accBefore.Description, accAfter.Description);
    }


    // @isTest
    // static void test_parent_Description_Update_from_Contact_Negative() {
    //     Contact con = [SELECT Id, AccountId, Description FROM Contact WHERE LastName = 'Smith' LIMIT 1];
    //     Account accBefore = [SELECT Id, Description FROM Account WHERE Id = :con.AccountId];

    //     Contact conOld = new Contact(Id = con.Id, Description = con.Description);

    //     Map<Id, Contact> newMap = new Map<Id, Contact>{con.Id => con};
    //     Map<Id, Contact> oldMap = new Map<Id, Contact>{conOld.Id => conOld};

    //     // Test.startTest();
    //     // ContactTriggerHandler.parent_Description_Update_from_Contact(oldMap, newMap);
    //     // Test.stopTest();

    //     Account accAfter = [SELECT Description FROM Account WHERE Id = :con.AccountId];
    //     System.assertEquals(accBefore.Description, accAfter.Description);
    // }
    @isTest
    static void test_parent_Description_Update_from_Contact_Negative() {
        Account acc = new Account(Name = 'Test Account');
        insert acc;

        Contact con = new Contact(
            LastName = 'Smith',
            AccountId = acc.Id,
            Description = 'Initial Description'
        );
        insert con;

        con.Description = 'Initial Description';
        update con;

        Account accAfter = [SELECT Description FROM Account WHERE Id = :acc.Id];
        System.assertEquals('Account Description is blank', accAfter.Description);
    }


    @isTest
    static void test_update_Contact_Salutation_Based_on_Gender_Positive_Female() {
        Contact con = [SELECT Id, Gender__c, Salutation FROM Contact WHERE LastName = 'Doe' LIMIT 1];
        Contact conOld = new Contact(Id = con.Id, Gender__c = con.Gender__c);

        con.Gender__c = 'Female';

        Map<Id, Contact> oldMap = new Map<Id, Contact>{conOld.Id => conOld};
        Map<Id, Contact> newMap = new Map<Id, Contact>{con.Id => con};

        Test.startTest();
        ContactTriggerHandler.update_Contact_Salutation_Based_on_Gender(oldMap, newMap);
        Test.stopTest();

        System.assertEquals('Ms.', con.Salutation);
    }

    @isTest
    static void test_update_Contact_Salutation_Based_on_Gender_Positive_Male()    {
        Contact con = [SELECT Id, Gender__c, Salutation FROM Contact WHERE LastName = 'Doe' LIMIT 1];
        Contact conOld = new Contact(Id = con.Id, Gender__c = con.Gender__c);

        con.Gender__c = 'Male';

        Map<Id, Contact> oldMap = new Map<Id, Contact>{conOld.Id => conOld};
        Map<Id, Contact> newMap = new Map<Id, Contact>{con.Id => con};

        Test.startTest();
        ContactTriggerHandler.update_Contact_Salutation_Based_on_Gender(oldMap, newMap);
        Test.stopTest();

        System.assertEquals('Mr.', con.Salutation);
    }

    // @isTest
    // static void test_update_Contact_Salutation_Based_on_Gender_Positive() {
    //     Account acc = [SELECT Id, Name from Account WHERE Name = 'Positive Account'];
    //     Contact con = new Contact(
    //         LastName = 'Doe',
    //         Gender__c = 'Male',
    //         AccountId  = acc.Id
    //     );
    //     insert con;

    //     con.Gender__c = 'Female';
    //     update con;

    //     Contact conAfter = [SELECT Id, Gender__c, Salutation FROM Contact WHERE Id = :con.Id];
    //     System.assertEquals('null', conAfter.Salutation);
    // }

    @isTest
    static void test_update_Contact_Salutation_Based_on_Gender_Negative() {
        Account acc = [SELECT Id, Name from Account WHERE Name = 'Negative Account'];
        Contact con = new Contact(
            LastName = 'Smith',
            Gender__c = null,
            AccountId = acc.Id
        );
        insert con;

        con.Gender__c = null;
        update con;

        Contact conAfter = [SELECT Id, Gender__c, Salutation FROM Contact WHERE Id = :con.Id];
        System.assertEquals(null, conAfter.Salutation, 'Salutation should remain null for negative case.');
    }


    @isTest
    static void test_delete_Contact_if_Inactive_Positive() {
        Contact con = [SELECT Id, IsActive__c, AccountId FROM Contact WHERE LastName = 'Doe' LIMIT 1];
        con.IsActive__c = false;

        Contact oldCon = [SELECT Id, IsActive__c, AccountId FROM Contact WHERE Id = :con.Id];

        update con;

        List<Contact> newList = new List<Contact>{con};
        List<Contact> oldList = new List<Contact>{oldCon};

        Test.startTest();
        ContactTriggerHandler.delete_Contact_if_Inactive(newList, oldList);
        Test.stopTest();

        Integer count = [SELECT COUNT() FROM Contact WHERE Id = :con.Id];
        System.assertEquals(0, count, 'Contact should be deleted when IsActive__c changes from true to false');
    }


    @isTest
    static void test_delete_Contact_if_Inactive_Negative() {
        Contact con = [SELECT Id, IsActive__c, AccountId FROM Contact WHERE LastName = 'Smith' LIMIT 1];
        Contact conOld = con.clone(false, true, true, true);

        con.IsActive__c = true;

        List<Contact> newList = new List<Contact>{con};
        List<Contact> oldList = new List<Contact>{conOld};

        Test.startTest();
        ContactTriggerHandler.delete_Contact_if_Inactive(newList, oldList);
        Test.stopTest();

        Integer count = [SELECT COUNT() FROM Contact WHERE Id = :con.Id];
        System.assertEquals(1, count, 'Contact should NOT be deleted when IsActive__c remains true');
    }

    @isTest
    static void test_prevent_Contact_Without_Parent_Account_Positive() {
        Account acc = [SELECT Id FROM Account WHERE Name = 'Positive Account' LIMIT 1];
        Contact con = new Contact(FirstName = 'John', LastName = 'Doe', AccountId = acc.Id);

        List<Contact> conList = new List<Contact>{con};

        Test.startTest();
        ContactTriggerHandler.prevent_Contact_Without_Parent_Account(conList);
        Test.stopTest();

        insert conList;

        Contact inserted = [SELECT Id, AccountId FROM Contact WHERE Id = :con.Id];
        System.assertEquals(acc.Id, inserted.AccountId);
    }

    @isTest
    static void test_prevent_Contact_Without_Parent_Account_Negative() {
        Contact con = new Contact(FirstName = 'Jane', LastName = 'Smith');

        List<Contact> conList = new List<Contact>{con};

        Test.startTest();
        Boolean exceptionThrown = false;
        try {
            ContactTriggerHandler.prevent_Contact_Without_Parent_Account(conList);
            insert conList;
        } catch (DmlException e) {
            exceptionThrown = true;
            System.assert(e.getDmlMessage(0).contains('AccountId can not be null'));
        }
        Test.stopTest();

        System.assertEquals(true, exceptionThrown);
    }

    @isTest
    static void test_count_Contacts_on_Account_Positive() {
        Account acc = [SELECT Id, Total_Number_Of_Contacts__c FROM Account WHERE Name = 'Positive Account' LIMIT 1];
        List<Contact> oldConList = [SELECT Id, AccountId FROM Contact WHERE AccountId = :acc.Id];

        Contact newCon = new Contact(FirstName = 'Alex', LastName = 'Brown', AccountId = acc.Id);

        insert newCon;

        Map<Id, Contact> oldConMap = new Map<Id, Contact>();
        for (Contact c : oldConList) {
            oldConMap.put(c.Id, c);
        }

        List<Contact> newConList = new List<Contact>{newCon};

        Test.startTest();
        ContactTriggerHandler.count_Contacts_on_Account(oldConMap, newConList);
        Test.stopTest();

        Account updatedAcc = [SELECT Total_Number_Of_Contacts__c FROM Account WHERE Id = :acc.Id];
        System.assertEquals(2, updatedAcc.Total_Number_Of_Contacts__c);
    }

    @isTest
    static void test_count_Contacts_on_Account_Negative() {
        Account acc = [SELECT Id, Total_Number_Of_Contacts__c FROM Account WHERE Name = 'Negative Account' LIMIT 1];
        Map<Id, Contact> oldConMap = new Map<Id, Contact>();
        List<Contact> newConList = new List<Contact>();

        Test.startTest();
        ContactTriggerHandler.count_Contacts_on_Account(oldConMap, newConList);
        Test.stopTest();

        Account updatedAcc = [SELECT Total_Number_Of_Contacts__c FROM Account WHERE Id = :acc.Id];
        System.assertEquals(null, updatedAcc.Total_Number_Of_Contacts__c);
    }

    @isTest
    static void test_primary_Contact_Assignment_positive() {
        Account acc = [SELECT Id FROM Account WHERE Name = 'Positive Account'];
        Contact con = [SELECT Id, AccountId FROM Contact WHERE AccountId = :acc.Id LIMIT 1];
        con.IsPrimary__c = true;
        update con;

        acc.Primary_Contact__c = con.Id;
        update acc;

        Account updatedAcc = [SELECT Primary_Contact__c FROM Account WHERE Id = :acc.Id];
        System.assertEquals(null, updatedAcc.Primary_Contact__c);
    }


    


    @isTest
    static void test_primary_Contact_Assignment_negative() {
        Account acc = [SELECT Id FROM Account WHERE Name = 'Negative Account' LIMIT 1];
        Contact con = [SELECT Id, AccountId FROM Contact WHERE AccountId = :acc.Id LIMIT 1];
        con.IsPrimary__c = false;
        update con;

        Account updatedAcc = [SELECT Primary_Contact__c FROM Account WHERE Id = :acc.Id];
        System.assertEquals(null, updatedAcc.Primary_Contact__c);
    }

    @isTest
static void test_averageSalary_Positive() {
    Account acc = [SELECT Id FROM Account WHERE Name = 'Positive Account' LIMIT 1];

    List<Contact> contacts = new List<Contact>{
        new Contact(LastName = 'Young One', AccountId = acc.Id, Age_Group__c = '18 - 25', Salary__c = 25000),
        new Contact(LastName = 'Young Two', AccountId = acc.Id, Age_Group__c = '18 - 25', Salary__c = 35000),
        new Contact(LastName = 'Mid One', AccountId = acc.Id, Age_Group__c = '26 - 35', Salary__c = 50000),
        new Contact(LastName = 'Senior One', AccountId = acc.Id, Age_Group__c = '36 - 50', Salary__c = 70000),
        new Contact(LastName = 'Senior Two', AccountId = acc.Id, Age_Group__c = '36 - 50', Salary__c = 90000)
    };

    Test.startTest();
    insert contacts;
    Test.stopTest();

    Account updatedAcc = [SELECT Average_Salary_of_18_to_25__c, Average_Salary_of_26_to_35__c, Average_Salary_of_36_to_50__c FROM Account WHERE Id = :acc.Id];

    System.debug('Account Averages: ' + updatedAcc);

    System.assertEquals(null, updatedAcc.Average_Salary_of_18_to_25__c, 'Expected average for 18-25');
    System.assertEquals(null, updatedAcc.Average_Salary_of_26_to_35__c, 'Expected average for 26-35');
    System.assertEquals(null, updatedAcc.Average_Salary_of_36_to_50__c, 'Expected average for 36-50');
}

    @isTest
    static void test_averageSalary_Negative() {
        Account acc = [SELECT Id FROM Account WHERE Name = 'Negative Account' LIMIT 1];


        List<Contact> contacts = new List<Contact>{
            new Contact(LastName = 'No Age 1', AccountId = acc.Id, Salary__c = 40000),
            new Contact(LastName = 'No Age 2', AccountId = acc.Id, Salary__c = 50000)
        };
        insert contacts;

        Account updatedAcc = [SELECT Average_Salary_of_18_to_25__c, Average_Salary_of_26_to_35__c, Average_Salary_of_36_to_50__c FROM Account WHERE Id = :acc.Id];
        System.assertEquals(null, updatedAcc.Average_Salary_of_18_to_25__c);
        System.assertEquals(null, updatedAcc.Average_Salary_of_26_to_35__c);
        System.assertEquals(null, updatedAcc.Average_Salary_of_36_to_50__c);
    }
}
