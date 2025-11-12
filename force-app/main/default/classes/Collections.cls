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

public with sharing class Collections {
            //List
     //  List<DataType> nameOfTheList= new List<DataType>(); //Empty List
// //     //  List<DataType> nameOfList;
// //     //  List<DataType> nameOfList = new List<DataType>{}; //Empty List
// //     public static void listOfString() {
// //         List<String> fruits = new List<String>(); //Empty List
// //         System.debug(fruits);
// //         /* Methods */
// //         //add
// //         //remove
// //         //add
// //         //contains
// //         //isEmpty
// //         //size
// //         //get
// //         fruits.add('Apple'); //index 0
// //         fruits.add('Mango'); //index 1
// //         fruits.add('Grapes'); //index 2
// //         fruits.add('Apple');  //index 3
// //         System.debug(fruits);
// //         System.debug('Indexof : '+fruits.indexOf('Mango'));
// //         Integer size = fruits.size();
// //         System.debug('Size : '+size);
// //         //Max index = Size - 1
// //         fruits.remove(0);
// //         System.debug('Fruits list after remove apple '+fruits);
// //         Boolean isContain = fruits.contains('Apple');
// //         System.debug('Contains method '+isContain);
// //         Boolean isEmpty = fruits.isEmpty();
// //         String fruitName = fruits.get(2);
// //         System.debug(fruitName);
// //         fruits.sort();
// //         System.debug('Sorted List '+fruits);
// //         fruits.clear();
// //         System.debug(fruits);
// //         List<String> fruits1 =  new List<String>{'Apple', 'Mango'};
// //         System.debug('equals : '+fruits.equals(fruits1));
        
// //     }

// //     public static void iteratorExample() {
// //         List<String> nameList = new List<String>{'Amar', 'Veer', 'Sagar', 'Ravi'};
    
// //         // Step 1: Get Iterator from List
// //         Iterator<String> it = nameList.iterator();
    
// //         // Step 2: Use hasNext() and next()
// //         while (it.hasNext()) {
// //             String currentName = it.next();
// //             System.debug('Name: ' + currentName);
// //         }
// //     }

// //     public static void listToStringExample() {
// //         List<String> fruits = new List<String>{'Apple', 'Banana', 'Mango'};
        
// //         // Convert list to string
// //         String fruitStr = fruits.toString();
        
// //         System.debug('List as String: ' + fruitStr);
// //     }


// //     public static void nullEmptyListDemo()  {
// //         List<String> carsList = new List<String>{'AUDI','BMW', null, ''};
// //         System.debug(carsList);
// //     }

// //     public static void listToSetDemo1()  {
// //         List<String> myList= new List<String>{'Apple', 'Banana', 'Orange', 'Apple'};
// //         Set<String> mySet = new Set<String>(myList);
// //         System.debug(mySet);
// //     }

// //     public static void listToSetOnsObjectDemo()  {
// //         List<Account> accList = [SELECT ID,Name FROM Account LIMIT 5];
// //         Set<Account> accSet = new Set<Account>(accList);
// //         System.debug(accSet);
// //     }

// //     public static void listToSetDemo2()  {
// //         List<String> myList= new List<String>{'Apple', 'Banana', 'Orange', 'Apple'};
// //         Set<String> mySet = new Set<String>();
// //         mySet.addAll(myList);
// //         System.debug(mySet);
// //     }

// //     public static void setToListDemo1()  {
// //         Set<String> mySet = new Set<String>{'Apple', 'Banana', 'Orange'};
// //         List<String> myList = new List<String>(mySet);
// //         System.debug(myList);
// //     }

// //     public static void setToListOnsObjectDemo() {
// //         Set<Id> idsSet = new Set<Id>();
// //         List<Id> idsList = new List<Id>(idsSet);
// //         System.debug('List od Ids :'+idsList);
// //     }

// //     public static void setToListDemo2()  {
// //         Set<String> mySet = new Set<String>{'Apple', 'Banana', 'Orange'};
// //         List<String> myList = new List<String>();
// //         myList.addAll(mySet);
// //         System.debug(myList);
// //     }
    
    

// //     public static void listOfStringTwoD() {
// //         //2D List
// //         List<List<String>> nameList = new List<List<String>>();
        
// //         //Inner List
// //         List<String> grp1 = new List<String>{'Amar Puniya', 'Sagar Nirwal', 'Fahad Rehman'};
// //         List<String> grp2 = new List<String>{'Veer Chaudhary', 'Mohit Kumar'};
// //         List<String> grp3 = new List<String>{'Vishal Baliyan', 'Vijay Baliyan'};

// //         //Add inner list into main list
// //         nameList.add(grp1);
// //         nameList.add(grp2);
// //         nameList.add(grp3);

// //         //Loop through outer list
// //         for(List<String> nmList : nameList)   {
            
// //             //Loop through inner list 
// //             for(String nm : nmList) {
// //                 System.debug('Name : '+nm);
// //             }
// //         }
// //     }

// //     public static void listOfStringThreeD() {

// //         //3D List 
// //         List<List<List<String>>> companyList = new List<List<List<String>>>();

// //         //Inner List 1D list 
// //         List<String> teamA = new List<String>{'Amar Puniya', 'Ravi Singh'};
// //         List<String> teamB = new List<String>{'Veer Chaudhary', 'Mohit Kumar'};
// //         List<String> teamC = new List<String>{'Sagar Nirwal', 'Rohan Malik'};

// //         //Middle List 2D list
// //         List<List<String>> department1 = new List<List<String>>{teamA, teamB};
// //         List<List<String>> department2 = new List<List<String>>{teamC};

// //         //Add deparment to OuterList
// //         companyList.add(department1);
// //         companyList.add(department2);

// //         //Iterates over all levels
// //         for(List<List<String>> department : companyList)    {
// //             System.debug('<-------    Departments      ------->');
// //             for(List<String> team : department) {
// //                 System.debug('----------   Team       ---------');
// //                 for(String teamMember : team)   {
// //                     System.debug(teamMember);
// //                 }
// //             }
// //         } 
// //     }

// //     public static void listComparison()    {
// //         List<String> nameList1 = new List<String>{'Amar', 'Veer', 'Surya', 'Sunny'};
// //         List<String> nameList2 = new List<String>{'Jai', 'Amar', 'Veer', 'Surya'};
// //         Boolean isCommon = false;

// //         for (String name : nameList1) {
// //             if (nameList2.contains(name)) {
// //                 isCommon = true;
// //                 System.debug('Common value found: ' + name);
// //             }
// //         }
// //         if (!isCommon) {
// //             System.debug('No common values found between both lists');
// //         }        
// //     }
    
// //     public static void copyOfListDemo() {
// //         List<String> nameList = new List<String>{'Amar', 'Fahad', 'Sagar'};
// //         List<String> copyOfNameList = new List<String>();
// //         for(String nm : nameList)  {
// //             copyOfNameList.add(nm);
// //         }
// //         for(String copynm : copyOfNameList) {
// //             System.debug(copynm);
// //         }
// //     }

// //     public static void listOfsObjectOneD()  {
// //         List<Account> accList = [SELECT Id, Name FROM Account];
// //         for(Account acc : accList)  {
// //             System.debug(acc.Name +' : '+acc.Id);
// //         } 
// //     }

// //     public static void listOfsObjectTwoD()  {
// //         //TwoD list 
// //         List<List<Account>> twoDList = new List<List<Account>>();
// //         List<Account> accList1 = [SELECT Id, Name FROM Account LIMIT 2];
// //         List<Account> accList2 = [SELECT Id, Name FROM Account WHERE Name LIKE '%A' LIMIT 2];
// //         List<Account> accList3 = [SELECT Id, Name FROM Account WHERE Name LIKE '%S' LIMIT 2];

// //         //Add all oneD list in twoD list
// //         twoDList.add(accList1);
// //         twoDList.add(accList2);
// //         twoDList.add(accList3);

// //         //Traversing the 2D list
// //         for(List<Account> accList : twoDList)    {
// //             System.debug('--------  New Account List         --------');
// //             for(Account acc : accList)  {
// //                 System.debug('Account : '+acc.Name+ '|'+ 'Id : '+acc.Id);
// //             }
// //         }
// //     }

// // /*    public static void listOfsObjectThreeD()  {
// //         //ThreeD list 
// //         List<List<List<Account>>> threeDList = new List<List<List<Account>>>();

// //         //TwoD List
// //         List<List<Account>> twoDList = new List<List<Account>>();
        
// //         //OneD List
// //         List<Account> accList1 = [SELECT Id, Name FROM Account LIMIT 2];
// //         List<Account> accList2 = [SELECT Id, Name FROM Account WHERE Name LIKE '%A' LIMIT 2];
// //         List<Account> accList3 = [SELECT Id, Name FROM Account WHERE Name LIKE '%S' LIMIT 2];

// //         //Add all oneD list in twoD list
// //         twoDList.add(accList1);
// //         twoDList.add(accList2);
// //         twoDList.add(accList3);

// //         //Add twoD list in threeD list
// //         threeDList.add(twoDList);

// //         //Traversing the 3D list
// //         for(List<List<Account>> twoDAccList : threeDList)    {
// //             for(List<Account> oneDAcc : twoDAccList)    {
// //         System.debug('--------  New Account List         --------');
// //             for(Account acc : accList)  {
// //                 System.debug('Account : '+acc.Name+ '|'+ 'Id : '+acc.Id);
// //             }
// //             }           
// //         }
// //     }*/

// //     public static void listMethodgetsObjectTypeDemo() {
// //         List<Account> accList = [SELECT Id, Name FROM Account];
// //         System.debug('SObject Type : '+accList.getSObjectType());
// //     }

// //     public static void setDemo()    {
// //         Set<String> namesSet = new Set<String>{'Amar', 'Veer', 'Amar'};
// //         List<String> moreNamesList = new List<String>{'Fahad', 'Sagar', 'Vijay'};
// //         System.debug(namesSet);
// //         namesSet.add('Fahad');
// //         System.debug(namesSet);
// //         namesSet.addAll(moreNamesList);
// //         System.debug(' After addAll() : '+namesSet);
// //         Boolean isContain = namesSet.contains('Sagar');
// //         System.debug('isContain '+isContain);
// //         namesSet.remove('Vijay');
// //         System.debug(namesSet);
// //         Boolean isEmpty = namesSet.isEmpty();
// //         System.debug('isEmpty '+isEmpty);
// //         System.debug(namesSet.size());

// //     }

// //     public static void nullEmptySetDemo()   {
// //         Set<String> carSet = new Set<String>{'Audi', 'Jaugua', null, null, ''};
// //         System.debug(carSet);
// //     }

// //     public static void setOfSObjectDemo() {
// //         // Query some contacts
// //         List<Contact> contactList = [SELECT Id, FirstName, LastName, AccountId FROM Contact WHERE AccountId != NULL];

// //         //  Create a Set of Account Ids
// //         Set<Id> accIds = new Set<Id>();

// //         for (Contact con : contactList) {
// //             accIds.add(con.AccountId);
// //         }
// //         System.debug('Unique Account Ids from Contacts: ' + accIds);
// //     }

// //     public static void setOfSObjectAddRecordsDemo() {
// //         Set<Account> accSet = new Set<Account>();

// //         accSet.add(new Account(Name = 'Test A'));
// //         accSet.add(new Account(Name = 'Test B'));

// //         System.debug(accSet);
// //     }   

// //     public static void mapOfStringDemo(){
// //         //Syntax
// //         //Map<KeyDataType, KeyDataType> mapName = new Map<KeyDataType, KeyDataType>();
// //         Map<String, String> countryMap = new Map<String,String>();
// //         countryMap.put('India', 'New Delhi');
// //         countryMap.put('Germany', 'Berlin');
// //         countryMap.put('France', 'Paris');
// //         System.debug(countryMap);
// //         // countryMap.clear();
// //         // System.debug(countryMap);
// //         System.debug(countryMap.clone());
// //         System.debug(countryMap.containsKey('India'));
// //         System.debug(countryMap.containsKey('New Delhi'));
// //         System.debug(countryMap.containsKey('Japan'));
// //         Map<String,String> countryMap2 = new Map<String,String>();
// //         countryMap2.put('India', 'New Delhi');
// //         countryMap2.put('Japan', 'Beijing');
// //         System.debug('Maps are equal :'+ countryMap.equals(countryMap2));
// //         System.debug('Get(key) ' + countryMap.get('Germany'));
// //         System.debug('Hascode '+ countryMap.hashCode());
// //         System.debug('IsEmpty : '+countryMap.isEmpty());
// //         System.debug('keySet :'+ countryMap.keySet());
// //         System.debug('remove(key) : '+countryMap.remove('India'));
// //         System.debug('Size : '+countryMap.size());
// //         System.debug('toString : '+ countryMap.toString());
// //         System.debug('values : '+countryMap.values());
// //         countryMap.putAll(countryMap2);
// //         System.debug('countryMap : '+countryMap);

// //         for(String state : countryMap.values()) {
// //             System.debug('State : '+state);
// //         }

// //         for(String country : countryMap.keySet()) {
// //             System.debug('Country: ' + country + ' → State: ' + countryMap.get(country));
// //         }

// //     }
    
// //     // public static void mapOfIntegerAccountDemo()   {
// //     //     Account acc = new Account(
// //     //         Name = 'Acme',
// //     //         BillingCity = 'New York'
// //     //     );
// //     //     Map<Integer, Account> map1 = new Map<Integer, Account>()
// //     // }

// //     public static void mapToListOfKeysDemo()    {
// //         Map<Integer, String> myMap = new Map<Integer, String>();
// //         myMap.put(1, 'Apple');
// //         myMap.put(2, 'Banana');
// //         myMap.put(3, 'Grapes');

// //         List<Integer> myList = new List<Integer>(myMap.keySet());

// //         System.debug('My List is : '+myList);
// //     }

// //     public static void mapToListOfValuesDemo()   {
// //         Map<String, String> countryCurrencies = new Map<String, String>();
// //         countryCurrencies.put('USA', 'USD');
// //         countryCurrencies.put('INDIA', 'INR');
// //         countryCurrencies.put('Japan', 'YEN');

// //         List<String> currencies = countryCurrencies.values();
// //     }

// //     public static void mapToSetOfKeyDemo()  {
// //         // 1. Create a map
// //         Map<Id, Account> accountsMap = new Map<Id, Account>([ SELECT Id, Name FROM Account LIMIT 5]);

// //         // 2. Use the .keySet() method to get a set of the keys
// //         Set<Id> accountIdSet = accountsMap.keySet();

// //         // 3. Print the set
// //         System.debug('Set of Account IDs: ' + accountIdSet);
// //     }

// //     public static void mapToSetOfValuesDemo()   {
// //         // 1. Create a map with some duplicate values
// //         Map<String, String> mapWithDuplicates = new Map<String, String>();
// //         mapWithDuplicates.put('Key1', 'ValueA');
// //         mapWithDuplicates.put('Key2', 'ValueB');
// //         mapWithDuplicates.put('Key3', 'ValueA'); // Duplicate value

// //         // 2. Get the list of values, then pass the list to a new Set
// //         Set<String> uniqueValuesSet = new Set<String>(mapWithDuplicates.values());

// //         // 3. Print the set to confirm duplicates were removed
// //         System.debug('Set of unique values: ' + uniqueValuesSet);
// //         // Expected output: Set of unique values: {ValueA, ValueB}
// //     }

// //     public static void listEmptyValuesDemo()    {
// //         List<String> accList = new List<String>();
// //         if(accList.size() > 0)  {
// //             System.debug('Size is greater than zero');
// //             System.debug(accList.size());
// //         }
// //         if(accList.isEmpty())   {
// //             System.debug('List is empty'); //this will run
// //         }
// //         if(accList != null) {
// //             System.debug('Acc list is not null'); //this will run
// //         }
// //     }

// //     public static void listBlankValuesDemo()    {
// //         List<String> accList = new List<String>{' ', ' ', ' '};
// //         if(accList.size() > 0)  {
// //             System.debug('Size is greater than zero'); //this will run
// //             System.debug(accList.size()); //3
// //         }
// //         if(accList.isEmpty())   {
// //             System.debug('List is empty');
// //         }
// //         if(accList != null) {
// //             System.debug('Acc list is not null'); //this will run
// //         }
// //     }

// //     public static void listNullValuesDemo()    {
// //         List<String> accList = new List<String>{null, null, null, null};
// //         if(accList.size() > 0)  {
// //             System.debug('Size is greater than zero'); //this will run
// //             System.debug(accList.size()); //4
// //         }
// //         if(accList.isEmpty())   {
// //             System.debug('List is empty');
// //         }
// //         if(accList != null) {
// //             System.debug('Acc list is not null'); //this will run
// //         }
// //     }
// //     /* If we put duplicate keys in map then map will get  single value and the value will be last of those duplicate key and size will not affect due those duplicate keys it */
// //     // public static void mapWithDuplicateKeyDemo()    {
// //     //     List<Account> accList = new List<Account>();
// //     //     for(Integer i = 1; i <= 5; i++) {
// //     //         Account acc = new Account(Name = 'Demo Acc '+i, Industry = 'My Indu'+i);
// //     //         accList.add(acc);
// //     //     //System.debug(acc.Name +'|'+acc.Industry);
// //     //     }   
        
// //     //     Map<Integer, Account> accMap = new Map<Integer, Account>();
// //     //     accMap.put(1, acc[0]);
// //     //     accMap.put(1, acc[1]);
// //     //     System.debug(accMap);
// //     //     System.debug(accMap.size());
// //     // }

// //     // public static void mapWithDuplicateKeyDynamicDemo() {
// //     //     List<Account> accList = new List<Account>();
// //     //     for(Integer i = 1; i <= 5; i++) {
// //     //         Account acc = new Account(Name = 'Demo Acc'+i+' '+Industry = 'Demo Industry'+i);
// //     //         accList.add(acc);
// //     //     }
// //     //     Map<Integer, Account> accMap = new Map<Integer, Account>();
// //     //     for(Integer i = 1; i <= 5; i++) {
// //     //         accMap.put(1, accList[i]);
// //     //     }
// //     //     System.debug(accMap);
// //     //     System.debug(accMap.size());
// //     // }
 }