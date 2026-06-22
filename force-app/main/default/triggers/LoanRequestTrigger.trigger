trigger LoanRequestTrigger on LoanRequest__c (
    after update,
    after insert
) 

{
    
     switch on Trigger.operationType {

        when AFTER_UPDATE 
        {
            LoanRequestTriggerHandler.afterUpdate(trigger.oldMap, trigger.new);
        }

        when AFTER_INSERT
        {
            LoanRequestTriggerHandler.afterInsert(trigger.new);
        }

    }
}