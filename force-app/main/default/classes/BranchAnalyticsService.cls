public with sharing class BranchAnalyticsService {
    
    public static void generatePerformanceReport() {

        List<AggregateResult> res = [SELECT 
            Status__c, 
            SUM(Amount__c) totale,
            AVG(Amount__c) media
            FROM LoanRequest__c
            GROUP BY Status__c 
        ];

        for (AggregateResult ar : res) {
            String status = (String) ar.get('Status__c');
            Decimal totale = (Decimal) ar.get('totale');
            Decimal media = (Decimal) ar.get('media');

            System.debug('Status: ' + status + ', Totale: ' + totale + ', Media: ' + media);
        }
    }
}