public with sharing class OutdatedContactService {

    
    private static List<Contact> getOutdatedContacts() {
        return [SELECT Name, OwnerId, Owner.Email
            FROM Contact
            WHERE (Is_Outdated__c = true AND Owner.Email != null)];
    }

    private static Map<Id, List<Contact>> groupByOwner(List<Contact> contacts) {
        Map<Id, List<Contact>> result = new Map<Id, List<Contact>>();
        for (Contact con : contacts) {
            if (!result.containsKey(con.OwnerId)) {
                result.put(con.OwnerId, new List<Contact>());
            }
            result.get(con.OwnerId).add(con);
        }
        return result;
    }

    private static String buildEmailBody(List<Contact> contacts) {
        String baseUrl = URL.getOrgDomainUrl().toExternalForm();
        String body = 'Contacts that need review:<br/><br/>';
        for (Contact con : contacts) {
            body += 'Contact <a href="' + baseUrl + '/' + con.Id + '">' + con.Name + '</a><br/>';
        }
        return body;
    }

    private static void sendEmail(String email, String body) {
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        mail.setToAddresses(new String[]{ email });
        mail.setSubject('The list of possible outdated Contacts that needs review!');
        mail.setHtmlBody(body);
        mail.setSaveAsActivity(false);
        Messaging.sendEmail(new Messaging.SingleEmailMessage[]{ mail });
    }

    public static void processOutdatedContacts() {
        List<Contact> contacts = getOutdatedContacts();
        if (contacts.isEmpty()) return;
        Map<Id, List<Contact>> contactsByOwner = groupByOwner(contacts);
        for (Id ownerId : contactsByOwner.keySet()) {
            List<Contact> ownerContacts = contactsByOwner.get(ownerId);
            String body = buildEmailBody(ownerContacts);
            sendEmail(ownerContacts[0].Owner.Email, body);
        }
    }
}
