/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-06-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-14-2025   Amar Puniya   Initial Version
**/
public with sharing class SOQLDemo {
    /*public static void SOQL1() {
        List<Account> accList = [SELECT Id,Name FROM Account];
        for(Account acc : accList)  {
            System.debug(acc);
        }
    }

    public static void SOQL2() {
        List<Property__c> proList = [SELECT Id,Name FROM Property__c];
        for(Property__c pro : proList)  {
            System.debug(pro);
        }
    }
    
    public static void SOQL3()  {
        List<Account> accOppList = [SELECT Id, Name,  (SELECT Id, Name FROM Contacts ) FROM Account];
        for(Account accOpp : accOppList)    {
            System.debug(accOpp);
        }
    }

    public static void parentToChildSOQL2Level()  {
        //Query parent recrods and their related  child records 
        List<Property__c> propList = [SELECT Id, Name, (SELECT Id, Name FROM Property_Documents__r) FROM Property__c ];
        
        //Loop through each parent record
        for(Property__c prop : propList)    {
            System.debug('Parent Property : '+prop.Name);

            //Loop throuh child recods (from the relationship)
            for(Property_Document__c pd : prop.Property_Documents__r)  {
                System.debug('Child Document : '+pd.Name);
            }
        }
    }
    
    public static void childToParentSOQL2Level()  {
        //Query child records and their related parent records
        List<Property_Document__c> pdList = [SELECT Id, Name, Property__r.Name, Property__r.Location__c 
                                            FROM Property_Document__c ];

        //Loop through each child record 
        for(Property_Document__c pd : pdList)   {
            System.debug('Child Document '+pd.Name);
            // Access parent record directly (not a list)
            System.debug('   Parent Property Name: ' + pd.Property__r.Name);
            System.debug('   Parent Property Location: ' + pd.Property__r.Location__c);
            
        }
    }

    public static void parentToChildSOQL3Level()  {
        //Query parent recrods and their related  child records 
        List<Agent__c> agentList = [SELECT Id, Name, 
                                    (SELECT Id, Name, 
                                    (SELECT Id, Name 
                                    FROM Location_Sites__r )
                                    FROM Appointments__r) 
                                    FROM Agent__c ];
        
        //Loop through each grand parent records
        for(Agent__c agnt : agentList)    {
            System.debug('GrandParent Agent : '+agnt.Name);

            //Loop through parent records (from the relationship)
            for(Appointment__c ap : agnt.Appointments__r)  {
                System.debug('Parent Appointment : '+ap.Name);

                //Loop through child records from the relationship
                for(Location_Site__c loc : ap.Location_Sites__r)    {
                    System.debug('Child Location Site : '+loc.Name);
                }
            }
        }
    }

    public static void childToParentSOQL3Level()  {
        //Query child records and their related parent & grand parent records
        List<Location_Site__c> locList = [SELECT Id, Name,
                                                Appointment__r.Name,
                                                Appointment__r.Agent__r.Name
                                                FROM Location_Site__c]; 

        //Loop through each child record 
        for(Location_Site__c loc : locList)   {
            System.debug('Child Location Site '+loc.Name);
            // Access parent record directly (not a list)
            System.debug(' Parent Appointment : ' + loc.Appointment__r.Name);
            System.debug(' Grand Parent Agent : ' + loc.Appointment__r.Agent__r.Name);
            
        }
    }

    public static void dateFilters()    {
        List<Property__c> propList1 = [SELECT Id, Name FROM Property__c WHERE CreatedDate = LAST_90_DAYS];
        List<Property__c> propList2 = [SELECT Id, Name FROM Property__c WHERE CreatedDate = TODAY];
        List<Property__c> propList3 = [SELECT Id, Name FROM Property__c WHERE CreatedDate = YESTERDAY];
        List<Property__c> propList5 = [SELECT Id, Name FROM Property__c WHERE CreatedDate = LAST_MONTH];
        List<Property__c> propList4 = [SELECT Id, Name FROM Property__c WHERE CreatedDate = LAST_FISCAL_YEAR];
        List<Property__c> propList11 = [SELECT Id, Name, CreatedDate FROM Property__c WHERE CreatedDate = LAST_N_DAYS:7];

    }

    public static void likeFilters()    {
        List<Property__c> propList6 = [SELECT Id, Name FROM Property__c  WHERE Name LIKE 'So%']; // Starts with So
        List<Property__c> propList7 = [SELECT Id, Name FROM Property__c  WHERE Name LIKE '%house']; //Ends with house
        List<Property__c> propList8 = [SELECT Id, Name FROM Property__c  WHERE Name LIKE '%Family%']; //Contains Family
    }

    public static void andOrFilters()   {
        List<Property__c> propList5 = [SELECT Id, Name FROM Property__c WHERE Bathrooms__c = 4.5 AND Bedrooms__c = 4];
        List<Property__c> propList6 = [SELECT Id, Name FROM Property__c WHERE Bathrooms__c = 4.5 OR Bedrooms__c = 4];
    }

    public static void inNOTINFilters() {
        List<Property__c> propList9 = [SELECT Id, Name, Location__r.Name FROM Property__c WHERE Location__r.Name IN ('Plano East', 'Beverly Hills', 'Coral Gables')];
        List<Property__c> propLis10 = [SELECT Id, Name, Location__r.Name FROM Property__c WHERE Location__r.Name NOT IN ('Plano East', 'Beverly Hills', 'Coral Gables')];
    }

    public static void whereFilters()  {
        List<Property__c> propList1 = [SELECT Id, Name FROM Property__c WHERE Bathrooms__c = 3];
        List<Property__c> propList2 = [SELECT Id, Name, Location__r.Name FROM Property__c WHERE Location__r.Name = 'Plano East'];
        List<Property__c> propList3 = [SELECT Id, Name, Property_Type__c FROM Property__c WHERE Property_Type__c != null];
        List<Property__c> propList4 = [SELECT Id, Name, Property_Type__c FROM Property__c WHERE Property_Type__c = null];
    }
    
    public static void offSetFilters()  {
        List<Contact> conList = [SELECT Id, Name FROM Contact LIMIT 10 OFFSET 20];
        List<Contact> conList1 = [SELECT Id, Name FROM Contact LIMIT 10 OFFSET 0];    
        List<Contact> conList2 = [SELECT Id, Name FROM Contact LIMIT 10 OFFSET 10];
    }

    public static void orderByFilters() {
        List<Opportunity> oppList = [SELECT Id, Name, Amount FROM Opportunity ORDER BY Amount Desc LIMIT 3];
        List<Opportunity> oppList1 = [SELECT Id, Name, Amount FROM Opportunity ORDER BY Amount Asc LIMIT 3];
        List<Opportunity> oppList2 = [SELECT Id, Name, Amount FROM Opportunity ORDER BY Amount ASC NULLS LAST];// it will give the records whose amount is null in last
        List<Opportunity> oppList3 = [SELECT Id, Name, Amount FROM Opportunity ORDER BY Amount DESC NULLS FIRST];// it will give the records whose amount is null in first
        List<Account> conList = [SELECT Id, Name FROM Account ORDER BY CreatedDate DESC NULLS LAST LIMIT 100];
    }

    public static void filesObjectQueries() {
        List<ContentDocument> conDocList = [SELECT Id, Title, LatestPublishedVersionId, LatestPublishedVersion.Title, LatestPublishedVersion.VersionNumber
                                                FROM ContentDocument
                                                LIMIT 5];
        for(ContentDocument conDoc : conDocList)    {
            System.debug('Content Document : '+conDoc);
        }

        List<ContentDocumentLink> conDocLnkList = [SELECT Id, ContentDocumentId, ContentDocument.Title, LinkedEntityId, LinkedEntity.Name FROM ContentDocumentLink
                                                    WHERE LinkedEntityId IN ('003gL00000GImbFQAT', '003gL00000GImbHQAT')];
        for (ContentDocumentLink cdl : conDocLnkList) {
            System.debug('ContentDocumentLink Record : '+cdl);
        }

        List<ContentVersion> conVerList = [SELECT Id, Title, FileType, VersionNumber, ContentDocumentId, ContentDocument.LatestPublishedVersionId, CreatedBy.Name, CreatedDate
                                            FROM ContentVersion
                                            WHERE IsLatest = true
                                            LIMIT 10 ];
        for(ContentVersion cver : conVerList)   {
            System.debug('Content Version record : '+cver);
        }
    }*/
}