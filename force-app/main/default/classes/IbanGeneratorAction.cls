public with sharing class IbanGeneratorAction {
    
    @InvocableMethod(label='Generate Technical IBAN' description='Restituisce stringa IBAN fittizia')
    public static List<String> generateIbanTechnicalCode(List<ID> accountIds) {

        List<String> codes = new List<String>();

        for (Id ids : accountIds) {
            codes.add('IT99C01234'+ ids);
        }

        return codes;
    }
}