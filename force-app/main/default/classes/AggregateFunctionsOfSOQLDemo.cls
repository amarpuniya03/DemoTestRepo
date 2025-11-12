/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 10-28-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-18-2025   Amar Puniya   Initial Version
**/
public with sharing class AggregateFunctionsOfSOQLDemo {
    public static void countDemo1() {
    List<AggregateResult> result = [SELECT  COUNT(Id) totalContacts FROM Contact];

        for (AggregateResult ar : result) {
            System.debug('Total Contacts: ' + ar.get('totalContacts'));
        }
    }

    public static void demoOfCollections()  {     
        
        Map<Id,AggregateResult> result1 = new Map<Id,AggregateResult>();
        // for(AggregateResult ar : result) {
        //     System.debug('Id : '+ar.Id);
        // }
        Map<AggregateResult,String> result2 = new Map<AggregateResult, String>();

        Set<AggregateResult> setresult = new Set<AggregateResult>();
    }

    public static void countDemo2() {
    List<AggregateResult> result = [SELECT  AccountId, COUNT(Id) totalContacts FROM Contact GROUP BY AccountId];

        for (AggregateResult ar : result) {
            System.debug('Account Id : '+ar.get('AccountId'));
            System.debug('Total Contacts : ' + ar.get('totalContacts'));
        }
    }

    //For each Account, find how many Contacts are linked to it.
    public static void countDemo3() {
    List<AggregateResult> result = [SELECT  AccountId, Account.Name nameAcc, COUNT(Id) totalContacts FROM Contact GROUP BY AccountId, Account.Name];

        for (AggregateResult ar : result) {
            System.debug('Account Id : '+ar.get('AccountId'));
            System.debug('Account Name : '+ar.get('nameAcc'));
            System.debug('Total Contacts : ' + ar.get('totalContacts'));
        }
    }

    //Opportunities exist in each Stage.
    public static void countDemo4() {
        List<AggregateResult> result = [SELECT StageName, COUNT(Id) totalOpp FROM Opportunity GROUP BY StageName];

        for(AggregateResult ar : result)    {
            System.debug('Stage Name : '+ar.get('StageName'));
            System.debug('Total Opportunity : '+ar.get('totalOpp'));
        }
    }

    //Opportunities are “Closed Won” for each Owner.
    public static void countDemo5() {
        List<AggregateResult> result  = [SELECT OwnerId,  Count(Id) totalOpp FROM Opportunity WHERE StageName = 'Closed Won' GROUP BY OwnerId];

        for (AggregateResult ar : result) {
            System.debug('Owner Id : '+ar.get('OwnerId'));
            System.debug('Total Closed Won Opportunities : '+ar.get('totalOpp'));
        }
    }

    public static void countDemo6() {
        List<AggregateResult> result = [SELECT COUNT(Id) totalAcc FROM Account WHERE Id NOT IN (SELECT AccountId FROM Contact)];

        for(AggregateResult ar : result) {
            System.debug('Total Accounts without Contacts: ' + ar.get('totalAcc'));
        }
    }

    // average Amount of all Opportunities.
    public static void avgDemo()    {
    List<AggregateResult> result = [SELECT CampaignId, AVG(Amount) avgAmount FROM Opportunity GROUP BY CampaignId];

        for(AggregateResult ar : result)    {
            System.debug('Campaign Id : '+ar.get('CampaignId'));
            System.debug('Avg Amount : '+ar.get('avgAmount'));
        }
    }

    //Age__c of all Contacts (assume you have an Age field).
    public static void avgDemo1()   {
        List<AggregateResult> result = [SELECT AVG(Age__c) avgAge FROM Contact ];
        for(AggregateResult ar : result)    {
            System.debug('Average Age of Contacts : '+ar.get('avgAge'));
        }
    }

    //For each Account, calculate the average Opportunity Amount. 
    public static void avgDemo2()    {
        List<AggregateResult> result = [SELECT AccountId, Account.Name accName, AVG(Amount) avgAmount FROM Opportunity GROUP BY AccountId, Account.Name];

        for(AggregateResult ar : result)    {
            System.debug('Account Id : '+ar.get('AccountId'));
            System.debug('Account Name : '+ar.get('accName'));
            System.debug('Amount average : '+ar.get('avgAmount'));
        }
    }

    //Having AVG(Amount) > 10000 to get only big deals
    public static void avgDemo3()    {
        List<AggregateResult> result = [SELECT AccountId, Account.Name accName, AVG(Amount) avgAmount FROM Opportunity GROUP BY AccountId, Account.Name HAVING AVG(Amount) > 10000];

        for(AggregateResult ar : result)    {
            System.debug('Account Id : '+ar.get('AccountId'));
            System.debug('Account Name : '+ar.get('accName'));
            System.debug('Amount average : '+ar.get('avgAmount'));
        }
    }

    //Find average Opportunity Amount for each Stage.
    public static void avgDemo4()   {
        List<AggregateResult> result = [SELECT StageName , AVG(Amount) avgAmount FROM Opportunity GROUP BY StageName ];
        
        for(AggregateResult ar : result)    {
            System.debug('Stage Name : '+ar.get('StageName'));
            System.debug('Average Amount : '+ar.get('avgAmount'));
        }
    }

    //Find the average number of days between CreatedDate and CloseDate for Opportunities.
    // public static void avgDemo5()    {
    //     List<AggregateResult> result = [SELECT AVG(CloseDate) avgDays FROM Opportunity]; //field CloseDate does not support aggregate operator AVG 

    // }

    //Earliest Opportunity Close Date
    public static void minDemo()    {
        List<AggregateResult> result = [SELECT MIN(CloseDate) earliestCloseDate FROM Opportunity];

        for (AggregateResult ar : result) {
            System.debug('Earliest Close Date : '+ar.get('earliestCloseDate'));
        }
    } 

    //Earliest Created Account: First Account created in your org
    public static void minDemo1()   {
        List<AggregateResult> result  = [SELECT MIN(CreatedDate) firstCreatedDate FROM Account ];
        
        for(AggregateResult ar : result)    {
            System.debug('First Account Created : '+ar.get('firstCreatedDate'));
        }
    }

    //Minimum Opportunity Amount per Stage
    public static void minDemo2()    {
        List<AggregateResult> result = [SELECT StageName, MIN(Amount) minAmount FROM Opportunity GROUP BY StageName];
        for(AggregateResult ar : result)    {
            System.debug('Stage Name : '+ar.get('StageName'));
            System.debug('Minimum Amount : '+ar.get('minAmount'));
        }
    }

    //Earliest Activity Date per Contact : ---- Incomplete And Doubt
    // public static void minDemo3()    {
    //     List<AggregateResult> result = [SELECT WhoId, MIN(ActivityDate) firstActivity FROM Task GROUP BY WhoId ];

    //     for(AggregateResult ar : result)    {
    //         System.debug('Contact Name : '+ar.get('WhoId'));
    //         System.debug('First Acitvity Date : '+ar.get('firstAcitvityDate'));
    //     }
    // } 

    //Minimum Number of Employees per Account
    public static void minDemo4()    {
        List<AggregateResult> result = [SELECT MIN(NumberOfEmployees) minEmployees FROM Account];

        for(AggregateResult ar : result)    {
            System.debug('Minimum Number of Employees : '+ar.get('minEmployees'));
        }
    }

    //Latest Opportunity Close Date
    public static void maxDemo()    {
        List<AggregateResult> result = [SELECT MAX(CloseDate) latestCloseDate FROM Opportunity];
        for(AggregateResult ar : result)    {
            System.debug('Latest Opportunity Close Date : '+ar.get('latestCloseDate'));
        }    
    }

    //Most recently created account
    public static void maxDemo1()  {
        List<AggregateResult> result = [SELECT MAX(CreatedDate) latesteCreateAccount FROM Account];
        for(AggregateResult ar : result)    {
            System.debug('Latest Created Account : '+ar.get('latesteCreateAccount'));
        }
    }

    //Maximum Opportunity Amount per Stage
    public static void maxDemo2()   {
        List<AggregateResult> result = [SELECT StageName, MAX(Amount) maxAmount FROM Opportunity GROUP BY StageName];

        for(AggregateResult ar : result)    {
            System.debug('Stage Name : '+ar.get('StageName'));
            System.debug('Maximum Amount : '+ar.get('maxAmount'));
        }
    }

    //Account with Maximum Employees
    public static void maxDemo3()   {
        List<AggregateResult> result = [SELECT MAX(NumberOfEmployees) maxNoOFEmp FROM Account];

        for(AggregateResult ar : result)    {
            System.debug('Max Number of employees : '+ar.get('maxNoOfEmp'));
        }
    }

    //Total Opportunity Amount
    public static void sumDemo()    {
        List<AggregateResult> result = [SELECT SUM(Amount) totalAmount FROM Opportunity];

        for(AggregateResult ar : result)    {
            System.debug('Total Opportunity Amount : '+ar.get('totalAmount'));
        }
    }

    //Total Opportunity Amount per Account
    public static void sumDemo1()   {
        List<AggregateResult> result = [SELECT AccountId , Account.Name accName, SUM(Amount) totalAmount FROM Opportunity GROUP BY AccountId, Account.Name];

        for(AggregateResult ar : result)    {
            System.debug('Account Id : '+ar.get('AccountId'));
            System.debug('Account Name : '+ar.get('accName'));
            System.debug('Total Opportunity Amount : '+ar.get('totalAmount'));
        }
    }

    //Total Closed Won Opportunity Amount
    public static void sumDemo2()   {
        List<AggregateResult> result = [SELECT StageName, SUM(Amount) totalAmount FROM  Opportunity WHERE StageName = 'Closed Won' GROUP BY StageName];

        for(AggregateResult ar : result)    {
            System.debug('Total Amount of Closed Won Opportunity : '+ar.get('totalAmount'));
        }
    }

    //Total Amount per Stage
    public static void sumDemo3()   {
        List<AggregateResult> result = [SELECT StageName, SUM(Amount) totalAmount FROM  Opportunity GROUP BY StageName];

        for(AggregateResult ar : result)    {
            System.debug('Stage Name : '+ar.get('StageName'));
            System.debug('Total Amount of Opportunity : '+ar.get('totalAmount'));
        }
    }

    //Total Opportunity Amount per Owner
    public static void sumDemo4()   {
        List<AggregateResult> result = [SELECT OwnerId,  SUM(Amount) totalAmount FROM Opportunity GROUP BY OwnerId];

        for(AggregateResult ar : result)    {
            System.debug('Owner Id : '+ar.get('OwnerId'));
            System.debug('Total Opportunity Amount : '+ar.get('totalAmount'));
        }
    }  
    
    //COUNT(DISTINCT)
    public static void countDistinctDemo()  {
        List<AggregateResult> result = [SELECT COUNT_DISTINCT(AccountId) uniqAccounts FROM Opportunity];

        for(AggregateResult ar : result)    {
            System.debug('Total Unique Accounts : '+ar.get('uniqAccounts'));
        }
    } 

    //COUNT(DISTINCT) WHERE StageName is Closed Won
    public static void countDistinctDemo1()  {
        List<AggregateResult> result = [SELECT COUNT_DISTINCT(AccountId) uniqAccounts FROM Opportunity WHERE StageName = 'Closed Won'];

        for(AggregateResult ar : result)    {
            System.debug('Total Unique Accounts : '+ar.get('uniqAccounts'));
        }
    } 

    //Unique Accounts by Stage
    public static void countDistinctDemo2() {
        List<AggregateResult> result = [SELECT StageName, COUNT_DISTINCT(AccountId) uniqAccounts FROM Opportunity GROUP BY StageName];

        for(AggregateResult ar : result)    {
            System.debug('Stage Name : '+ar.get('StageName'));
            System.debug('Total Unique Accounts : '+ar.get('uniqAccounts'));
        }
    }

    //Unique Accounts per Owner
    public static void countDistinctDemo3() {
        List<AggregateResult> result = [SELECT OwnerId, COUNT_DISTINCT(AccountId) uniqAccounts FROM Opportunity GROUP BY OwnerId];

        for(AggregateResult ar : result)    {
            System.debug('Onwer Id : '+ar.get('OwnerId'));
            System.debug('Total Unique Account per Owner : '+ar.get('uniqAccounts'));
        }
    }

    //Count distinct Owners who created Opportunities
    public static void countDistinctDemo4() {
        List<AggregateResult> result = [SELECT COUNT_DISTINCT(OwnerId) uniqOwners FROM Opportunity];

        for(AggregateResult ar : result)    {
            System.debug('Unique Owners : '+ar.get('uniqOwners'));
        }
    }

    //Count distinct Contacts linked to Accounts
    public static void countDistinctDemo5() {
        List<AggregateResult> result = [SELECT COUNT_DISTINCT(AccountId) uniqAccounts FROM Contact];

        for(AggregateResult ar : result)    {
            System.debug('Uniq Contacts : '+ar.get('uniqAccounts'));
        }
    }

    //Count distinct Stages used in Opportunities
    public static void countDistinctDemo6() {
        List<AggregateResult> result = [SELECT COUNT_DISTINCT(StageName) uniqStages FROM Opportunity];

        for(AggregateResult ar : result)    {

            System.debug('Total Unique Stages : '+ar.get('uniqStages'));
        }
    }

    //Count case based on Status
    public static void count_Case_Based_on_Status() {
        List<AggregateResult> results = [SELECT AccountId, Status, Count(Id) totalCaseByStatus FROM Case GROUP BY AccountId, Status];

        for (AggregateResult ar : results) {   
            String caseStatus = (String) ar.get('Status');
            System.debug('Case Status: ' + caseStatus);        
            Id accountId = (Id) ar.get('AccountId');
            Integer totalCases = (Integer) ar.get('totalCaseByStatus');
            System.debug('Account ID: ' + accountId + ', Total Cases by Status: ' + totalCases);
        }
    }
    
}