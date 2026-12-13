import Std

/- 《西宁市市容环境卫生管理条例》
西宁市人民代表大会常务委员会 · 索引公布日 2018-06-22，施行日 2018-06-22
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
-/

namespace LocalLaw.«青海省».«西宁市».«西宁市市容环境卫生管理条例»

/- 原文
第三条　本市市容环境卫生工作坚持统一领导、属地为主、专业管理、公众参与、社会监督的原则，实行科学化、规范化、便民化的管理。
-/

/- 市容环境卫生管理原则。本条列明统一领导、属地为主、专业管理、公众参与和社会监督五项工作原则。 -/
inductive Governance where
  | unifiedLeadership | localPriority | professionalManagement | publicParticipation
  | socialSupervision | other
def listedGovernancePrinciple : Governance → Bool
  | .other => false
  | _ => true
theorem localAndProfessionalPrinciples :
    listedGovernancePrinciple .localPriority = true ∧
    listedGovernancePrinciple .professionalManagement = true := by decide
example : listedGovernancePrinciple .socialSupervision = true := by decide
example : listedGovernancePrinciple .other = false := by decide

/- 原文
第十三条　临街的单位、个体工商户经营门店实行市容环境卫生“门前三包”责任制。
市容管理
-/

/- 门前三包责任制。临街单位或临街个体工商户经营门店适用门前三包责任制。 -/
inductive Occupant where
  | unit | individualBusinessShop | other
def frontageResponsibilityApplies (streetFacing : Bool) (occupant : Occupant) : Bool :=
  streetFacing && (match occupant with
    | .unit | .individualBusinessShop => true
    | .other => false)
theorem streetFacingIndividualShopCovered :
    frontageResponsibilityApplies true .individualBusinessShop = true := by decide
example : frontageResponsibilityApplies true .unit = true := by decide
example : frontageResponsibilityApplies false .unit = false := by decide

/- 原文
第五十七条　市容环境卫生行政主管部门及相关职能单位的工作人员有下列情形之一的，由所在单位或者上级主管机关给予行政处分，构成犯罪的，依法追究刑事责任。
（一）对违反市容环境卫生管理的行为，不依法进行调查处理的；
（二）违法批准或者同意市容环境卫生管理事项的；
（三）违法实施行政处罚，或者以行政处罚代替纠正违法行为的；
（四）在市容环境卫生管理中违反规定收取费用或者侵占、私分公私财物的；
（五）其他违反法律法规的行为。
-/

/- 市容环境卫生管理人员处分。适格工作人员存在所列违法情形之一即应由所在单位或上级主管机关给予行政处分。 -/
def administrativeDisciplineRequired
    (coveredStaff failureToInvestigate unlawfulApproval unlawfulPenalty
      unlawfulFeesOrMisappropriation otherViolation : Bool) : Bool :=
  coveredStaff && (failureToInvestigate || unlawfulApproval || unlawfulPenalty ||
    unlawfulFeesOrMisappropriation || otherViolation)
theorem unlawfulFeesTriggerDiscipline :
    administrativeDisciplineRequired true false false false true false = true := by decide
example : administrativeDisciplineRequired true true false false false false = true := by decide
example : administrativeDisciplineRequired false true false false false false = false := by decide

end LocalLaw.«青海省».«西宁市».«西宁市市容环境卫生管理条例»
