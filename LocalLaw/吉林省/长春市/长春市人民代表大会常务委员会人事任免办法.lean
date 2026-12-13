import Std

/- 《长春市人民代表大会常务委员会人事任免办法》
长春市人民代表大会常务委员会 · 索引公布日 2023-04-16，施行日 2023-04-16
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
-/

namespace LocalLaw.«吉林省».«长春市».«长春市人民代表大会常务委员会人事任免办法»

/- 原文
第二十三条　市人大常委会会议审议提请任命市人民政府秘书长、局长、委员会主任等政府组成人员，市监察委员会副主任，市中级人民法院副院长，市人民检察院副检察长时，拟任命人员应当到会作供职发言。供职发言材料印发常委会会议。
市人民代表大会换届后，拟任命的新一届市人民政府组成人员中，继续提名担任原部门领导职务的可以不再作供职发言。
-/

/- 市人大常委会审议市政府组成人员提请任命时的供职发言。市政府组成人员的提请任命经常委会会议审议时原则上到会发言。大会换届后，新一届人员继续提名担任原部门领导职务的可以免作。 -/
def governmentAppointmentSpeechRequired (underReview afterTermChange inNewGovernment renominatedForOriginalDepartmentLeadership : Bool) : Bool :=
  underReview && !(afterTermChange && inNewGovernment && renominatedForOriginalDepartmentLeadership)

theorem governmentSpeechCanBeOmittedIffRenewalConditions (afterChange newGovernment sameDepartment : Bool) :
    governmentAppointmentSpeechRequired true afterChange newGovernment sameDepartment = false ↔
      afterChange = true ∧ newGovernment = true ∧ sameDepartment = true := by
  cases afterChange <;> cases newGovernment <;> cases sameDepartment <;>
    simp [governmentAppointmentSpeechRequired]

example : governmentAppointmentSpeechRequired true true true true = false := rfl
example : governmentAppointmentSpeechRequired true true true false = true := rfl
example : governmentAppointmentSpeechRequired true false true true = true := rfl

end LocalLaw.«吉林省».«长春市».«长春市人民代表大会常务委员会人事任免办法»
