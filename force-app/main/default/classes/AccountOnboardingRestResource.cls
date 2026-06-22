@RestResource(urlMapping='/NewClient/*')
global without sharing class AccountOnboardingRestResource {
  
     global class ResponseDTO {
        global Boolean success;
        global String message;
        global Id accountId;
    }

    @HttpPost
    global static ResponseDTO createPersonAccount(
        String firstname,
        String lastname,
        String taxcode,
        String email,
        String phone
    ) {
        ResponseDTO response = new ResponseDTO();

        Id personAccTypeId = Schema.SObjectType.Account
            .getRecordTypeInfosByDeveloperName()
            .get('PersonAccount')
            .getRecordTypeId();

        Account accountRecord = new Account();
        accountRecord.RecordTypeId = personAccTypeId;
        accountRecord.FirstName = firstName;
        accountRecord.LastName = lastName;
        accountRecord.TaxCode__c = taxcode;
        accountRecord.PersonEmail = email;
        accountRecord.Phone = phone;

        insert accountRecord;

        response.success = true;
        response.message = 'Person Account creato correttamente';
        response.accountId = accountRecord.Id;

        return response;
    }
}