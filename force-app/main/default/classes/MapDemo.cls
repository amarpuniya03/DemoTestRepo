/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-10-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-17-2025   Amar Puniya   Initial Version
**/
public with sharing class MapDemo {
    /*public static void mapOfIdIntegerStaticDemo() {
        Id recordId1 = '001gL00000S0L5zQAF';
        Id recordId2 = '001gL00000S0JiVQAV';
        Map<Id, Integer> mapOfIdInt = new Map<Id, Integer>();
        mapOfIdInt.put(recordId1, 1);     
        mapOfIdInt.put(recordId2, 2);  
        System.debug(mapOfIdInt);
        System.debug('Size : '+mapOfIdInt.size());          
    }

    public static void mapOfIdIntegerDynamicDemo() {
        List<Account> accList = [SELECT Id,  Name FROM Account LIMIT 5];
        Map<Id, Integer> mapOfIdInt = new Map<Id, Integer>();
        Integer counter = 1;
        for(Account acc : accList)   {
            mapOfIdInt.put(acc.Id, counter);
            counter++;
        }
        System.debug(mapOfIdInt);
        System.debug('Size : '+mapOfIdInt.size());          
    }

    public static void mapOfIntAndListOfIntDemo()   {
        List<Account> accList = [SELECT Id, Name FROM Account LIMIT 5];
        List<Integer> intList = new List<Integer>{1,2,3,4,5,7};

        Map<Id, List<Integer>> idListOfIntMap = new Map<Id, List<Integer>>();

        Integer counter = 0;

        for(Account acc : accList)  {
            List<Integer> tempList = new List<Integer>();
            tempList.add(intList[counter]); 
            counter++;
            idListOfIntMap.put(acc.Id, tempList);
        }

        System.debug(idListOfIntMap);
        System.debug(idListOfIntMap.size());
    }
    
    //If multiple integers per account then 

    public static void mapOfIntAndListOfIntDemo1()  {
        List<Account> accList = [SELECT Id, Name FROM Account LIMIT 3];
        List<Integer> intList = new List<Integer>{1,2,3,4,5,7};

        Map<Id, List<Integer>> idListOfIntMap = new Map<Id, List<Integer>>();

        Integer counter = 0;

        for(Account acc : accList)  {
            List<Integer> tempList = new List<Integer>();
            // 2 - 2 member per acount
            for(Integer j = 0; j < 2 && counter < intList.size(); j++)  {
                tempList.add(intList[counter]);
                counter++;
            }
            idListOfIntMap.put(acc.Id, tempList);
            
        }

        System.debug(idListOfIntMap);
        System.debug('Size of Map : '+ idListOfIntMap.size());

    }

    public static void mapOfListOfIntAndString()    {
        List<Integer> intList = new List<Integer>{1,2,3,4,5,6};

        Map<List<Integer>, String> listOfIntandStringMap = new Map<List<Integer>, String>();
        
        List<String> stringList = new List<String>{'a','b','c','d','e','f'};

        Integer counter = 0;

        for(String s : stringList)  {
            List<Integer> tempList = new List<Integer>();
            tempList.add(intList[counter]);
            listOfIntandStringMap.put(tempList, stringList[counter]);
            if(counter < intList.size())  {
                counter++;
            }           
        }
        System.debug(listOfIntandStringMap);
        System.debug(listOfIntandStringMap.size());        
    }

    public static void mapOfIdAndAccountDemo()  {
        Map<Id, Account> idAccMap = new Map<Id, Account>();    {
            for(Account acc : idAccMap.values()){
                System.debug('Accout Id'+acc.Id+' : '+ 'Account Name : '+acc.Name+' Account Phone : '+acc.Phone);
            }    
        }

    }

    public static void mapOfAccountWithItsContactDemo()   {
        List<Account> accList = [SELECT Id, Name, Phone  FROM Account LIMIT 5];
        Map<Id, List<Account>> accMap = new Map<Id, List<Account>>();

        for(Account acc : accList){
            List<Account> tempAccList = new List<Account>();
            tempAccList.add(acc);

            accMap.put(acc.Id, tempAccList);
            
        }  
        for(List<Account> accList2 : accMap.values())  { 
            for(Account acc2 : accList2)  {
                System.debug('Account Name : '+acc2.Name+' : Account Phone : '+acc2.Phone);
            }        
        }       
    }

    public static void mapAndMapComparisonDemo()    {
        Map<Id, Account> accMap1 = new Map<Id, Account>([SELECT Id, Name FROM Account WHERE Name IN('Tesla','Amazon')]);
        Map<Id, Account> accMap2 = new Map<Id, Account>([SELECT Id, Name FROM Account WHERE Name IN('Tesla','Google')]);

        // for(Account acc1 : accMap1.values()) {
        //     for (Account acc2 : accMap2.values()) {
        //         if(acc1.Id == acc2.Id)  {
        //             System.debug(acc1.Name);
        //         }
        //         else {
        //             System.debug('No duplicates between map');
        //         }
        //     }
        Boolean isFoundDuplicate = false;
        for(Account acc : accMap2.values()) {
            if(accMap1.containsKey(acc.Id))  {
                System.debug('Duplicate Accounts : '+acc.Name);
                isFoundDuplicate = true;
            }            
        } 
        if(!isFoundDuplicate)   {
            System.debug('No duplicate exists');
        }         
        
    }

    public static void listAndMapComparisonDemo()   {
        List<Contact> conList = [SELECT Id, Name FROM Contact WHERE Name IN('Rose Gonzalez')];
        Map<Id, Contact> conMap = new Map<Id, Contact>([SELECT Id, Name FROM Contact WHERE Name IN('Pat Stumuller')]);

        Boolean isFoundDuplicate = false;
        for(Contact con1 : conList) {
            if(conMap.containsKey(con1.Id)) {
                System.debug('Duplicates Contacts are : '+con1.Name);
                isFoundDuplicate = true;
            }
        }
        if(!isFoundDuplicate)   {
            System.debug('No duplicate exists');
        }
    }

    public static void setAndMapComparisonDemo()    {
        Set<Id> oppIdsSet = new Map<Id, Opportunity>([SELECT Id FROM Opportunity WHERE Name IN('Burlington Textiles Weaving Plant Generator', 'Edge Installation')]
        ).keySet();

        Map<Id, Opportunity> oppMap = new Map<Id, Opportunity>([SELECT Id, Name FROM Opportunity WHERE Name IN('Burlington Textiles Weaving Plant Generator', 'Dickenson Mobile Generators')]);

        Boolean isFoundDuplicate = false;
        for(Id oppId : oppIdsSet) {
            if(oppMap.containsKey(oppId))  {
                System.debug('Duplicates Opportunity are : '+oppMap.get(oppId).Name);
                isFoundDuplicate = true;
            }
        }
        if(!isFoundDuplicate)   {
            System.debug('No duplicate exists in opportunity');
        }
    }
    
    //Most and Most Important
    public static void mapOfContactsAndItsAccountDemo()  {
        List<Contact> conList = [SELECT Id, Name, AccountId, Account.Name FROM Contact WHERE AccountId != Null];

        Map<Id, List<Contact>> accToContactsMap = new Map<Id, List<Contact>>();

        for(Contact con : conList)  {
            if(!accToContactsMap.containsKey(con.AccountId)) {
                accToContactsMap.put(con.AccountId, new List<Contact>());
            }
            accToContactsMap.get(con.AccountId).add(con);
        }

        for (Id accId : accToContactsMap.keySet()) {
            System.debug('------------------------------------');
            System.debug('Account Id: ' + accId);
            System.debug('Account Name: ' + accToContactsMap.get(accId)[0].Account.Name);
            for (Contact con : accToContactsMap.get(accId)) {
                System.debug('   Contact Name: ' + con.Name);
            }
        }
    }
    public static void forLoopOnMapDemo()   {
        List<Contact> conList = [SELECT Id, Name FROM Contact];
        Map<Id, List<Contact>> listOfConMap = new Map<Id, List<Contact>>();

        for(Contact con : conList){
            listOfConMap.put(con.Id, new List<Contact>{con});    
        }

        for(Contact conLst : listOfConMap.values()) {
            for(Contact con : conLst) {
                System.debug(conLst);
            }
        }
    }*/
}