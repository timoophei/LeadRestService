@RestResource(urlMapping='/LeadService/*')
global with sharing class LeadRestService {

    @HttpGet
    global static Lead getLead() {
        RestRequest request = RestContext.request;
        String leadId = request.requestURI.substring(request.requestURI.lastIndexOf('/') + 1);
        String email = request.params.get('email');
        return LeadService.getLead(leadId, email);
    }

    @HttpPost
    global static Id createTask(String leadId, String email, String subject, String description, String priority, String status) {
        Lead lead = LeadService.getLead(leadId, email);
        if (lead == null) {
            RestContext.response.statusCode = 404;
            return null;
        }
        return LeadService.createTask(lead, subject, description, priority, status);
    }
}