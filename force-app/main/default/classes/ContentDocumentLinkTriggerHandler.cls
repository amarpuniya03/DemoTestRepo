/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 10-30-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-29-2025   Amar Puniya   Initial Version
**/
public with sharing class ContentDocumentLinkTriggerHandler {
    //When a file is uploaded to a Contact, it is automatically added to the parent Account.
public static void upload_Files_on_Contact_Reflected_on_Account(List<ContentDocumentLink> newConDocLnkList) {
    
    Set<Id> conIdSet = new Set<Id>();

    if (newConDocLnkList != null && !newConDocLnkList.isEmpty()) {
        for (ContentDocumentLink cdl : newConDocLnkList) {
                conIdSet.add(cdl.LinkedEntityId);
            
        }
    }

    List<Contact> conList = [SELECT Id, AccountId FROM Contact  WHERE Id IN :conIdSet AND AccountId != NULL];

    //Humne ye isliye kiya jisse Contact and Account dono ki id ek saath map kr ske.
    Map<Id, Id> conToAccMap = new Map<Id, Id>();
    for (Contact con : conList) {
        conToAccMap.put(con.Id, con.AccountId);
    }

    List<ContentDocumentLink> newAccDocLinks = new List<ContentDocumentLink>();

    for (ContentDocumentLink cdl : newConDocLnkList) {
        //if (conToAccMap.containsKey(cdl.LinkedEntityId)) {
            newAccDocLinks.add(new ContentDocumentLink(
                ContentDocumentId = cdl.ContentDocumentId,
                LinkedEntityId = conToAccMap.get(cdl.LinkedEntityId) 
            ));
        //}
    }
    if (!newAccDocLinks.isEmpty()) {        
            insert newAccDocLinks;
        }
    }

    //If a file is deleted from a Contact, a related checkbox (File_Empty__c) is set to false.
    public static void file_Deletion_Updates_Checkbox(List<ContentDocumentLink> oldConDocLinkList)  {

        Set<Id> conIdsSet = new Set<Id>();

        if(oldConDocLinkList != null && !oldConDocLinkList.isEmpty())   {
            for(ContentDocumentLink cdl : oldConDocLinkList)    {
                conIdsSet.add(cdl.LinkedEntityId);
            }
        }

        List<Contact> conToUpdate = [SELECT Id, File_Empty__c, (SELECT LinkedEntityId FROM ContentDocumentLinks) FROM Contact WHERE Id IN : conIdsSet];

        for(Contact con : conToUpdate)    {
            con.File_Empty__c = false;
        }

        if(!conToUpdate.isEmpty())  {
            update conToUpdate;
        }
    }

    //When a file with Name "Status Request" and Type PDF is uploaded to an Account, otherwise trigger gives error.
    public static void trigger_for_Specific_PDF_Upload_on_Account(List<ContentDocumentLink> newConDocLinkList)  { 
        //System.debug('Method Started : ');  
        Set<Id> accFileIds = new Set<Id>();

        if(!newConDocLinkList.isEmpty())    {
            for (ContentDocumentLink cdl : newConDocLinkList)   {
                accFileIds.add(cdl.ContentDocumentId);
            }
        }
        //System.debug('Con Doc Ids Set : '+accFileIds);

        Map<Id, ContentDocument> docMap = new Map<Id, ContentDocument>([SELECT Id, Title, FileType FROM ContentDocument WHERE Id IN :accFileIds]);
        //System.debug('Map : '+docMap);

        for(ContentDocumentLink cdl : newConDocLinkList)    {
            if(docMap.get(cdl.ContentDocumentId).Title != 'Status Request' || docMap.get(cdl.ContentDocumentId).FileType != 'PDF') {
                //System.debug('If is true');
                cdl.addError('Only File Name Status Request and Type PDF can be uploaded');
                //System.debug('Error added');
            }
        }
    }
} 
    
