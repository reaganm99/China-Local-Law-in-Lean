import Std

/- 《江西省实施宪法宣誓制度办法》
江西省人民代表大会常务委员会 · 索引公布日 2019-09-28，施行日 2019-09-28
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920aa7502e2472
-/

namespace LocalLaw.«江西省».«本级».«江西省实施宪法宣誓制度办法»

/- 原文
第五条　县级以上地方各级人民代表大会选举的本级人民检察院检察长，在依照法定程序提请上一级人民代表大会常务委员会批准任命后，进行宪法宣誓。宣誓仪式由本级人民代表大会常务委员会主任会议组织。
-/

/- 县级以上地方检察长的宣誓。本级人大选举后，经法定程序提请上一级人大常委会批准任命后宣誓，由本级人大常委会主任会议组织。 -/
def prosecutorOathReady (countyOrAbove electedByLocalCongress requestedByLegalProcedure approvedByNextHigherStandingCommittee : Bool) : Bool :=
  countyOrAbove && electedByLocalCongress && requestedByLegalProcedure && approvedByNextHigherStandingCommittee

theorem prosecutorOathAfterApproval :
    prosecutorOathReady true true true true = true ∧
    prosecutorOathReady true true true false = false := by decide

example : prosecutorOathReady true true true true = true := by decide
example : prosecutorOathReady true true false true = false := by decide

/- 原文
第六条　在县级以上地方各级人民代表大会闭会期间，本级人民代表大会常务委员会任命或者决定任命的副省长、副市长、副县长、副区长，人民代表大会专门委员会副主任委员、委员，在依照法定程序产生后，进行宪法宣誓。宣誓仪式由本级人民代表大会常务委员会主任会议组织。
-/

/- 人大闭会期间产生的指定职务人员。县级以上地方人大闭会期间，本级人大常委会任命或决定任命条文所列政府副职或人大专门委员会成员，在依照法定程序产生后宣誓，由本级人大常委会主任会议组织。 -/
inductive RecessOffice where
  | deputyGovernor | deputyMayor | deputyCountyHead | deputyDistrictHead
  | specialCommitteeDeputyChair | specialCommitteeMember | other

def recessOathReady (office : RecessOffice)
    (countyOrAbove congressInRecess appointedByLocalStandingCommittee lawfullySelected : Bool) : Bool :=
  match office with
  | .other => false
  | _ => countyOrAbove && congressInRecess && appointedByLocalStandingCommittee && lawfullySelected

theorem recessAppointmentOath :
    recessOathReady .deputyCountyHead true true true true = true ∧
    recessOathReady .deputyCountyHead true false true true = false := by decide

example : recessOathReady .specialCommitteeMember true true true true = true := by decide
example : recessOathReady .other true true true true = false := by decide

end LocalLaw.«江西省».«本级».«江西省实施宪法宣誓制度办法»
