import Std

/- 《河北省律师执业保障和规范条例》
河北省人民代表大会常务委员会 · 索引公布日 2017-09-28，施行日 2017-12-01
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
-/

namespace LocalLaw.«河北省».«本级».«河北省律师执业保障和规范条例»

/- 原文
第三十一条　律师承办业务，应当服从律师事务所对受理业务进行的利益冲突审查及决定，由律师事务所统一接受委托，与委托人签订书面委托合同，按照国家和本省有关规定统一收取费用并如实入账，依法纳税。不得私自接受委托、收取费用，不得接受委托人财物或者其他利益。
-/

/- 律师承办业务的委托与收费。检查事务所利益冲突审查及决定的服从情况、统一受托、书面合同、依规统一收费并如实入账、依法纳税，以及三项禁止行为。 -/
structure EngagementFacts where
  obeysConflictReview : Bool
  firmAccepts : Bool
  writtenContract : Bool
  firmCollectsCompliantly : Bool
  recordsFeesAccurately : Bool
  taxesPaidLawfully : Bool
  privateEngagement : Bool
  privateFee : Bool
  acceptsClientBenefits : Bool

def meetsEngagementRules (f : EngagementFacts) : Bool :=
  f.obeysConflictReview && f.firmAccepts && f.writtenContract &&
  f.firmCollectsCompliantly && f.recordsFeesAccurately && f.taxesPaidLawfully &&
  !f.privateEngagement && !f.privateFee && !f.acceptsClientBenefits

theorem privateEngagementOrFeeFails (f : EngagementFacts)
    (h : f.privateEngagement = true ∨ f.privateFee = true) :
    meetsEngagementRules f = false := by
  rcases h with h | h <;> simp [meetsEngagementRules, h]

example : meetsEngagementRules ⟨true, true, true, true, true, true, false, false, false⟩ =
    true := by decide
example : meetsEngagementRules ⟨true, true, true, true, true, true, false, false, true⟩ =
    false := by decide

/- 原文
第四十条　公职律师、公司律师可以受所在单位委托，代表所在单位从事法律服务，不得从事有偿法律服务，不得在律师事务所等法律服务机构兼职，不得以律师身份办理所在单位以外的法律事务。
法律援助律师办理援助案件不得收取任何财物，不得从事有偿法律服务，不得以法律援助律师名义办理与法律援助无关的事项。
-/

/- 公职和公司律师从事法律服务及法律援助律师的行为限制。分别检查公职或公司律师是否受本单位委托代表本单位、提供有偿服务、在法律服务机构兼职或以律师身份办理单位外事务，以及法律援助律师的三项限制。 -/
def unitRepresentationAllowed
    (entrusted representsUnit paid outsidePartTime outsideMatter : Bool) : Bool :=
  entrusted && representsUnit && !paid && !outsidePartTime && !outsideMatter

def legalAidRestrictionsMet
    (takesPropertyInAidCase paid unrelatedInAidName : Bool) : Bool :=
  !takesPropertyInAidCase && !paid && !unrelatedInAidName

theorem paidServiceFailsBothChecks
    (entrusted representsUnit outsidePartTime outsideMatter takesPropertyInAidCase
      unrelatedInAidName : Bool) :
    unitRepresentationAllowed entrusted representsUnit true outsidePartTime outsideMatter =
      false ∧ legalAidRestrictionsMet takesPropertyInAidCase true unrelatedInAidName =
      false := by
  simp [unitRepresentationAllowed, legalAidRestrictionsMet]

example : unitRepresentationAllowed true true false false false = true ∧
    legalAidRestrictionsMet false false false = true := by decide
example : unitRepresentationAllowed true true false true false = false ∧
    legalAidRestrictionsMet false false true = false := by decide

end LocalLaw.«河北省».«本级».«河北省律师执业保障和规范条例»
