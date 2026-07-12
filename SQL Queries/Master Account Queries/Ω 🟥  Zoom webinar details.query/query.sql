select A.id,
A.zoom_app__Contact__c,
A.zoom_app__Webinar_Topic__c,
A.zoom_app__is_Attendeed__c,
A.zoom_app__Lead__c,
B.zoom_app__Start_Time__c,
B.zoom_app__End_Time__c,
B.zoom_app__Agenda__c,
B.zoom_app__Status__c,
B.zoom_app__Webinar_Id__c,
C.zoom_app__First_Name__c,
C.zoom_app__Last_Name__c,
C.zoom_app__Email__c,
C.zoom_app__State__c,
C.zoom_app__Country__c,
D.FinServ__Id as FinServ__Id

from ent.[zoom_app__Zoom_Webinar_History__c_Salesforce_1] A
join ent.[zoom_app__Zoom_Webinar__c_Salesforce] B on
B.id = A.zoom_app__Zoom_Webinar__c
join ent.[zoom_app__Zoom_Webinar_Registrant__c_Salesforce] C
on C.id= A.zoom_app__Zoom_Webinar_Registrant__c
left join [Master_Client_DE] D on 
A.zoom_app__Contact__c = D.PersonContactId