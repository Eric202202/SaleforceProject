@RestResource(urlMapping='/BankDetails/*')
global without sharing class BankInfoRestResource {
    
     global class BankInfoDTO {
        global String name;
        global String address;
        global String swift;
    }

    @HttpGet
    global static BankInfoDTO getBankDetails() {

        BankInfoDTO dto = new BankInfoDTO();

        dto.name = 'SFDITA Bank';
        dto.address = 'Via Roma 1';
        dto.swift = 'SFDITAIT';

        return dto;
    }

}