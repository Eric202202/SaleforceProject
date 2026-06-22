@RestResource(urlMapping='/UserLoans/*')
global without sharing class LoanSearchRestResource {
    
    global class RequestStatusDTO {
        global RequestStatusDTO(List<LoanRequest__c> l) {
            LoanList = l;
        } 

        global RequestStatusDTO(String error) {
            errorMsg = error;
        }

        global List<LoanRequest__c> loanList;
        String errorMsg;
    }

    @HttpGet
    global static RequestStatusDTO loanRequestStatus() {

        String name = RestContext.request.params.get('name');

        List<LoanRequest__c> lr = [SELECT Id, Account__c, Amount__c, Status__c FROM LoanRequest__c WHERE Account__r.Name = :name];

        if (!lr.isEmpty())
            return new RequestStatusDTO(lr);
        else {
            return new RequestStatusDTO('Nessuna Richiesta associata all\'account ' + name);
        }
    }
}