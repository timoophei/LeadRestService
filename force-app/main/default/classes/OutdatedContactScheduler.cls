public class OutdatedContactScheduler implements Schedulable {

    public void execute(SchedulableContext sc) {
        OutdatedContactService.processOutdatedContacts();
    }
}