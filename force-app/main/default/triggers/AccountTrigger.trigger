/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-10-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-23-2025   Amar Puniya   Initial Version
**/
trigger AccountTrigger on Account (before insert, before update, after insert, after update, before delete, after delete, after undelete) {
    // if(!TriggerHelper.hasRun)   {
    //     TriggerHelper.hasRun = true;
        if(Trigger.isBefore)    {
            if(Trigger.isInsert)    {
                /*AccountTriggerHandler.setIndustry_And_Description(Trigger.new);
                AccountTriggerHandler.setBillingAdd_To_ShippingAdd(Trigger.new);
                AccountTriggerHandler.account_Rating_Update(Trigger.new);
                AccountTriggerHandler.copy_Billing_to_Shipping_Address(Trigger.new);*/
                //AccountTriggerHandler.countTransactions(Trigger.new);

            //AccountTriggerHandler.prevent_Duplicate_Account_by_Name(Trigger.new);
            }
            if(Trigger.isUpdate)    {
                // AccountTriggerHandler.setBillingAdd_To_ShippingAdd(Trigger.new);
                // AccountTriggerHandler.account_Rating_Update(Trigger.new);   
            }
            if(Trigger.isDelete)    {
                //AccountTriggerHandler.protect_Account_from_Deletion(Trigger.old);
            }
        }
        if(Trigger.isAfter) {
            if(Trigger.isInsert)    {
                // AccountTriggerHandler.create_Related_Contact_on_Account_Creation(Trigger.newMap);
                // AccountTriggerHandler.create_Related_Opportunity_on_Account_Creation(Trigger.newMap);
                // AccountTriggerHandler.banking_Accounts_Contact_Creation(Trigger.newMap);
                // AccountTriggerHandler.dynamic_Contact_Creation_by_Number_of_Locations(Trigger.new,Trigger.oldMap);
                // AccountTriggerHandler.dynamic_Contact_Creation_by_Number_of_Contacts_Field(Trigger.new, Trigger.oldMap);
                // AccountTriggerHandler.conditional_Contact_and_Opportunity_Creation(Trigger.newMap);
                // AccountTriggerHandler.dynamic_Contact_Creation_and_Deletion_by_Number_of_Contacts(Trigger.new, Trigger.oldMap);
                //this for future methods
                // List<Id> accIds = new List<Id>();
                // for(Account acc : Trigger.new)  {
                //     accIds.add(acc.Id);
                // }
                // if(!accIds.isEmpty())   {
                //     FutureHandler.sendWelcomeEmail(accIds);
                // }

                List<Id> accIds2 = new List<Id>();
                for(Account acc : Trigger.new){
                    accIds2.add(acc.Id);
                }

                if(!accIds2.isEmpty()){
                    FutureHandler.sendTemplateEmailByUsingId(accIds2);
                }
            }
            
            if(Trigger.isUpdate)    {
                // AccountTriggerHandler.update_Account_Phone_in_Contacts(Trigger.newMap, Trigger.oldMap);
                // AccountTriggerHandler.dynamic_Contact_Creation_by_Number_of_Locations(Trigger.new,Trigger.oldMap);
                // AccountTriggerHandler.dynamic_Contact_Creation_by_Number_of_Contacts_Field(Trigger.new, Trigger.oldMap);
                // if(!TriggerHelper.hasRun)   {
                //     TriggerHelper.hasRun = true;
                //     AccountTriggerHandler.close_Old_Opportunities(Trigger.newMap, Trigger.oldMap);
                // }
                // AccountTriggerHandler.update_Opportunities_When_Account_Deactivated(Trigger.oldMap, Trigger.newMap);
                // //AccountTriggerHandler.updateContacts(Trigger.new);
                // AccountTriggerHandler.dynamic_Contact_Creation_and_Deletion_by_Number_of_Contacts(Trigger.new, Trigger.oldMap);
               //AccountTriggerHandler1.readOnlyFieldErrorDemo(Trigger.new);

                // if(!TriggerHelper.hasRun)   {
                //     TriggerHelper.hasRun = true;
                //     //RecursiveTriggerDemo.updateAccount(Trigger.old);
                // }
                    AccountTriggerHandler.active_CheckBox_Dependency_Between_Parent_and_Child(Trigger.newMap);
            }
            if(Trigger.isInsert || Trigger.isUpdate)    {
                List<Id> accIds = new List<Id>();
                for(Account acc : Trigger.new){
                    accIds.add(acc.Id);
                }               
                FutureHandler.updateContactCount(accIds);
            }
        } 
   // }
}   
