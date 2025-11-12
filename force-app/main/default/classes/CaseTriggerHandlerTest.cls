/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-05-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   11-05-2025   Amar Puniya   Initial Version
**/
@isTest
public with sharing class CaseTriggerHandlerTest {
    
    @TestSetup
    static void setupData() {
        List<Account> accounts = new List<Account>{
            new Account(Name = 'Case Account A'),
            new Account(Name = 'Case Account B')
        };
        insert accounts;
    }

    @isTest
    static void test_update_Latest_Case_Number_on_Account_positive() {
        Account acc = [SELECT Id FROM Account WHERE Name = 'Case Account A' LIMIT 1];

        Case cs = new Case(
            AccountId = acc.Id,
            Origin = 'Phone',
            Status = 'New',
            Subject = 'Positive Case'
        );
        insert cs;

        Account updatedAcc = [SELECT Latest_Case_Number__c FROM Account WHERE Id = :acc.Id];
        System.assertEquals(cs.CaseNumber, updatedAcc.Latest_Case_Number__c);
    }

    @isTest
    static void test_update_Latest_Case_Number_on_Account_negative() {
        Case cs = new Case(
            Origin = 'Email',
            Status = 'New',
            Subject = 'Orphan Case'
        );
        insert cs;

        Account acc = [SELECT Latest_Case_Number__c FROM Account WHERE Name = 'Case Account B' LIMIT 1];
        System.assertEquals(null, acc.Latest_Case_Number__c);
    }

    @isTest
    static void test_update_Case_Counts_by_Status_on_Account_positive() {
        Account acc = [SELECT Id FROM Account WHERE Name = 'Case Account A' LIMIT 1];

        List<Case> cases = new List<Case>{
            new Case(AccountId = acc.Id, Status = 'New', Origin = 'Phone', Subject = 'Case 1'),
            new Case(AccountId = acc.Id, Status = 'Working', Origin = 'Email', Subject = 'Case 2'),
            new Case(AccountId = acc.Id, Status = 'Closed', Origin = 'Web', Subject = 'Case 3'),
            new Case(AccountId = acc.Id, Status = 'Escalated', Origin = 'Phone', Subject = 'Case 4'),
            new Case(AccountId = acc.Id, Status = 'New', Origin = 'Email', Subject = 'Case 5')
        };
        insert cases;

        Account updatedAcc = [SELECT New_Case_Count__c, Working_Case_Count__c, Closed_Case_Count__c, Escalated_Case_Count__c FROM Account WHERE Id = :acc.Id];
        System.assertEquals(2, updatedAcc.New_Case_Count__c);
        System.assertEquals(1, updatedAcc.Working_Case_Count__c);
        System.assertEquals(1, updatedAcc.Closed_Case_Count__c);
        System.assertEquals(1, updatedAcc.Escalated_Case_Count__c);
    }

    @isTest
    static void test_update_Case_Counts_by_Status_on_Account_negative() {
        Case cs = new Case(Status = 'New', Origin = 'Phone', Subject = 'Orphan Case');
        insert cs;

        Account acc = [SELECT New_Case_Count__c, Working_Case_Count__c, Closed_Case_Count__c, Escalated_Case_Count__c FROM Account WHERE Name = 'Status Account B' LIMIT 1];
        System.assertEquals(0, acc.New_Case_Count__c);
        System.assertEquals(0, acc.Working_Case_Count__c);
        System.assertEquals(0, acc.Closed_Case_Count__c);
        System.assertEquals(0, acc.Escalated_Case_Count__c);
    }

}
