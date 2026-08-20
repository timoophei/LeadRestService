public with sharing class OutdatedContactService {

    public static List<Contact> getOutdatedContacts() {
        return [
            SELECT Name, OwnerId, Owner.Email, Owner.Name
            FROM Contact
            WHERE IsOutdated__c = true
        ];
    }

    public static Map<Id, List<Contact>> groupByOwner(List<Contact> contacts) {
        Map<Id, List<Contact>> contactsByOwner = new Map<Id, List<Contact>>();
        for (Contact con : contacts) {
            if (!contactsByOwner.containsKey(con.OwnerId)) {
                contactsByOwner.put(con.OwnerId, new List<Contact>());
            }
            contactsByOwner.get(con.OwnerId).add(con);
        }
        return contactsByOwner;
    }

    public static String buildEmailBody(List<Contact> contacts) {

        return null;
    }

    public static void sendEmail(String ownerEmail, String body) {
       
    }

    public static void processOutdatedContacts() {
        List<Contact> outdatedContacts = getOutdatedContacts();
        Map<Id, List<Contact>> contactsByOwner = groupByOwner(outdatedContacts);

        for (Id ownerId : contactsByOwner.keySet()) {



        }
    }
}
