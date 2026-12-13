import Std

/- 《白洋淀生态环境治理和保护条例》
河北省人民代表大会 · 索引公布日 2021-02-22，施行日 2021-04-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
-/

namespace LocalLaw.«河北省».«本级».«白洋淀生态环境治理和保护条例»

/- 原文
第九十条　违反本条例规定，企业事业单位和其他生产经营者违法排放污染物，受到罚款处罚，被责令改正的，依法作出处罚决定的行政机关应当组织复查，发现其继续违法排放污染物或者拒绝、阻挠复查的，依照《中华人民共和国环境保护法》的规定按日连续处罚。
-/

/- 违法排污复查。受罚款处罚且被责令改正的违法排污应组织复查；发现继续违法排污或拒绝、阻挠复查时进入依法按日连续处罚的规则 -/
def reviewRequired (unlawfulDischarge fined orderedToCorrect : Bool) : Bool :=
  unlawfulDischarge && fined && orderedToCorrect

def dailyPenaltyRuleApplies (unlawfulDischarge fined orderedToCorrect
    continuedUnlawfulDischarge refusedReview obstructedReview : Bool) : Bool :=
  reviewRequired unlawfulDischarge fined orderedToCorrect &&
    (continuedUnlawfulDischarge || refusedReview || obstructedReview)

theorem refusalTriggersDailyPenaltyRule :
    dailyPenaltyRuleApplies true true true false true false = true := by decide

example : dailyPenaltyRuleApplies true true true false false true = true := by decide
example : dailyPenaltyRuleApplies true true false true false false = false := by decide
example : dailyPenaltyRuleApplies true true true false false false = false := by decide

/- 原文
第九十八条　违反本条例规定，造成环境污染或者生态破坏的，应当依法承担生态环境损害赔偿和修复责任。造成环境污染、生态破坏的单位和个人，需要承担行政责任或者刑事责任的，不影响其依法承担生态环境损害赔偿责任。
因环境污染、生态破坏受到损害的单位和个人，有权依法要求侵权人承担停止侵害、排除妨碍、消除危险、恢复原状、赔偿损失等民事侵权责任。
-/

/- 生态环境损害赔偿与修复。违反条例并造成污染或生态破坏的依法承担赔偿和修复责任，行政或刑事责任不排除生态环境损害赔偿 -/
def compensationRuleApplies (violatedRegulation pollution ecologicalDamage
    _administrativeLiability _criminalLiability : Bool) : Bool :=
  violatedRegulation && (pollution || ecologicalDamage)

theorem otherLiabilityDoesNotDisplaceCompensation
    (violatedRegulation pollution ecologicalDamage administrativeLiability criminalLiability : Bool) :
    compensationRuleApplies violatedRegulation pollution ecologicalDamage
      administrativeLiability criminalLiability =
    compensationRuleApplies violatedRegulation pollution ecologicalDamage false false := by
  rfl

example : compensationRuleApplies true false true true true = true := by decide
example : compensationRuleApplies true false false true false = false := by decide
example : compensationRuleApplies false true false false true = false := by decide

end LocalLaw.«河北省».«本级».«白洋淀生态环境治理和保护条例»
