// This is a service class , a centralized class for our triggers/LWC can resuse it.
public with sharing class CaseQueryService {
    public static List<Case> getCasesByAccountId(Id accountId){
        if(accountId == null){
            return new List<Case>();
        } 
        List<Case> cas = [Select Id, CaseNumber, Subject, Status, Priority, CreatedDate, Owner.Name From Case WHERE AccountId = :accountId ORDER BY CreatedDate DESC];
        return cas;
    }
}