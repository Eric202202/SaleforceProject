public with sharing class LoanRequestTriggerHandler {
    
    public static void afterUpdate(Map<Id,LoanRequest__c> vecchi, List<LoanRequest__c> nuovi) {
        
        if (System.isFuture() || System.isBatch()) return;
        
        Set<Id> loanRequestIds = new Set<Id>();
        Set<Id> loanIdsWithInterestNull = new Set<Id>();

        for (LoanRequest__c lr : nuovi) {
            
            if (lr.AnnualInterestRate__c == null) {
                loanIdsWithInterestNull.add(lr.Id);
            }

            LoanRequest__C oldVal = vecchi.get(lr.Id);
            if (lr.Status__c != null && lr.Status__c == 'Approved' && oldVal.Status__c != lr.Status__c){
                loanRequestIds.add(lr.Account__c);
            }
        }

        LoanCalloutService.updateInterestRateAsync(new Set<Id>(loanIdsWithInterestNull));

        List<Task> tasksRelated = [
            SELECT Id, WhatId, Status
            FROM Task
            WHERE WhatId IN :loanRequestIds
            AND Status != 'Completed'
        ];

        if (!tasksRelated.isEmpty()) {
            for(Task t : tasksRelated) {
            t.Status = 'Completed';
            t.Description ='Chiuso automaticamente per approvazione pratica';
         }
        }
        
        update tasksRelated;
    }

    public static void afterInsert(List<LoanRequest__c> nuovi) {
        Set<Id> loanIdsWithInterestNull = new Set<Id>();

        for (LoanRequest__c lr : nuovi) {
            if (lr.AnnualInterestRate__c == null) {
                loanIdsWithInterestNull.add(lr.Id);
            }
        }

        if (!loanIdsWithInterestNull.isEmpty())
            LoanCalloutService.updateInterestRateAsync(new Set<Id>(loanIdsWithInterestNull));
        else {
                System.debug('vuoto');
        }
    }

}