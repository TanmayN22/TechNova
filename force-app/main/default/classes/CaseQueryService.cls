// This is a service class , a centralized class for our triggers/LWC can resuse it.
public with sharing class CaseQueryService {
    public static List<Case> getCasesByAccountId(Id accountId){
        if(accountId == null){
            return new List<Case>();
        } 
        List<Case> cas = [Select Id, CaseNumber, Subject, Status, Priority, CreatedDate, Owner.Name From Case WHERE AccountId = :accountId ORDER BY CreatedDate DESC];
        return cas;
    }

    public static List<Case> getOpenCases(){
        List<Case> ocs = [Select Id, CaseNumber, Subject, Status, Priority, CreatedDate, Owner.Name, Case_Category__c, SLA_Deadline__c, Escalated__c  From Case Where IsClosed = false  ORDER BY CreatedDate DESC ];
        Map<String, Integer> priorityRank = new Map<String,Integer>{
            'High' => 1,
            'Medium' => 2,
            'Low' => 3
        };

        List<Case> highCases = new List<Case>();
        List<Case> mediumCases = new List<Case>();
        List<Case> lowCases = new List<Case>();
        List<Case> otherCases = new List<Case>();

        if(ocs.Priority != Null && priorityRank.contains(ocs.Priority)){
            Integer rank = priorityRank.get(ocs.Priority);
            if(rank == 1){
                highCases.add(ocs);
            } else if (rank == 2){
                mediumCases.add(ocs);
            } else if ( rank == 3){
                lowCases.add(ocs);
            } else {
                otherCases.add(ocs);
            }
        } else {
            Integer rank = 99;
        }

        List<Case> AllCases = new List<Case>();

        AllCases.addAll(highCases);
        AllCases.addAll(mediumCases);
        AllCases.addAll(lowCases);
        AllCases.addAll(otherCases);


        return AllCases;
    }
}