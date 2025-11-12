/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 10-23-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-17-2025   Amar Puniya   Initial Version
**/
public with sharing class AssignmentOfApex {
    public static void two() {     
        List<Contact> conList = [SELECT Id, Name, Email FROM Contact LIMIT 5];
        Set<String> emailIdsSet = new Set<String>();
        for(Contact con : conList)  {
            emailIdsSet.add(con.Email); 
        }
        System.debug(emailIdsSet);
    }

    public static void three()   {
        List<Opportunity> oppList = [SELECT Id, Name , StageName FROM Opportunity WHERE StageName = 'Prospecting'  LIMIT 5];

        Map<String, String> oppMap = new Map<String, String>();

        for(Opportunity opp : oppList)  {
           oppMap.put(opp.Name, opp.StageName); 
        }
        for(String opp : oppMap.values())  {
            System.debug(opp);
        }
    }

    public static void four()   { //Incomplete
        List<Account> accList = [SELECT Id, Name, Industry FROM Account WHERE Industry = 'Banking' LIMIT 5];
        Set<Id> accIdsSet = new Set<Id>();

        for(Account acc : accList)  {
            accIdsSet.add(acc.Id);
        }
    }

    //Query all Accounts created in this quarter. Create a Map<Id, List<Contact>> showing each Account and its Contacts.
    public static void five()   {
        List<Account> accList = [SELECT Id, Name FROM Account WHERE CreatedDate = LAST_90_DAYS];
        List<Contact> conList = [SELECT Id, Name , AccountId FROM Contact];
        Map<Id, List<Contact>> accToContactsMap = new Map<Id, List<Contact>>();
        for(Contact con : conList)  {
            if(!accToContactsMap.containsKey(con.AccountId)) {
                accToContactsMap.put(con.AccountId, new List<Contact>());
            }
            accToContactsMap.get(con.AccountId).add(con);
        }

        for (Id accId : accToContactsMap.keySet()) {
            System.debug('------------------------------------');
            System.debug('Account Id : ' + accId);
            System.debug('Account Name : ' + accToContactsMap.get(accId)[0].Account.Name);
            for (Contact con : accToContactsMap.get(accId)) {
                System.debug('   Contact Name : ' + con.Name);
            }
        }
    }

    //Query all Accounts and store their Names in a List. Now create a Set from that List and display duplicate names removed.
    public static void nine()   {
        List<Account> accList  = [SELECT Id, Name FROM Account];
        List<String> accNameList = new List<String>();
        for(Account acc : accList)  {
            accNameList.add(acc.Name);
        }

        Set<String> accNameSet = new  Set<String>(accNameList);

        for(String nm : accNameSet) {
            System.debug('Name : '+nm);
        }
    }
    //Query Accounts and Contacts. Create a Map<Id, String> where key = Contact Id and value = Contact Email, only if Account.Phone ≠ null.
    public static void ten()    {
        List<Contact> accWithConactstList = [SELECT Id, Name, Account.Name, Account.Phone, Email FROM Contact WHERE Account.Phone != null];

        Map<Id, String> conMap = new Map<Id, String>();
        for(Contact con : accWithConactstList)   {
            conMap.put(con.Id, con.Email);
        }
        
        for(String name : conMap.values())  {
            System.debug('Name : '+name);
        }  
    }

    //Query 10 Opportunities and update their CloseDate to Today + 15 days using a loop.
    public static void eleven() {
        List<Opportunity> oppListToUpdateCloseDate = [SELECT Id, Name, CloseDate FROM Opportunity LIMIT 10];
        for(Opportunity opp : oppListToUpdateCloseDate) {
            opp.CloseDate = Date.today().addDays(15);
        }
        if(!oppListToUpdateCloseDate.isEmpty()) {
            update oppListToUpdateCloseDate;
        }
        
    }
    
    //Query 10 Contacts and create a Map<Id, Contact>. Then, loop through the Map and set Title = ‘Updated Contact’.
    public static void twelve() {
        List<Contact> conListToUpdateTitle = [SELECT Id, Name, Title FROM Contact LIMIT 10];
        Map<Id, Contact> conMap = new Map<Id, Contact>();
        for(Contact con :conListToUpdateTitle)  {
            con.Title = 'Updated Conatct';
            conMap.put(con.Id, con);
        }
        if(!conMap.isEmpty())   {
            update conMap.values();
        }       
    }

    //Query Accounts with related Contacts where Account Rating = 'Hot'. Display Account Name and number of related Contacts.
    public static void sixteen()    {
        List<Account> accountWithHotRating =   [SELECT Id, Name, Rating, (SELECT Id, Name FROM Contacts ) FROM Account WHERE Rating = 'Hot'];

    }

    //Create 3 Accounts, each with 2 related Contacts using nested loops.
    public static void twentyThree()    {
        List<Account> accList = new List<Account>();
        for(Integer i = 1; i <= 3; i++) {
            accList.add(new Account(Name = 'My Demo Account'+i, 
                        Industry = 'My Industry '+i
            ));
        }
        if(!accList.isEmpty())  {
            insert accList;
        }       

        List<Contact> conList = new List<Contact>();
        
        for(Account acc : accList)  {
            for(Integer i = 1; i <= 2; i++) {
                conList.add(new Contact(FirstName = 'My Demo Contact'+i,
                LastName = 'Kumar'+i,
                AccountId = acc.Id

            ));
            }
            
        }
        if(!conList.isEmpty())  {
            insert conList;
        }
    }
    
    //Create 2 Accounts and insert one Opportunity under each Account.
    public static void twentyFour() {
        List<Account> accList = new List<Account>();
        for(Integer i = 1; i <= 2; i++){
            accList.add(new Account(Name = 'account'+i,
            Industry = 'Industry'+i));
        }
        if(!accList.isEmpty())  {
            insert accList;
        }
        

        List<Opportunity> oppList = new List<Opportunity>();
        for(Account acc : accList)  {
            for(Integer i = 1; i <= 1; i++) {
                oppList.add(new Opportunity(Name = 'My Opp'+i,
                AccountId = acc.Id, 
                StageName = 'Prospecting'+1, // StageName and Closed Date are required fields if we we didnt give their values record will not insert there will be an error
                CloseDate = Date.today()));
            }
        }
        if(!oppList.isEmpty())  {
            insert oppList;
        }
    } 

    //Query 5 Accounts where Phone = null. Update Phone = ‘8888888888’.
    public static void twentyFive() {
        List<Account> accList = [SELECT Id, Name, Phone FROM Account WHERE Phone = null];
        for(Account acc : accList)  {
            acc.Phone = '888888888888';

        }
        update accList;
    }

    //Query Opportunities created last month or last 15 days beacuse my org is create in this  month and set Stage = ‘Qualification’.
    public static void twentySix()  {
        List<Opportunity> oppList = [SELECT Id, Name , StageName, CreatedDate FROM Opportunity WHERE CreatedDate = LAST_N_DAYS:15];
        for(Opportunity opp : oppList)  {
            opp.StageName = 'Qualification';
        }
        update oppList;
    }

    //Query Contacts where Email is blank and set it to ‘unknown@email.com’.
    public static void twentySeven()    {
        List<Contact> conList = [SELECT Id, Name, Email FROM Contact WHERE Email = null];
        for(Contact con : conList)  {
            con.Email = 'unknown@email.com';
        }
        update conList;
    }

    /*Query Opportunities where StageName = ‘Prospecting’. If Amount < 10000, update StageName = ‘Qualification’. 
    Else, set Description = ‘High Value Deal’.*/
    public static void thirtyOne()    {
        List<Opportunity> oppList = [SELECT Id, Name, StageName, Amount, Description FROM Opportunity WHERE StageName = 'Prospecting'];  
        for(Opportunity opp : oppList)  {
            if(opp.Amount < 10000) {
                opp.StageName = 'Qualification';
            }
            else {
                opp.Description = 'High Value Deal';
            }
        } 
        update oppList;
    }

    //Query Accounts created last week. If Type = ‘Customer’, update Rating = ‘Hot’. If not, Rating = ‘Warm’.
    public static void thirtyTwo()  {
        List<Account> accList = [SELECT Id, Name, Type, CreatedDate FROM Account WHERE CreatedDate = LAST_N_DAYS:7];
        for(Account acc : accList)  {
            if(acc.Type == 'Customer - Direct')  {
                acc.Rating = 'Hot';
            }
            else {
                acc.Rating = 'Warm';
            }
        }
        update accList;
    }   

    //Delete Accounts where Name starts with ‘Test’. Then query the Recycle Bin to verify deletion.
    public static void thirtySix()  {
        List<Account> accList = [SELECT Id, Name FROM Account WHERE Name LIKE 'TEST%'];
        delete accList;

        List<Account> delAccList = [SELECT Id FROM Account WHERE isDeleted = TRUE ALL ROWS];
        for (Account delAcc : delAccList) {
            System.debug(delAcc);
        }
    }

    //Undelete the deleted Accounts and verify they appear under Account tab again.
    public static void thirtySeven()    {
        List<Account> delAccList = [SELECT Id FROM Account WHERE isDeleted = TRUE ALL ROWS];
        undelete delAccList;
    }

    //Insert 200 Accounts using one DML statement (List).
    public static void fortyOne()   {
        List<Account> accListToInsert = new List<Account>();
    for(Integer i = 1; i <= 100; i++){
        accListToInsert.add(new Account(Name = 'My Account '+i));
    }
    insert accListToInsert;
    }

    //Create 200 Opportunities using a loop with one DML (bulk-safe code).
    public static void fortyTwo()   {
        List<Opportunity> oppListToInsert = new List<Opportunity>();
    for(Integer i = 1; i <= 200; i++){
        oppListToInsert.add(new Opportunity(Name = 'My Opportunity '+i, StageName = 'Qualification', CloseDate = Date.today()));
    }
    insert oppListToInsert;
    }

    public static void fiftyfour() {
        List<AggregateResult> result = [SELECT  AccountId, Account.Name accName, Count(Id) FROM Contact Group By AccountId, Account.Name HAVING Count(Id) > 3];

        for(AggregateResult ar : result)    {
            System.debug('Account Id : '+ ar.get('AccountId'));
            System.debug('Account Name : '+ar.get('accName'));
        }
    }

    //Query all Opportunities where Amount > Average(Amount).
    public static void fiftyfive()  {
        
        AggregateResult ar = [SELECT AVG(Amount) avgAmount FROM Opportunity];
        Decimal avgAmount = (Decimal) ar.get('avgAmount');
        System.debug('Average Opportunity Amount: ' + avgAmount);
        
        
        List<Opportunity> oppList = [SELECT Name, Amount, StageName FROM Opportunity WHERE Amount > :avgAmount];
        
        System.debug('Opportunities above average: ' + oppList);
    }

    //Query Accounts that do not have any Contacts (use NOT IN subquery).
    public static void fiftySix()   {
        List<Account> accWihtoutContact = [SELECT Id, Name FROM Account WHERE Id NOT IN (SELECT AccountId  FROM Contact)];
    
        System.debug('Account without any contacts');
        for(Account acc : accWihtoutContact)    {
            System.debug(acc);
            
        }
    }

    //Query Accounts that have at least one Opportunity with Stage = ‘Closed Lost’.
    public static void fiftySeven() {
        List<AggregateResult> result = [SELECT StageName, Account.Name accName, COUNT(Id) totalClosedLostStage FROM Opportunity WHERE StageName = 'Closed Lost' GROUP BY Account.Name, StageName];


        for(AggregateResult ar : result)    {
            System.debug('Account Name : '+ ar.get('accName'));
            System.debug('Stage Name : '+ar.get('StageName'));
            System.debug('Total Closed Lost Stage : '+ar.get('totalClosedLostStage'));
        }    
    }

    //Query Accounts with related Contacts where Account Rating = 'Hot'. Display Account Name and number of related Contacts.
    // public static void sixteen()    {
    //     List<Account> accList = [SELECT  Account.Name, Account.Rating, COUNT(Id) totalCon FROM Contact WHERE Account.Rating = 'Hot' GROUP BY Account.Name ]
    // }

    //Query Opportunities with related Account where Industry = ‘Technology’. Display “OpportunityName belongs to AccountName.”
    public static void seventeen()  {
        List<Opportunity> oppList = [SELECT Account.Name, Account.Industry, Name FROM Opportunity WHERE Account.Industry = 'Technology'];

        for(Opportunity opp : oppList)  {
            System.debug('Opporunity Name : '+opp.Name +'|'+'Acocunt Name : '+opp.Account.Name);
        }
    }
    
    // Query Contacts with related Account where Account Phone is null. Display Contact Name and related Account Name.
    public static void eighteen()  {
        List<Contact> conList = [SELECT Account.Name, Account.Phone, Name FROM Contact WHERE Account.Phone = null];

        for(Contact con : conList)  {
            System.debug('Contact Name : '+con.Name +'|'+'Acocunt Name : '+con.Account.Name);
        }
    }

    //Query Accounts and related Opportunities where Opportunity Stage = ‘Closed Won’. Display total Opportunity Amount per Account.
    public static void nineteen()   {
        List<AggregateResult> result = [SELECT AccountId, Account.Name accName, SUM(Amount) totalAmount FROM Opportunity WHERE StageName = 'Closed Won'
        GROUP BY AccountId, Account.Name];

        for(AggregateResult ar : result)  {
            System.debug('Account Id : '+ar.get('AccountId'));
            System.debug('Account Name : '+ar.get('accName'));
            System.debug('Total Opportunity Amount : '+ar.get('totalAmount'));
        }
    }

    //Query Accounts and related Contacts created in the last 15 days. Count Contacts for each Account and update Account.Total_Contacts__c.
    public static void twenty() {
        List<AggregateResult> result = [SELECT AccountId,  COUNT(Id) totalContacts FROM Contact WHERE CreatedDate = LAST_N_DAYS:15 AND AccountId != null GROUP BY AccountId];

        List<Account> accToUpdate = new List<Account>();

        for(AggregateResult ar : result)    {
            Id accId = (Id)ar.get('AccountId');
            Integer conCount = (Integer)ar.get('totalContacts');

            accToUpdate.add(new Account(
                Id = accId,
                Total_Contacts__c = conCount
            ));
        }
        update accToUpdate;
    }

    //Query Accounts created this year and calculate the average Opportunity Amount per Account.
    public static void fortySix()   {
        List<AggregateResult> result = [SELECT AccountId, Account.Name accName , AVG(Amount) avgAmount FROM Opportunity GROUP BY AccountId, Account.Name];

        for(AggregateResult ar : result)    {
            System.debug('Account Name : '+ar.get('accName'));
            System.debug('Account Id : '+ar.get('AccountId'));
            System.debug('Opportunity Average Amount : '+ar.get('avgAmount'));
        }
    }

    //Query Contacts created last week, and if Account Name starts with ‘M’, set Title = ‘Priority Contact'
    public static void fortySeven() {
        List<Contact> conToUpdate = [SELECT  Account.Name, Title FROM Contact WHERE CreatedDate = LAST_N_DAYS:7 AND Account.Name LIKE 'M%'];

        for(Contact con : conToUpdate)    {
            con.Title = 'Priority Contact';
        }
        update conToUpdate;
    }

    //Create an Account, then insert a Contact and Opportunity related to it, both inside a single transaction.
    public static void fortyEight()  {
        List<Account> accListToInsert = new List<Account>{
            new Account(
                Name = 'Mr. Fahad Rehman',
                Industry = 'Education'
            )
        };
        insert accListToInsert;

        List<Contact> conList = new List<Contact>();
        List<Opportunity> oppList = new List<Opportunity>();
        for(Account acc : accListToInsert)  {
            conList.add(new Contact(FirstName = 'Fahad',
            LastName = 'Rehman Contact',
            AccountId = acc.Id));
            oppList.add(new Opportunity(Name = 'Fahad Rehman Opporutnity',
            AccountId = acc.Id,
            StageName = 'Closed Lost',
            CloseDate = Date.today()));

        }
        if(!conList.isEmpty())  {
            insert conList;
        }
        if(!oppList.isEmpty())  {
            insert oppList;
        }
    }

    //Query Opportunities closed this quarter and send debug message: “AccountName → Total Amount = X, Stage = Y”.
    public static void fortyNine()  {
        List<Opportunity> oppList = [SELECT Id, Name, Account.Name, Amount, StageName, CloseDate FROM Opportunity WHERE IsClosed = TRUE AND CloseDate = THIS_QUARTER ];

        for (Opportunity opp : oppList) {
            System.debug(opp.Account.Name + ' -> Total Amount = ' + opp.Amount + ', Stage = ' + opp.StageName);
        }
    }

    //Query Employees related to each Account (custom object). Calculate total salary and update Account.Total_Salary__c.
    public static void fifty()  {
        List<AggregateResult> result = [SELECT Account__r.Name accName, SUM(Salary__c) totalSalary FROM Employee__c GROUP BY Account__r.Name];
        
        List<Account> accountsToUpdate = new List<Account>();

        for(AggregateResult ar : result)    {
            Account acc = new Account(
                Id = (Id)ar.get('accName'),
                Total_Salary__c = (Decimal)ar.get('totalSalary')
            );
            accountsToUpdate.add(acc);
        }
        update accountsToUpdate;
    }
}