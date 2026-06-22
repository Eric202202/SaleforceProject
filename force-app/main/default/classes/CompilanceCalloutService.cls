public with sharing class CompilanceCalloutService {
    
    @future(callout=true)
    public static void predictCustomerCountry(List<Id> accountIds) {

        List<Account> accountsToUpdate = [
            SELECT Id, FirstName, EstimatedCountry__c
            FROM Account
            WHERE Id IN :accountIds
        ];

        Http http = new Http();

        for (Account acc : accountsToUpdate) {

            String nomeCodificato = EncodingUtil.urlEncode(acc.FirstName, 'UTF-8');

            HttpRequest request = new HttpRequest();
            request.setEndpoint('https://api.nationalize.io/?name=' + nomeCodificato);
            request.setMethod('GET');
            request.setHeader('Accept', 'application/json');

            HttpResponse response = http.send(request);

            if (response.getStatusCode() == 200) {
                Map<String, Object> root =
                    (Map<String, Object>) JSON.deserializeUntyped(response.getBody());

                List<Object> countryList =
                    (List<Object>) root.get('country');

                if (countryList != null && !countryList.isEmpty()) {
                    Map<String, Object> firstCountry =
                        (Map<String, Object>) countryList[0];

                    acc.EstimatedCountry__c =
                        (String) firstCountry.get('country_id');
                } else {
                    acc.EstimatedCountry__c = 'N/A';
                }
            }
        }

        if (!accountsToUpdate.isEmpty()) {
            update accountsToUpdate;
        }
    }
}