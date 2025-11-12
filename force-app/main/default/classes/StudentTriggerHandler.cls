/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-05-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-23-2025   Amar Puniya   Initial Version
**/
public with sharing class StudentTriggerHandler {
    
    // Validate Age before insert
    public static void validateAge(List<Student__c> newStudents){
        for(Student__c s : newStudents){
            if(s.Age__c == null || s.Age__c <= 0){
                s.addError('Age must be greater than 0');
            }
        }
    }

    // Format Name to uppercase before update
    public static void formatName(List<Student__c> newStudents, Map<Id, Student__c> oldMap){
        for(Student__c s : newStudents){
            Student__c oldStudent = oldMap.get(s.Id);
            if(s.Name != oldStudent.Name){
                s.Name = s.Name.toUpperCase();
            }
        }
    }
    
}