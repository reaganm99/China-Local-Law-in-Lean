import Std

/- 《山西省人才市场管理条例》
山西省人民代表大会常务委员会 · 索引公布日 2004-04-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
-/

namespace LocalLaw.«山西省».«本级».«山西省人才市场管理条例»

/- 原文
第二十条　经人事行政部门授权，人才中介服务机构可以在核准的业务范围内接受用人单位和个人的委托，提供下列人事代理服务:
（一）人事档案管理;
（二）因私出国有关材料的审查;
（三）专业技术职务任职资格的评审申报;
（四）转正定级和工龄核定;
（五）接收高等学校和中等专业学校毕业生的有关手续;
（六）其他人事代理事项。
-/

/- 人事代理服务。授权与核准业务范围共同约束受托服务 -/
def mayAcceptPersonnelAgency (authorized inApprovedScope : Bool) : Bool :=
  authorized && inApprovedScope

theorem outsideApprovedScopeBarsPersonnelAgency (authorized : Bool) :
    mayAcceptPersonnelAgency authorized false = false := by
  cases authorized <;> rfl

example : mayAcceptPersonnelAgency true true = true := rfl
example : mayAcceptPersonnelAgency false true = false := rfl
example : mayAcceptPersonnelAgency true false = false := rfl

/- 原文
第三十九条　人才流动过程中发生的人事争议，有合同的，按照合同办理;没有合同的，当事人可以协商解决;协商不成的，可以向人事行政部门申请调解;不愿协商、调解或者协商、调解不成的，可以依法申请仲裁、提起诉讼。
-/

/- 人才流动中的人事争议。无合同且协商不成时，可申请调解，亦可依法申请仲裁或提起诉讼；无合同且不愿协商或调解，也可依法申请仲裁或提起诉讼 -/
inductive ResolutionStatus where
  | pending
  | declined
  | unsuccessful
  | resolved

def attemptDeclinedOrFailed : ResolutionStatus → Bool
  | .declined | .unsuccessful => true
  | .pending | .resolved => false

def mayRequestMediation (hasContract : Bool) (negotiation : ResolutionStatus) : Bool :=
  !hasContract && (match negotiation with
    | .unsuccessful => true
    | _ => false)

def mayPursueArbitrationOrLitigation (hasContract : Bool)
    (negotiation mediation : ResolutionStatus) : Bool :=
  !hasContract && (attemptDeclinedOrFailed negotiation || attemptDeclinedOrFailed mediation)

theorem unsuccessfulNegotiationAllowsMediationAndFormalRemedies (mediation : ResolutionStatus) :
    mayRequestMediation false .unsuccessful = true ∧
    mayPursueArbitrationOrLitigation false .unsuccessful mediation = true := by
  exact ⟨rfl, rfl⟩

example : mayPursueArbitrationOrLitigation false .pending .declined = true := rfl
example : mayPursueArbitrationOrLitigation false .pending .pending = false := rfl
example : mayRequestMediation true .unsuccessful = false := rfl

end LocalLaw.«山西省».«本级».«山西省人才市场管理条例»
