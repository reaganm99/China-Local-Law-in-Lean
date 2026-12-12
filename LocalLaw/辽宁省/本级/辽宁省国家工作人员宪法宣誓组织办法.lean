import Std

/- 《辽宁省国家工作人员宪法宣誓组织办法》
辽宁省人民代表大会常务委员会 · 索引公布日 2025-09-26，施行日 2025-09-26
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f9f6ea7ab1
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省国家工作人员宪法宣誓组织办法»

/- 原文
第二条　地方各级人民代表大会及县级以上地方各级人民代表大会常务委员会选举或者决定任命的国家工作人员，以及地方各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当公开进行宪法宣誓。
-/

/- 就职时公开宣誓。地方人大选举或决定任命等方式产生的国家工作人员就职时，应公开宣誓。 -/
inductive AppointmentRoute where
  | localCongressElection | localCongressDecision
  | standingCommitteeElection | standingCommitteeDecision
  | localGovernment | supervisoryCommission | court | procuratorate | other

def publicOathDue (stateEmployee takingOffice countyOrAbove : Bool)
    (route : AppointmentRoute) : Bool :=
  stateEmployee && takingOffice &&
    (match route with
     | .standingCommitteeElection | .standingCommitteeDecision => countyOrAbove
     | .localCongressElection | .localCongressDecision | .localGovernment
     | .supervisoryCommission | .court | .procuratorate => true
     | .other => false)

theorem standingCommitteeAppointeeSwearsPublicly :
    publicOathDue true true true .standingCommitteeDecision = true := rfl

example : publicOathDue true true false .court = true := rfl
example : publicOathDue true true false .standingCommitteeDecision = false := rfl
example : publicOathDue true false true .localCongressElection = false := rfl

/- 原文
第四条　县级以上地方各级人民代表大会选举和通过的下列国家工作人员，在依照法定程序产生后，进行宪法宣誓，宣誓仪式由本级人民代表大会会议主席团组织：
（一）人民代表大会常务委员会主任、副主任、秘书长、委员；
（二）省长、副省长，市长、副市长，县长、副县长，区长、副区长；
（三）监察委员会主任；
（四）人民法院院长；
（五）人民代表大会专门委员会主任委员、副主任委员、委员。
-/

/- 本级人大会议主席团组织宣誓。县级以上地方人大选举和通过的列举人员，依法定程序产生后由本级人大会议主席团组织宣誓。 -/
inductive PresidiumOathOffice where
  | standingCommitteeMember | localExecutive | supervisoryCommissionDirector
  | courtPresident | specialCommitteeMember | other

def presidiumOrganizesOath (countyOrAbove selectedByLocalCongress lawfulSelection : Bool)
    (office : PresidiumOathOffice) : Bool :=
  countyOrAbove && selectedByLocalCongress && lawfulSelection &&
    (match office with
     | .other => false
     | _ => true)

theorem listedOfficialSwearsBeforePresidium :
    presidiumOrganizesOath true true true .courtPresident = true := rfl

example : presidiumOrganizesOath true true true .specialCommitteeMember = true := rfl
example : presidiumOrganizesOath true true false .localExecutive = false := rfl
example : presidiumOrganizesOath true true true .other = false := rfl

/- 原文
第六条　县级以上地方各级人民代表大会选举的本级人民检察院检察长，经上一级人民代表大会常务委员会批准后，进行宪法宣誓，宣誓仪式由本级人民代表大会常务委员会主任会议组织。
-/

/- 本级检察长宣誓。县级以上地方人大选举本级检察长，经上一级人大常委会批准后，由本级人大常委会主任会议组织宣誓。 -/
def directorsMeetingOrganizesOath
    (countyOrAbove electedByLocalCongress sameLevelChiefProcurator approvedByUpperStandingCommittee : Bool) :
    Bool :=
  countyOrAbove && electedByLocalCongress && sameLevelChiefProcurator &&
    approvedByUpperStandingCommittee

theorem chiefProcuratorOathAwaitsApproval (countyOrAbove elected sameLevelChief : Bool) :
    directorsMeetingOrganizesOath countyOrAbove elected sameLevelChief false = false := by
  simp [directorsMeetingOrganizesOath]

example : directorsMeetingOrganizesOath true true true true = true := rfl
example : directorsMeetingOrganizesOath true false true true = false := rfl

/- 原文
第九条　县级以上地方各级人民代表大会常务委员会任命的下列检察人员，在依照法定程序产生后，进行宪法宣誓，宣誓仪式由提请任命的人民检察院组织：
（一）人民检察院检察委员会委员、检察员；
（二）人民检察院派出机构的检察长、副检察长、检察委员会委员、检察员；
（三）专门检察院的检察长、副检察长、检察委员会委员、检察员。
-/

/- 提请任命的人民检察院组织宣誓。县级以上地方人大常委会任命的列举检察人员，依法定程序产生后，由提请任命的人民检察院组织宣誓。 -/
inductive ProcuratorateOffice where
  | ordinary | dispatched | special | other

inductive ProcuratorialRole where
  | chief | deputyChief | committeeMember | procurator | other

def requestingProcuratorateOrganizesOath
    (countyOrAbove appointedByStandingCommittee lawfulAppointment : Bool)
    (office : ProcuratorateOffice) (role : ProcuratorialRole) : Bool :=
  countyOrAbove && appointedByStandingCommittee && lawfulAppointment &&
    (match office, role with
     | .ordinary, .committeeMember | .ordinary, .procurator => true
     | .dispatched, .chief | .dispatched, .deputyChief
     | .dispatched, .committeeMember | .dispatched, .procurator
     | .special, .chief | .special, .deputyChief
     | .special, .committeeMember | .special, .procurator => true
     | _, _ => false)

theorem requestingProcuratorateOrganizesForProcurator :
    requestingProcuratorateOrganizesOath true true true .ordinary .procurator = true := rfl

example : requestingProcuratorateOrganizesOath true true true .dispatched .chief = true := rfl
example : requestingProcuratorateOrganizesOath true true true .ordinary .chief = false := rfl
example : requestingProcuratorateOrganizesOath true true false .special .deputyChief = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省国家工作人员宪法宣誓组织办法»
