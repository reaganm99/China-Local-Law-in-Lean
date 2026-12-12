import Std

/- 《河北省人民代表大会常务委员会人事任免办法》
河北省人民代表大会常务委员会 · 索引公布日 2023-09-21，施行日 2023-09-21
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
-/

namespace LocalLaw.«河北省».«本级».«河北省人民代表大会常务委员会人事任免办法»

/- 原文
第七条　根据省长的提名，决定副省长的个别任免；根据省长的提名，决定省人民政府秘书长和省人民政府组成部门厅长、主任的任免。
新的一届省人民政府领导人员依法选举产生后，应当在两个月内提请常务委员会决定任命省人民政府秘书长和省人民政府组成部门厅长、主任。
-/

/- 换届后的任命提请。新一届省政府领导人员依法选举产生后，省政府秘书长及组成部门厅长、主任的任命须在两个月内提请 -/
inductive IncomingOffice where
  | secretaryGeneral
  | departmentHead
  | departmentDirector

def timelyIncomingSubmission (_ : IncomingOffice) (elapsedMonths : Nat) : Bool :=
  elapsedMonths ≤ 2

theorem timelyAtTwoMonths (office : IncomingOffice) :
    timelyIncomingSubmission office 2 = true := by
  cases office <;> decide

example : timelyIncomingSubmission .secretaryGeneral 1 = true := by decide
example : timelyIncomingSubmission .departmentDirector 3 = false := by decide

/- 原文
第十二条　常务委员会任命的国家机关工作人员，其工作机构名称变更的，应当提请常务委员会重新履行任命程序；其工作机构撤销或者本人去世的，不再履行免职程序，由提请人报常务委员会备案。
-/

/- 常务委员会任命人员的机构或人员变动。机构改名须重新履行任命程序，机构撤销或本人去世则由提请人报常务委员会备案 -/
inductive AppointmentChange where
  | institutionRenamed
  | institutionAbolished
  | incumbentDied

inductive FollowUp where
  | reappointment
  | fileWithStandingCommittee
  deriving DecidableEq

def appointmentFollowUp : AppointmentChange → FollowUp
  | .institutionRenamed => .reappointment
  | .institutionAbolished => .fileWithStandingCommittee
  | .incumbentDied => .fileWithStandingCommittee

theorem abolitionAndDeathRequireFiling :
    appointmentFollowUp .institutionAbolished = .fileWithStandingCommittee ∧
    appointmentFollowUp .incumbentDied = .fileWithStandingCommittee := by
  exact ⟨rfl, rfl⟩

example : appointmentFollowUp .institutionRenamed = .reappointment := rfl
example : appointmentFollowUp .incumbentDied ≠ .reappointment := by decide

/- 原文
第十五条　常务委员会可以根据下一级人民代表大会常务委员会的报请，批准撤换该级人民法院院长。
常务委员会可以根据省人民检察院检察长的建议，撤换下级人民检察院检察长、副检察长和检察委员会委员。
常务委员会可以根据主任会议的提请，撤换省高级人民法院院长。撤换省高级人民法院院长职务，须经全国人民代表大会常务委员会批准。
-/

/- 撤换省高级人民法院院长。该项撤换以主任会议提请并经全国人民代表大会常务委员会批准为条件 -/
def provincialCourtPresidentReplacementConditions
    (directorsMeetingProposed nationalStandingCommitteeApproved : Bool) : Bool :=
  directorsMeetingProposed && nationalStandingCommitteeApproved

theorem nationalApprovalControlsAfterProposal (approved : Bool) :
    provincialCourtPresidentReplacementConditions true approved = approved := rfl

example : provincialCourtPresidentReplacementConditions true true = true := rfl
example : provincialCourtPresidentReplacementConditions true false = false := rfl
example : provincialCourtPresidentReplacementConditions false true = false := rfl

/- 原文
第十七条　提请常务委员会的人事任免案应当以书面形式提出。提请任职的，应当附被提名人简历、照片、现实表现材料、任职理由等；提请免职的，应当说明免职理由；提请撤职的，应当说明撤职理由，并提供有关的材料；请求辞职的，应当由本人写出书面辞呈，由其所在单位送交常务委员会人事任免工作机构。
人事任免案一般应当在常务委员会会议召开十五日前由有关机关送达常务委员会人事任免工作机构。
-/

/- 撤职案材料。书面提请撤职时，应说明撤职理由并提供有关材料 -/
def removalSubmissionRequirements (written reasons supportingMaterials : Bool) : Bool :=
  written && reasons && supportingMaterials

theorem supportStillRequired (supportingMaterials : Bool) :
    removalSubmissionRequirements true true supportingMaterials = supportingMaterials := rfl

example : removalSubmissionRequirements true true true = true := rfl
example : removalSubmissionRequirements true true false = false := rfl
example : removalSubmissionRequirements false true true = false := rfl

end LocalLaw.«河北省».«本级».«河北省人民代表大会常务委员会人事任免办法»
