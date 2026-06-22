public class LoanCalloutService {
    
    @future(callout=true)
    public static void updateInterestRateAsync(Set<Id> loanRequestIds) {

        for (Id ids : loanRequestIds) {
            System.debug(ids);
        }

        Http http = new Http();
        HttpRequest request = new HttpRequest();

        request.setEndpoint('https://data-api.ecb.europa.eu/service/data/FM/D.U2.EUR.4F.KR.MRR_RT.LEV?lastNObservations=1&format=jsondata');
        request.setMethod('GET');
        request.setHeader('Accept', 'application/json');

        HttpResponse response = http.send(request);
        System.debug('Prima di entrare');

        if (response.getStatusCode() == 200) {
            System.debug('entered');
            Map<String, Object> results =
                (Map<String, Object>) JSON.deserializeUntyped(response.getBody());

            Map<String, Object> dataSetsArray =
                (Map<String, Object>) ((List<Object>) results.get('dataSets'))[0];

            Map<String, Object> series =
                (Map<String, Object>) dataSetsArray.get('series');

            Map<String, Object> specificSeries =
                (Map<String, Object>) series.get('0:0:0:0:0:0:0');

            Map<String, Object> observations =
                (Map<String, Object>) specificSeries.get('observations');

            List<Object> obsValue =
                (List<Object>) observations.get('0');

            Decimal bceRate = Decimal.valueOf(String.valueOf(obsValue[0]));

            List<LoanRequest__c> loansToUpdate = [
                SELECT Id
                FROM LoanRequest__c
                WHERE Id IN :loanRequestIds
            ];

            for (LoanRequest__c loan : loansToUpdate) {
                loan.AnnualInterestRate__c = bceRate + 2.0;
                System.debug(loan.AnnualInterestRate__c);
            }

            if (!loansToUpdate.isEmpty()) {
                update loansToUpdate;
            }
            else {
                System.debug('vuoto');
            }
        }
    }
}