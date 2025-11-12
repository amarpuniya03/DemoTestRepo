/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-06-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-16-2025   Amar Puniya   Initial Version
**/
public with sharing class DMLsDemo {
    // Insert -> Update ->Delete -> Undelete -> Upsert  -> Merge
    //                  Insert
    /*public static void insertSingleRecordDemo() {
        Account acc = new Account(
            Name = 'Tesla',
            Industry = 'IT'
        );
        insert acc;
    }*/
    
    // public static void insertSetOfRecordsDemo() {
    //     Set<Account> accSet = new Set<Account>();
    //     accSet.add(new Account(Name = 'Zudio'));
    //     accSet.add(new Account(Name = 'Prada'));

    //     insert accSet;
    // }

    /*public static void insertMapOfRecords() {
        Map<Id, Account> accIdsMap = new Map<Id, Account>();
        List<Account> accList = accIdsMap.values();
        accList.add(new Account(Name = 'Brazen group'));
        accList.add(new Account(Name = 'Google.com'));
        insert accList;
        //insert accIdsMap.values();     
    } 

    public static void insertListOfRecordsDemo()    {
        List<Account> accList = new List<Account>();
        accList.add(new Account(Name = 'Google', Industry = 'IT'));
        accList.add(new Account(Name = 'Amazon', Industry = 'IT and Ecomm.'));
        accList.add(new Account(Name = 'DS Machine Tool', Industry = 'Manufacturing'));

        insert accList;
        for(Account acc : accList)  {
            System.debug('Account Name : '+acc.Name +'|'+'Account Industry : '+acc.Industry);
        }
    }                
    //                      Update
    public static void updateListDemo() {
        List<Account> accListToUpdate = [SELECT Id, Name, Phone FROM Account WHERE CreatedDate = TODAY];
        for(Account acc : accListToUpdate)   {
            acc.Phone = '88888888888';
            // accListToUpdate.add(acc);
        }
        update accListToUpdate;
    }

    public static void deleteListDemo() {
        List<Account> accListToDelete = [SELECT Id, Name, Phone FROM Account WHERE CreatedDate = TODAY];
        if(accListToDelete.size() > 0)  {
            delete accListToDelete; 
        }
        else {
            System.debug('List is empty');
        }
        
    }

    public static void undeleteListDemo()   {
        List<Account> accListToUnDelete = [SELECT Id FROM Account WHERE isDeleted = TRUE ALL ROWS];
        undelete accListToUnDelete;
    }

    public static void upsertListDemo()  {
        List<Account> accListToUpsert = new List<Account>();
        accListToUpsert.add(new Account(Name = 'Brazen Group'));
        accListToUpsert.add(new Account(Name = 'Arihant Group'));
        accListToUpsert.add(new Account(Id = '001gL00000RzarsQAB', Name = 'Zebra'));
        
        upsert accListToUpsert;
    }*/

}