public with sharing class TaskTriggerHandler {

    public static void afterInsertUpdate(Map<Id,Task> vecchi,List<Task> nuovi) {

        Set<Id> accountIdToCompletionDate = new Set<Id>();

        for (Task tmp : nuovi) {

            if (tmp.Status=='Completed' && tmp.whatId != null && tmp.whatId.getSObjectType() == Account.SObjectType ) {
                    
                if (vecchi != null) {   
                    Task oldT = vecchi.get(tmp.Id);
                    if (oldT.Status!=tmp.Status) {
                        accountIdToCompletionDate.add(tmp.whatId);
                    }
                    continue;
                }

                accountIdToCompletionDate.add(tmp.whatId);
            } 
        }

        if (!accountIdToCompletionDate.isEmpty()) {
            List<Account> accounts = [SELECT Id FROM Account WHERE Id IN :accountIdToCompletionDate];

            for (Account acc : accounts) {
                acc.LastInteractionDate__c = Date.today();
            }

            update accounts;
        }
    }

    public static void beforeDelete(List<Task> vecchi) {
        for (Task tmp : vecchi) {
            if (tmp.Status.equals('Completed')) {
                tmp.Status.addError('Impossibile eliminare interazioni già completate');
            }
        }
    }
}