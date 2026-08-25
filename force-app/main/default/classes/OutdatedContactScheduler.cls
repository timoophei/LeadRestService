public class OutdatedContactScheduler implements Schedulable {

    public void execute(SchedulableContext sc) {
        OutdatedContactService.processOutdatedContacts();
    }

    // System.schedule('Outdated Contacts Daily Job', '0 0 9 * * ?',тnew OutdatedContactScheduler());
}