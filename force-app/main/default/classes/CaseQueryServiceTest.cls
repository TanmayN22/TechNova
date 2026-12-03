@isTest
private class CaseQueryServiceTest {

    @TestSetup
    static void setup(){
        Account acc = new Account(Name='TestAcc1');
        insert acc;
        
        List<Case> caseList = new List<Case>();

        caseList.add(new Case(
            Subject = 'Unable to login',
            Status = 'New',
            Origin = 'Web',
            AccountId = acc.Id
        ));

        caseList.add(new Case(
            Subject = 'Payment Issue',
            Status = 'New',
            Origin = 'Web',
            AccountId = acc.Id
        ));

        insert caseList;
    }
    
    @isTest
    public static void TestClass1() {
        Account acc = [Select id, Name FROM Account WHERE Name ='TestAcc1' LIMIT 1];
        Test.startTest();
        List<Case> results = CaseQueryService.getCasesByAccountId(acc.Id);
        Test.stopTest();
        System.assertEquals(2, results.size(), 'Expected 2 cases');
        for(Case cs : results){
            System.assertEquals(acc.Id,cs.AccountId,'Case should belong to test account');
        }
    }

    @isTest
    public static void TestClass2(){
        Test.startTest();
        List<Case> result = CaseQueryService.getCasesByAccountId(null);
        Test.stopTest();
        System.assertEquals(0, result.size(), 'Expected an empty list');
    }
}