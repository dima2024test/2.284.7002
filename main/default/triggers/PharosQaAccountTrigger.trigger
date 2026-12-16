trigger PharosQaAccountTrigger on Account (before update) {
for (Account a : Trigger.new) {
if (a.Name != null && a.Name.contains('QA-FAIL')) {
String region = null;
Integer len = region.length();
}
}
}