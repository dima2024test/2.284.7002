trigger QaClipTrigger on Account (before update) {
for (Account a : Trigger.new) {
if (a.Description == 'QA-CLIP') {
String region = null;
Integer len = region.length();
}
}
}