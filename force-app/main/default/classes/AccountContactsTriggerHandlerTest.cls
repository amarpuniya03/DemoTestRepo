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
public class AccountContactsTriggerHandlerTest {

    @TestSetup
    static void setupData() {
        Account accNotAllow = new Account(Name = 'Not Allowed Account', Do_Not_Delete_Junc__c = true);
        Account accAllow = new Account(Name = 'Allowed Account', Do_Not_Delete_Junc__c = false);
        insert new List<Account>{accNotAllow, accAllow};

        Contact conNotAllow = new Contact(LastName = 'Not Allow Contact', Prevent_Deletion__c = true);
        Contact conAllow = new Contact(LastName = 'Allowed Contact', Prevent_Deletion__c = false);
        insert new List<Contact>{conNotAllow, conAllow};

        List<AccountContact__c> junctions = new List<AccountContact__c>{
            new AccountContact__c(Account_Name__c = accNotAllow.Id, Contact_Name__c = conAllow.Id),
            new AccountContact__c(Account_Name__c = accAllow.Id, Contact_Name__c = conNotAllow.Id),
            new AccountContact__c(Account_Name__c = accAllow.Id, Contact_Name__c = conAllow.Id)
        };
        insert junctions;
    }

    static List<AccountContact__c> getJunctions() {
        return [SELECT Id, Account_Name__c, Contact_Name__c FROM AccountContact__c];
    }

    @isTest
    static void testPreventDeletion_PositiveCases() {
        List<AccountContact__c> toDelete = getJunctions();
        List<Id> failedIds = new List<Id>();

        Test.startTest();
        for (AccountContact__c ac : toDelete) {
            try {
                delete ac;
            } catch (DmlException e) {
                failedIds.add(ac.Id);
            }
        }
        Test.stopTest();

        System.assertEquals(2, failedIds.size(), 'Two deletions should be blocked due to parent flags');
    }

    @isTest
    static void testPreventDeletion_NegativeCase() {
        List<AccountContact__c> toDelete = getJunctions();
        AccountContact__c safeRecord;

        for (AccountContact__c ac : toDelete) {
            Account acc = [SELECT Do_Not_Delete_Junc__c FROM Account WHERE Id = :ac.Account_Name__c];
            Contact con = [SELECT Prevent_Deletion__c FROM Contact WHERE Id = :ac.Contact_Name__c];
            if (!acc.Do_Not_Delete_Junc__c && !con.Prevent_Deletion__c) {
                safeRecord = ac;
                break;
            }
        }

        Test.startTest();
        delete safeRecord;
        Test.stopTest();

        Integer count = [SELECT COUNT() FROM AccountContact__c WHERE Id = :safeRecord.Id];
        System.assertEquals(0, count, 'Safe record should be deleted successfully');
    }
}