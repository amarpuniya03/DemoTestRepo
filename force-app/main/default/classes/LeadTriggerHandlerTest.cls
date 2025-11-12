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
public class LeadTriggerHandlerTest {

    @TestSetup
    static void setupData() {
        Lead existingLead = new Lead(
            FirstName = 'Existing',
            LastName = 'Lead',
            Company = 'TestCorp',
            Email = 'duplicate@test.com'
        );
        insert existingLead;
        System.debug('Existing Lead : '+existingLead);
    }

    @isTest
    static  void testUniqueEmail_Positive() {
        System.debug('Positive Start');
        Lead newLead = new Lead(
            FirstName = 'Fresh',
            LastName = 'Lead',
            Company = 'FreshCorp',
            Email = 'unique@test.com'
        );

        Test.startTest();
        try {
            insert newLead;
            System.debug('newLead '+newLead);
            System.assert(true, 'Lead with unique email should be inserted');
        } catch (Exception e) {
            System.assert(false, 'Unexpected error for unique email: ' + e.getMessage());
        }
        Test.stopTest();
        System.debug('Positive passed');
    }

    @isTest
    static void testDuplicateEmail_Negative() {
        System.debug('Negative Start : ');
        Lead dupLead = new Lead(
            FirstName = 'Dup',
            LastName = 'Lead',
            Company = 'TestCorp',
            Email = 'duplicate@test.com'
        );

        Test.startTest();
        try {
            insert dupLead;
            System.assert(false, 'Expected duplicate email error, but none occurred.');
        } catch (DmlException e) {
            System.assert(e.getMessage().contains('A lead or contact already of this email'), 'Expected duplicate email error.');
        }
        Test.stopTest();
    }
}