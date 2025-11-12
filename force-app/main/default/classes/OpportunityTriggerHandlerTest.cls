/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-06-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   11-05-2025   Amar Puniya   Initial Version
**/
@isTest
public with sharing class OpportunityTriggerHandlerTest {
    
    @TestSetup
    static void setupData() {
        Account acc = new Account(Name = 'Opportunity Account');
        insert acc;
    }

    @isTest
    static void test_opportunity_Description_Update_on_Amount_positive() {
        Account acc = [SELECT Id FROM Account WHERE Name = 'Opportunity Account' LIMIT 1];

        Opportunity opp = new Opportunity(
            Name = 'High Value Deal',
            AccountId = acc.Id,
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(15),
            Amount = 150000
        );
        insert opp;

        Opportunity updatedOpp = [SELECT Description FROM Opportunity WHERE Id = :opp.Id];
        System.assertEquals('Open', updatedOpp.Description);
    }

    @isTest
    static void test_opportunity_Description_Update_on_Amount_negative() {
        Account acc = [SELECT Id FROM Account WHERE Name = 'Opportunity Account' LIMIT 1];

        Opportunity opp = new Opportunity(
            Name = 'Low Value Deal',
            AccountId = acc.Id,
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(15),
            Amount = 50000
        );
        insert opp;

        Opportunity updatedOpp = [SELECT Description FROM Opportunity WHERE Id = :opp.Id];
        System.assertEquals('Open', updatedOpp.Description);
    }

    @isTest
    static void test_recent_Opportunity_Amount_on_Account_positive() {
        Account acc = [SELECT Id FROM Account WHERE Name = 'Opportunity Account' LIMIT 1];

        Opportunity opp = new Opportunity(
            Name = 'Qualified Deal',
            AccountId = acc.Id,
            StageName = 'Qualification',
            CloseDate = Date.today().addDays(10),
            Amount = 75000
        );
        insert opp;

        Account updatedAcc = [SELECT Recent_Opportunity_Amount__c FROM Account WHERE Id = :acc.Id];
        System.assertEquals(75000, updatedAcc.Recent_Opportunity_Amount__c);
    }

    @isTest
    static void test_recent_Opportunity_Amount_on_Account_negative() {
        Opportunity opp = new Opportunity(
            Name = 'No Account Deal',
            StageName = 'Qualification',
            CloseDate = Date.today().addDays(10),
            Amount = 50000
        );
        insert opp;

        List<Account> accList = [SELECT Recent_Opportunity_Amount__c FROM Account WHERE Name = 'Opportunity Account'];
        System.assertEquals(null, accList[0].Recent_Opportunity_Amount__c);
    }

    @isTest
    static void test_update_Opportunity_Description_by_Stage_positive() {
        Account acc = [SELECT Id FROM Account WHERE Name = 'Opportunity Account' LIMIT 1];

        Opportunity opp = new Opportunity(
            Name = 'Won Deal',
            AccountId = acc.Id,
            StageName = 'Closed Won',
            CloseDate = Date.today().addDays(10),
            Amount = 10000
        );
        insert opp;

        Opportunity updatedOpp = [SELECT Description FROM Opportunity WHERE Id = :opp.Id];
        System.assertEquals('Closed Won', updatedOpp.Description);
    }

    @isTest
    static void test_update_Opportunity_Description_by_Stage_negative() {
        Account acc = [SELECT Id FROM Account WHERE Name = 'Opportunity Account' LIMIT 1];

        Opportunity opp = new Opportunity(
            Name = 'Unknown Stage Deal',
            AccountId = acc.Id,
            StageName = 'Negotiation',
            CloseDate = Date.today().addDays(10),
            Amount = 10000
        );
        insert opp;

        Opportunity updatedOpp = [SELECT Description FROM Opportunity WHERE Id = :opp.Id];
        System.assertEquals('Open', updatedOpp.Description);
    }

    @isTest
    static void test_total_Opportunities_Sum_positive() {
        Account acc = [SELECT Id FROM Account WHERE Name = 'Opportunity Account' LIMIT 1];

        List<Opportunity> oppList = new List<Opportunity>{
            new Opportunity(Name = 'Deal A', AccountId = acc.Id, StageName = 'Prospecting', CloseDate = Date.today().addDays(10), Amount = 50000),
            new Opportunity(Name = 'Deal B', AccountId = acc.Id, StageName = 'Prospecting', CloseDate = Date.today().addDays(15), Amount = 75000)
        };
        insert oppList;

        Account updatedAcc = [SELECT Total_Opportunities_Amount__c FROM Account WHERE Id = :acc.Id];
        System.assertEquals(125000, updatedAcc.Total_Opportunities_Amount__c);
    }

    @isTest
    static void test_total_Opportunities_Sum_negative() {
        Opportunity opp = new Opportunity(Name = 'No Account Deal', StageName = 'Prospecting', CloseDate = Date.today().addDays(10), Amount = 40000);
        insert opp;

        List<Account> accList = [SELECT Total_Opportunities_Amount__c FROM Account WHERE Name = 'Opportunity Account'];
        System.assertEquals(null, accList[0].Total_Opportunities_Amount__c);
    }

    @isTest
    static void test_allow_Only_One_Opportunity_per_Account_per_Day_positive() {
        Account acc = [SELECT Id FROM Account WHERE Name = 'Opportunity Account' LIMIT 1];

        Opportunity opp = new Opportunity(
            Name = 'First Deal',
            AccountId = acc.Id,
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(5),
            Amount = 50000
        );

        Test.startTest();
        insert opp;
        Test.stopTest();

        Opportunity insertedOpp = [SELECT Id FROM Opportunity WHERE Id = :opp.Id];
        System.assertNotEquals(null, insertedOpp.Id);
    }

    @isTest
    static void test_allow_Only_One_Opportunity_per_Account_per_Day_negative() {
        Account acc = [SELECT Id FROM Account WHERE Name = 'Opportunity Account' LIMIT 1];

        Opportunity opp1 = new Opportunity(
            Name = 'Morning Deal',
            AccountId = acc.Id,
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(5),
            Amount = 30000
        );

        insert opp1;

        Opportunity opp2 = new Opportunity(
            Name = 'Evening Deal',
            AccountId = acc.Id,
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(5),
            Amount = 40000
        );

        Test.startTest();
        try {
            insert opp2;
            System.assert(false, 'Second opportunity should not be allowed');
        } catch (DmlException e) {
            System.assert(e.getMessage().contains('You can only create one Opportunity per Account per day.'));
        }
        Test.stopTest();
    }

}
