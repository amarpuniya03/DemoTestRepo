/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-01-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-26-2025   Amar Puniya   Initial Version
**/
public with sharing class LeadTriggerHandler {

    //When a Lead is created or updated, the trigger checks if the Email already exists in any Contact or Lead, and prevents duplicate creation.

   public static void prevent_Duplicate_Email_in_Leads(List<Lead> newLeadList, Map<Id, Lead> oldLeadMap) {
    
    Set<String> emailSet = new Set<String>();

    if (newLeadList != null && !newLeadList.isEmpty()) {
        for (Lead ld : newLeadList) {
            emailSet.add(ld.Email);
        }
    }

    if (oldLeadMap != null && !oldLeadMap.isEmpty()) {
        for (Lead ld : oldLeadMap.values()) {
            emailSet.add(ld.Email);
        }
    }

    List<Lead> existingLeads = [SELECT Id, Email FROM Lead WHERE Email IN :emailSet];
    
    List<Contact> existingContacts = [SELECT Id, Email FROM Contact WHERE Email IN :emailSet];

    Set<String> existingEmails = new Set<String>();

    for (Lead ld : existingLeads) {
        existingEmails.add(ld.Email);
    }

    for (Contact con : existingContacts) {
        existingEmails.add(con.Email);
    }

    for (Lead ld : newLeadList) {
        if (ld.Email != null && existingEmails.contains(ld.Email)) {
            ld.addError('A lead or contact already of this email');
        }
    }
}

    //Non-admin users are prevented from updating the Status field on Lead records.
    public static void restrict_Lead_Status_Update(List<Lead> newLeadList, Map<Id,Lead> oldLeadMap) {

    Id presntUserId = UserInfo.getUserId();
    Profile presntProfile = [SELECT Id, Name FROM Profile WHERE Id = :UserInfo.getProfileId() LIMIT 1];

    

    for(Lead ld : newLeadList) {
        String newStatus = ld.Status;
        String oldStatus = oldLeadMap.get(ld.Id).Status;

        if(newStatus != oldStatus) {
            if(!(presntProfile.Name == 'System Administrator')) {
                ld.Status.addError('Only admin can status change');
            }
        }
    }
}

}