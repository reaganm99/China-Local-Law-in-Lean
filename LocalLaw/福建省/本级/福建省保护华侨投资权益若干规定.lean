import Std

/- 《福建省保护华侨投资权益若干规定》
福建省人民代表大会常务委员会 · 索引公布日 2002-04-05，施行日 2002-04-05
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286422002315
-/

namespace LocalLaw.«福建省».«本级».«福建省保护华侨投资权益若干规定»

/- 原文
第十三条　任何行政职能部门和个人都必须尊重华侨投资企业合法的经营管理权。未经法定程序，任何行政职能部门不得擅自决定华侨投资企业停产停业;按照法律、法规规定的权限和程序作出停产停业处理的，应报企业所在地的县以上人民政府备案。
-/

/- 行政职能部门作出华侨投资企业停产停业处理。依照法定权限和程序作出的处理，应向企业所在地的县以上人民政府备案。 -/
def requiresSuspensionFiling (hasStatutoryAuthority followsStatutoryProcedure : Bool) : Bool :=
  hasStatutoryAuthority && followsStatutoryProcedure

theorem lawfulSuspensionRequiresFiling :
    requiresSuspensionFiling true true = true := rfl

example : requiresSuspensionFiling true true = true := rfl
example : requiresSuspensionFiling true false = false := rfl
example : requiresSuspensionFiling false true = false := rfl

/- 原文
第十四条　对华侨投资企业进行行政执法检查，应由法律、法规明确规定有权检查的部门进行。凡进入华侨投资企业的检查人员，必须向被检查企业出具检查许可证明，并于每次检查完毕后向被检查企业出具检查登记证。对于未出具检查许可证明的，华侨投资企业有权拒绝检查。
-/

/- 进入华侨投资企业开展的行政执法检查。检查部门须依法享有检查权，检查人员进入时须出具检查许可证明，每次检查完毕后须出具检查登记证。 -/
def completedInspectionMeetsRequirements
    (departmentAuthorized permitShown registrationIssued : Bool) : Bool :=
  departmentAuthorized && permitShown && registrationIssued

def enterpriseMayRefuseForMissingPermit (permitShown : Bool) : Bool :=
  !permitShown

theorem registrationDoesNotReplacePermit :
    completedInspectionMeetsRequirements true false true = false ∧
    enterpriseMayRefuseForMissingPermit false = true := ⟨rfl, rfl⟩

example : completedInspectionMeetsRequirements true true true = true := rfl
example : completedInspectionMeetsRequirements false true true = false := rfl
example : completedInspectionMeetsRequirements true true false = false := rfl
example : enterpriseMayRefuseForMissingPermit true = false := rfl

/- 原文
第十七条　华侨投资者的合法权益受到侵害时，可以向所在地外商投诉协调中心、侨务行政主管部门投诉，或向有关部门提出控告，受理部门应依照法定的时限作出答复，未规定时限的，应于三十日内作出答复。
各级人民法院对华侨投资企业提起的诉讼案件应依法及时办理。
公务员侵犯华侨投资者权益的，侨务行政主管部门经核实，有权按人事管理权限提请主管部门追究行政责任。
-/

/- 华侨投资者合法权益受侵害后有关部门受理投诉或控告的答复时限。有法定时限的从其规定，未规定时限的应于三十日内答复。模型假定法定时限已按适用规则换算为与答复用时一致的日数。 -/
def replyDeadlineDays (statutoryDeadlineDays : Option Nat) : Nat :=
  statutoryDeadlineDays.getD 30

def repliedWithinDeadline (statutoryDeadlineDays : Option Nat) (elapsedDays : Nat) : Bool :=
  decide (elapsedDays ≤ replyDeadlineDays statutoryDeadlineDays)

theorem fallbackReplyDeadlineBoundary :
    repliedWithinDeadline none 30 = true ∧ repliedWithinDeadline none 31 = false :=
  ⟨rfl, rfl⟩

example : repliedWithinDeadline (some 12) 12 = true := rfl
example : repliedWithinDeadline (some 12) 13 = false := rfl
example : repliedWithinDeadline (some 45) 31 = true := rfl

end LocalLaw.«福建省».«本级».«福建省保护华侨投资权益若干规定»
