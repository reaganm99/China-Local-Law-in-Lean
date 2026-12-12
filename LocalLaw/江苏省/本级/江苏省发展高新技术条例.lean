import Std

/- 《江苏省发展高新技术条例》
江苏省人民代表大会常务委员会 · 索引公布日 2021-09-29，施行日 2021-09-29
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
-/

namespace LocalLaw.«江苏省».«本级».«江苏省发展高新技术条例»

/- 原文
第十六条　高新技术企业的资格认定和有效期按照国家有关规定执行。
高新技术企业应当在期满前三个月内提出复审申请，不提出复审申请或者复审不合格的，其高新技术企业资格到期失效。
-/

/- 期满复审。高新技术企业未申请复审或者复审不合格，资格于期满时失效。 -/
def losesQualificationAtExpiry (termEnded reviewRequested reviewPassed : Bool) : Bool :=
  termEnded && (!reviewRequested || !reviewPassed)

theorem expiryWithoutApplication (reviewPassed : Bool) :
    losesQualificationAtExpiry true false reviewPassed = true := by
  cases reviewPassed <;> decide

example : losesQualificationAtExpiry true true false = true := by decide
example : losesQualificationAtExpiry true true true = false := by decide
example : losesQualificationAtExpiry false false false = false := by decide

/- 原文
第四十二条　采用股份制形式的高新技术企业，可以将对发展高新技术及其产业化作出突出贡献的科技人员的奖励，按照国家有关规定折算为股份或者出资比例，受奖励人依据其所持股份或者出资比例分享收益。
前款所称奖励性质的股份或者出资比例总额最高可以达到企业净资产中无形资产的百分之三十。有关事项应当载入公司章程。
-/

/- 奖励折股。股份制高新技术企业对有突出贡献的科技人员奖励折股或者折算出资，须符合国家规定，奖励总额不得超过净资产中无形资产的百分之三十，并应将有关事项载入章程。 -/
def meetsEquityAwardConditions (jointStock distinguished nationalRules charterRecorded : Bool)
    (award intangibleAssets : Nat) : Prop :=
  jointStock = true ∧ distinguished = true ∧ nationalRules = true ∧
    charterRecorded = true ∧ 100 * award ≤ 30 * intangibleAssets

theorem awardAtThirtyPercentMaximum (assets : Nat) :
    meetsEquityAwardConditions true true true true (30 * assets) (100 * assets) := by
  refine ⟨rfl, rfl, rfl, rfl, ?_⟩
  rw [← Nat.mul_assoc, ← Nat.mul_assoc]
  exact Nat.le_refl _

example : meetsEquityAwardConditions true true true true 30 100 := by
  unfold meetsEquityAwardConditions
  decide

example : ¬ meetsEquityAwardConditions true true true true 31 100 := by
  unfold meetsEquityAwardConditions
  decide

end LocalLaw.«江苏省».«本级».«江苏省发展高新技术条例»
