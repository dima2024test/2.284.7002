public class QaFlowAction {
@InvocableMethod(label='QA Fail Action')
public static void run(List<Id> ids) {
Account acc = [SELECT Id, Description FROM Account WHERE Id IN :ids LIMIT 1];
acc.Description = null;
Integer len = acc.Description.length();
}
}