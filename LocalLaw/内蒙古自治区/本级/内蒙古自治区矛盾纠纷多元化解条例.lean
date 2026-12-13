import Std

/- 《内蒙古自治区矛盾纠纷多元化解条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2024-03-26，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区矛盾纠纷多元化解条例»

/- 原文
第三十条　调解组织可以依申请调解，可以主动调解，也可以接受委托、委派或者邀请进行调解，但是一方当事人明确拒绝调解的，不得强制调解。
-/

/- 调解组织开展调解的方式及拒绝调解的限制。可以依申请、主动或者接受委托、委派、邀请进行调解。一方明确拒绝调解的，不得强制调解。 -/
inductive MediationInitiation where
  | application | initiative | entrustment | assignment | invitation

def mayProceedByArticle30 (_ : MediationInitiation)
    (explicitRefusal forced : Bool) : Bool :=
  !(explicitRefusal && forced)

theorem explicitRefusalBarsForcedMediation (initiation : MediationInitiation) :
    mayProceedByArticle30 initiation true true = false := by
  rfl

example : mayProceedByArticle30 .application false false = true := by decide
example : mayProceedByArticle30 .invitation true true = false := by decide

/- 原文
第三十二条　行政机关对与行政管理有关的民事纠纷，依照法律法规的授权进行裁决。行政机关裁决民事纠纷可以先行调解，当事人拒绝调解或者调解不成的，应当依法作出行政裁决，并告知当事人救济途径。
-/

/- 行政机关依法获授权裁决与行政管理有关的民事纠纷。裁决可以先行调解。出现拒绝调解或者调解不成时，依法作出行政裁决并告知救济途径。 -/
def requiredDecisionAndNotice (authorized relatedCivilDispute refused failed : Bool) :
    Bool × Bool :=
  let required := authorized && relatedCivilDispute && (refused || failed)
  (required, required)

theorem failedMediationRequiresDecisionAndNotice (refused : Bool) :
    requiredDecisionAndNotice true true refused true = (true, true) := by
  simp [requiredDecisionAndNotice]

example : requiredDecisionAndNotice true true true false = (true, true) := by decide
example : requiredDecisionAndNotice true true false false = (false, false) := by decide
example : requiredDecisionAndNotice false true true false = (false, false) := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区矛盾纠纷多元化解条例»
