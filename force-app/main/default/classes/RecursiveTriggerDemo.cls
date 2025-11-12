/**
 * @description       : 
 * @author            : Amar Puniya
 * @group             : 
 * @last modified on  : 10-30-2025
 * @last modified by  : Amar Puniya
 * Modifications Log
 * Ver   Date         Author        Modification
 * 1.0   10-30-2025   Amar Puniya   Initial Version
**/
public with sharing class RecursiveTriggerDemo {
    public static void updateAccount(List<Account> oldAccList)   {
        List<Account> accToUpdate = new List<Account>();
        //static Integer a
        for (Account acc : oldAccList) {
            Account temp = new Account(Id = acc.Id);
            temp.Description = 'Updated in after trigger';
            accToUpdate.add(temp);
        }

        if (!accToUpdate.isEmpty()) {
            update accToUpdate; // ✅ safe update, no “read-only” error
        }
    }

    /*Step 1:

            Tu Salesforce UI se ek Account record update karta hai.
            → Trigger fire hota hai (because it's after update).

    Step 2:

        Trigger call karta hai handler method:
        AccountTriggerHandler.updateAccount(Trigger.old);

        Ye method fir se usi Account ko update kar deta hai:
        update accToUpdate;

        Step 3:

Jab ye update DML chalta hai, to Salesforce dekhta hai:

“Ohh Account update hua! Uska trigger fir se run karna padega!” 😅

To trigger fir se chal jata hai.
Ab ye fir updateAccount() method call karta hai,
aur wo fir update accToUpdate chalata hai

Step 4:P

Fir se Account update hua, fir se trigger fire hua,
fir se update hua → fir se trigger → fir se update...

Yani ek endless loop ban gaya

Step 5:

Salesforce maximum 16 nested trigger executions allow karta hai.
16 baar ye cycle repeat hone ke baad, wo bolta hai:

System.DmlException: maximum trigger depth exceeded

     */
}