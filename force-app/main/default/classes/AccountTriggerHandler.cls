public with sharing class AccountTriggerHandler {
   
    public static void after_insert(List<Account> nuovi) {

        Set<Id> ids = new Set<Id>();

        for (Account a : nuovi) {
            if (a.FirstName != null && !String.isBlank(a.FirstName))
                ids.add(a.Id);
        }

        CompilanceCalloutService.predictCustomerCountry(new List<Id>(ids));
    }
}