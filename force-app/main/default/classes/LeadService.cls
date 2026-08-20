public with sharing class LeadService {
    public static Lead getLead(String leadId, String email) {
        if (String.isNotBlank(leadId)) {
            List<Lead> leads = [
                SELECT FirstName, LastName, Email, Company, Status, Phone
                FROM Lead
                WHERE Id = :leadId
                LIMIT 1
            ];
            return leads.isEmpty() ? null : leads[0];
        }        
        if (String.isNotBlank(email)) {
            List<Lead> leads = [
                SELECT FirstName, LastName, Email, Company, Status, Phone
                FROM Lead
                WHERE Email = :email
                LIMIT 1
            ];
            return leads.isEmpty() ? null : leads[0];
        }      
        return null;
    }

    public static Id createTask(Lead lead, String subject, String description, String priority, String status) {
        if (lead == null) {
            return null;
        }
        Task newTask = new Task(
            WhoId = lead.Id,
            Subject = String.isNotBlank(subject) ? subject : 'Follow up',
            Description = description,
            Priority = String.isNotBlank(priority) ? priority : 'Normal',
            Status = String.isNotBlank(status) ? status : 'Not Started',
            ActivityDate = Date.today().addDays(1)
        );
        insert newTask;
        return newTask.Id;
    }
}