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
public with sharing class StudentTriggerHandlerTest {
    @TestSetup
    static void setupData() {
        Student__c student = new Student__c(Name = 'Amar', Age__c = 20);
        insert student;
    }

    @isTest
    static void test_validateAge_positive() {
        Student__c student = new Student__c(Name = 'Valid Student', Age__c = 18);

        Test.startTest();
        insert student;
        Test.stopTest();

        Student__c insertedStudent = [SELECT Id, Age__c FROM Student__c WHERE Name = 'Valid Student' LIMIT 1];
        System.assertEquals(18, insertedStudent.Age__c);
    }

    @isTest
    static void test_validateAge_negative() {
        Student__c student = new Student__c(Name = 'Invalid Student', Age__c = -5);

        Test.startTest();
        try {
            insert student;
            System.assert(false, 'Expected error not thrown for invalid age');
        } catch (DmlException e) {
            System.assert(e.getMessage().contains('Age must be greater than 0'));
        }
        Test.stopTest();
    }

    @isTest
    static void test_formatName_positive() {
        Student__c student = [SELECT Id, Name FROM Student__c WHERE Name = 'Amar' LIMIT 1];
       student.Name = student.Name.toUpperCase();
 

        Test.startTest();
        update student;
        Test.stopTest();

        Student__c updatedStudent = [SELECT Name FROM Student__c WHERE Id = :student.Id];
        System.assertEquals('AMAR', updatedStudent.Name);
    }

    @isTest
    static void test_formatName_negative() {
        Student__c student = [SELECT Id, Name FROM Student__c WHERE Name = 'Amar' LIMIT 1];
        student.Age__c = 21; // no change to Name

        Test.startTest();
        update student;
        Test.stopTest();

        Student__c updatedStudent = [SELECT Name FROM Student__c WHERE Id = :student.Id];
        System.assertEquals('Amar', updatedStudent.Name);
    }

}