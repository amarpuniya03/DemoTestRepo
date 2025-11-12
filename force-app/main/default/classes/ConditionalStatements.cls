/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 10-13-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-13-2025   Amar Puniya   Initial Version
**/
public with sharing class ConditionalStatements {
    public void ifdemo() {
        Integer age = 18;
        if (age >= 18) {
            System.debug('You are eligible to vote');
        } 
    }

    public void ifelsedemo()    {
        Integer age = 17;
        if (age >= 18) {
            System.debug('You are eligible to vote');
        }
        else {
            System.debug('You are not eligible to vote');
        }
    }

    public void ifelseifelsedemo()  {
        Integer marks = 85;

        if (marks >= 90) {
            System.debug('Grade A');
        } else if (marks >= 75) {
            System.debug('Grade B');
        } else if (marks >= 60) {
            System.debug('Grade C');
        } else {
            System.debug('Fail');
        }   
    }

    public void switchcasedemo()    {
        String day = 'Monday';
        switch on day {
            when 'Monday' {
                System.debug('Start of the week');
            }
            when 'Friday' {
                System.debug('Weekend is near!');
            }
            when else {
                System.debug('Midweek grind!');
            }
        }
    }

    public void ternarydemo()   {
        Integer marks = 75;
        String result = (marks >= 40) ? 'Pass' : 'Fail';
        System.debug(result);
    }    

}