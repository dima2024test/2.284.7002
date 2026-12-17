public class PharosQaInvoiceService implements Queueable {
public void execute(QueueableContext ctx) {
Account acc = [SELECT Id, Name FROM Account WHERE Name LIKE 'QA-ERR-26%' ORDER BY CreatedDate LIMIT 1];
acc.Name = acc.Name + ' QA-FAIL';
try {
update acc;
} catch (DmlException e) {
throw new DmlException('QA-3183 run ' + System.now().getTime() + ' for ' + acc.Id + ': ' + e.getDmlMessage(0));
}
}
}