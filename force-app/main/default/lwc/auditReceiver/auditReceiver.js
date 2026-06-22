import { LightningElement, wire } from 'lwc';
import { subscribe, MessageContext } from 'lightning/messageService';
import BANK_CHANNEL from '@salesforce/messageChannel/BankAuditChannel__c';

export default class AuditReceiver extends LightningElement {

    @wire(MessageContext) messageContext;
    receivedNote = 'In attesa di notifiche...';
    subscription = null;

    // Il connectedCallback si attiva quando il componente appare nella pagina
    connectedCallback() {
        this.handleSubscribe();
    }

    handleSubscribe() {
        if (!this.subscription) {
            this.subscription = subscribe(
                this.messageContext,
                BANK_CHANNEL,
                (message) => this.processMessage(message)
            );
        }
    }

    processMessage(message) {
    // Estraiamo i dati dal Payload ricevuto
        this.receivedNote = message.auditNote + ' (Inviato da: ' + message.operatorName + ')';
    }
}