import Std

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
浙江省人民代表大会常务委员会 · 索引公布日 2020-07-31，施行日 2020-07-31
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
-/

namespace LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国村民委员会组织法》办法»

/- 原文
第十六条　村民会议向村民代表会议授权，可以通过召开村民会议或者村民书面表决形式进行，也可以在村民会议通过的村民自治章程中明确。授权应当明确授权事项、授权期限。
-/

/- 村民会议向村民代表会议授权。采用三种法定形式之一，并明确事项和期限 -/
inductive AuthorizationForm where
  | villageMeeting | writtenBallot | approvedAutonomyCharter | other

def delegationConforms (form : AuthorizationForm) (matterSpecified termSpecified : Bool) : Bool :=
  match form with
  | .villageMeeting | .writtenBallot | .approvedAutonomyCharter =>
      matterSpecified && termSpecified
  | .other => false

theorem delegationRequiresSpecifiedTerm (form : AuthorizationForm)
    (matterSpecified termSpecified : Bool)
    (h : delegationConforms form matterSpecified termSpecified = true) :
    termSpecified = true := by
  cases form <;> cases termSpecified <;> cases matterSpecified <;>
    simp_all [delegationConforms]

example : delegationConforms .writtenBallot true true = true := by decide
example : delegationConforms .approvedAutonomyCharter true false = false := by decide
example : delegationConforms .other true true = false := by decide

/- 原文
第三十三条　村民委员会成员、村务监督委员会成员以及由村民或者村集体承担误工补贴的聘用人员，应当接受村民会议或者村民代表会议对其履行职责情况的民主评议。民主评议每年至少进行一次。民主评议结果应当当场公布。
村民委员会成员、村务监督委员会成员连续两次被评议为不称职的，其职务自行终止。
-/

/- 民主评议与职务自行终止。村民委员会或村务监督委员会成员连续两次被评议为不称职，职务自行终止 -/
inductive ReviewRole where
  | villageCommitteeMember | supervisoryCommitteeMember | hiredStaff

def officeTerminates (role : ReviewRole) (previousIncompetent latestIncompetent : Bool) : Bool :=
  match role with
  | .villageCommitteeMember | .supervisoryCommitteeMember =>
      previousIncompetent && latestIncompetent
  | .hiredStaff => false

theorem supervisoryMemberLosesOfficeAfterTwoConsecutiveRatings
    (previousIncompetent latestIncompetent : Bool)
    (hp : previousIncompetent = true) (hl : latestIncompetent = true) :
    officeTerminates .supervisoryCommitteeMember previousIncompetent latestIncompetent = true := by
  simp [officeTerminates, hp, hl]

example : officeTerminates .villageCommitteeMember true true = true := by decide
example : officeTerminates .supervisoryCommitteeMember false true = false := by decide
example : officeTerminates .hiredStaff true true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国村民委员会组织法》办法»
