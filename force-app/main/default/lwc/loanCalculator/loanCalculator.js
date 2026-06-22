import { LightningElement } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class LoanCalculator extends LightningElement {
    amount;
    rate;
    months;
    monthlyInstallment;

    handleChange(event) {
        this[event.target.name] = Number(event.target.value);
    }

    calculate() {
        if (!this.amount || !this.rate || !this.months) {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Errore',
                    message: 'Compila tutti i campi prima di calcolare.',
                    variant: 'error'
                })
            );
            return;
        }

        const monthlyRate = (this.rate / 100) / 12;

        this.monthlyInstallment = (
            this.amount *
            (monthlyRate * Math.pow(1 + monthlyRate, this.months)) /
            (Math.pow(1 + monthlyRate, this.months) - 1)
        ).toFixed(2);
    }
}