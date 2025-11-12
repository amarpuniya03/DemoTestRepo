/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 11-01-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-27-2025   Amar Puniya   Initial Version
**/
public with sharing class OpportunityLineItemTriggerHandler {

    public static void increment_Serial_Number_on_Opportunity_Line_Item(List<OpportunityLineItem> oppLineItemList) {
        String serialNum = ''; 
        Integer counter = 1;
        if(oppLineItemList != null && !oppLineItemList.isEmpty())   {
            for(OpportunityLineItem oppLI : oppLineItemList) {
                if(serialNum == '')  {
                    serialNum = String.valueOf(counter);
                }
                else {
                    serialNum = serialNum+',' + String.valueOf(counter);
                }            
                oppLI.Serial_Number__c = serialNum; 
                System.debug('Counter : '+counter);           
                counter++;
            }
        }        
    }

    //When a Product is added to an Opportunity, its name is added to the Opportunity Description field.
    public static void opportunity_Product_Name_to_Opportunity_Description(Map<Id, OpportunityLineItem> oppLineItemMap) {

        Set<Id> oppLineItemIdsSet = new Set<Id>();

        if(oppLineItemMap != null && !oppLineItemMap.isEmpty()) {
            for(OpportunityLineItem oppLI : oppLineItemMap.values())   {
                oppLineItemIdsSet.add(oppLI.Id);
            }
        }
        if(oppLineItemIdsSet.isEmpty()) {
            System.debug('Set is null');
        }
        else{
            System.debug('Set is not null');
        }

        List<OpportunityLineItem> oppLineItemToUpdateList = [SELECT Id, Name, Opportunity.Id FROM OpportunityLineItem  WHERE Id IN : oppLineItemIdsSet];

        Map<Id, Opportunity> oppMapToUpdate = new Map<Id, Opportunity>();

        for(OpportunityLineItem oppLIToUp : oppLineItemToUpdateList) {
            System.debug('Opp Line Item Id : '+oppLIToUp.Id);
            System.debug('Opp Line Item Name : '+oppLIToUp.Name);

            oppMapToUpdate.put(oppLIToUp.Opportunity.Id , new Opportunity(Description = oppLIToUp.Name, Id = oppLIToUp.Opportunity.Id));
        }

        if(!oppMapToUpdate.isEmpty())   {
            update oppMapToUpdate.values();
        }
    }

    //Handles sequence numbering correctly even after deletion of previous products.
    public static void opportunity_Line_Item_Serial_Number_Sequence_After_Deletion(Map<Id, OpportunityLineItem> oldOppLineItemMap) {
    Set<Id> oppLITIdsSet = new Set<Id>();
    if (oldOppLineItemMap != null && !oldOppLineItemMap.isEmpty()) {
        oppLITIdsSet.addAll(oldOppLineItemMap.keySet());
    }

    Set<Id> oppIds = new Set<Id>();
    for (OpportunityLineItem oli : oldOppLineItemMap.values()) {
        oppIds.add(oli.OpportunityId);
    }

    List<OpportunityLineItem> oppLIToUpdateList = [SELECT Id, Serial_Number__c, CreatedDate FROM OpportunityLineItem WHERE OpportunityId IN :oppIds ORDER BY CreatedDate ASC];

    String serNum = '';
    Integer counter = 1;

    for (OpportunityLineItem opLI : oppLIToUpdateList) {
        if (String.isBlank(serNum)) {
            serNum = String.valueOf(counter);
        } else {
            serNum += ',' + String.valueOf(counter);
        }
        opLI.Serial_Number__c = serNum;
        counter++;
    }

    if (!oppLIToUpdateList.isEmpty()) {
        update oppLIToUpdateList;
    }
}
    
}