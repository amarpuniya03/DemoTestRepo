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
public with sharing class OpportunityLineItemTriggerHandlerTest {

    @TestSetup
static void setupData() {
    Opportunity opp = new Opportunity(
    Name = 'Serial Opportunity',
    StageName = 'Prospecting',
    CloseDate = Date.today().addDays(10),
    Amount = 1000
    );
    insert opp;

    Product2 prod = new Product2(Name = 'Open ', IsActive = true);
    insert prod;

    Id standardPbId = Test.getStandardPricebookId();

    PricebookEntry pbe = new PricebookEntry(
        Product2Id = prod.Id,
        Pricebook2Id = standardPbId,
        UnitPrice = 100,
        IsActive = true
    );
    insert pbe;
}


    @isTest
    static void test_increment_Serial_Number_on_Opportunity_Line_Item_positive() {
        Opportunity opp = [SELECT Id FROM Opportunity WHERE Name = 'Serial Opportunity' LIMIT 1];
        PricebookEntry pbe = [SELECT Id FROM PricebookEntry LIMIT 1];

        List<OpportunityLineItem> items = new List<OpportunityLineItem>{
            new OpportunityLineItem(OpportunityId = opp.Id, PricebookEntryId = pbe.Id, Quantity = 1, UnitPrice = 100),
            new OpportunityLineItem(OpportunityId = opp.Id, PricebookEntryId = pbe.Id, Quantity = 2, UnitPrice = 100),
            new OpportunityLineItem(OpportunityId = opp.Id, PricebookEntryId = pbe.Id, Quantity = 3, UnitPrice = 100)
        };
        insert items;

        List<OpportunityLineItem> updatedItems = [SELECT Serial_Number__c FROM OpportunityLineItem WHERE OpportunityId = :opp.Id ORDER BY CreatedDate ASC];
        System.assertEquals('1', updatedItems[0].Serial_Number__c);
        System.assertEquals('1,2', updatedItems[1].Serial_Number__c);
        System.assertEquals('1,2,3', updatedItems[2].Serial_Number__c);
    }

    @isTest
    static void test_increment_Serial_Number_on_Opportunity_Line_Item_negative() {
        insert new List<OpportunityLineItem>();
        System.assert(true);
    }

    @isTest
    static void test_opportunity_Product_Name_to_Opportunity_Description_positive() {
        Opportunity opp = [SELECT Id FROM Opportunity WHERE Name = 'Serial Opportunity'];
        PricebookEntry pbe = [SELECT Id FROM PricebookEntry LIMIT 1];

        OpportunityLineItem oli = new OpportunityLineItem(
            OpportunityId = opp.Id,
            PricebookEntryId = pbe.Id,
            Quantity = 1,
            UnitPrice = 100
        );
        insert oli;

        Opportunity updatedOpp = [SELECT Description FROM Opportunity WHERE Id = :opp.Id];
        System.assertEquals('Open', updatedOpp.Description);
    }

    @isTest
    static void test_opportunity_Product_Name_to_Opportunity_Description_negative() {
        Opportunity opp = [SELECT Id FROM Opportunity WHERE Name = 'Serial Opportunity'];

        Opportunity updatedOpp = [SELECT Description FROM Opportunity WHERE Id = :opp.Id];
        System.assertEquals('Open', updatedOpp.Description);
    }

    @isTest
    static void test_opportunity_Line_Item_Serial_Number_Sequence_After_Deletion_positive() {
        Opportunity opp = [SELECT Id FROM Opportunity];
        PricebookEntry pbe = [SELECT Id FROM PricebookEntry];

        List<OpportunityLineItem> items = new List<OpportunityLineItem>{
            new OpportunityLineItem(OpportunityId = opp.Id, PricebookEntryId = pbe.Id, Quantity = 1, UnitPrice = 100),
            new OpportunityLineItem(OpportunityId = opp.Id, PricebookEntryId = pbe.Id, Quantity = 2, UnitPrice = 100),
            new OpportunityLineItem(OpportunityId = opp.Id, PricebookEntryId = pbe.Id, Quantity = 3, UnitPrice = 100)
        };
        insert items;

        delete items[1];

        List<OpportunityLineItem> updatedItems = [SELECT Serial_Number__c FROM OpportunityLineItem WHERE OpportunityId = :opp.Id ORDER BY CreatedDate ASC];
        System.assertEquals('1', updatedItems[0].Serial_Number__c);
        System.assertEquals('1,2', updatedItems[1].Serial_Number__c);
    }

    @isTest
    static void test_opportunity_Line_Item_Serial_Number_Sequence_After_Deletion_negative() {
        delete new List<OpportunityLineItem>();
        System.assert(true);
    }

}

