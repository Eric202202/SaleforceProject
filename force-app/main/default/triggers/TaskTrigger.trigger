trigger TaskTrigger on Task (
    after insert,
    after update,
    before delete
) 
{
     switch on Trigger.operationType {

        when AFTER_INSERT, AFTER_UPDATE 
        {
            TaskTriggerHandler.afterInsertUpdate(trigger.oldMap, trigger.new
            );
        }

        when BEFORE_DELETE 
        {
            TaskTriggerHandler.beforeDelete(trigger.old);
        }
    }
}