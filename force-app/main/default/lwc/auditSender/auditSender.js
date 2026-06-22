import { LightningElement, wire } from 'lwc';
import { publish, MessageContext } from 'lightning/messageService';
import BANK_CHANNEL from '@salesforce/messageChannel/BankAuditChannel__c';

export default class AuditSender extends LightningElement {

    // Il contesto dei messaggi necessario per il metodo publish
    @wire(MessageContext) messageContext;
    auditValue = '';
    handleInputChange(event) {

        this.auditValue = event.target.value;
    }

    // Metodo attivato dal bottone per spedire il messaggio
    sendNotification() {

        const payload = {
            auditNote: this.auditValue,
            operatorName: 'Advisor di Filiale'
        };

        publish(this.messageContext, BANK_CHANNEL, payload);
    }
}