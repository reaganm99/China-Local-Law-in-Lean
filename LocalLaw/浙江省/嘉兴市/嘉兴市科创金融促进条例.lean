import Std

/- 《嘉兴市科创金融促进条例》
嘉兴市人民代表大会常务委员会 · 索引公布日 2025-06-09，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1f0240776b
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市科创金融促进条例»

/- 原文
第七条　科创类引导基金应当在收益分配、损失分担等方面公平维护各方出资人利益，保护社会资本合法权益。
对于科创类引导基金，可以在基金组建方案中结合实际约定适度让利。
-/

/- 科创类引导基金的出资人权益和组建方案的约定。基金应公平维护各方出资人利益并保护社会资本合法权益；有适度让利约定时，将结合实际的约定纳入组建方案 -/
def guidedFundTermsCompliant (fairToContributors protectsSocialCapital
    providesConcession inFormationPlan suitableToCircumstances moderate : Bool) : Prop :=
  fairToContributors = true ∧ protectsSocialCapital = true ∧
    (providesConcession = true →
      inFormationPlan = true ∧ suitableToCircumstances = true ∧ moderate = true)

theorem concessionDoesNotCureUnfairTreatment :
    ¬ guidedFundTermsCompliant false true true true true true := by
  intro compliant
  have h := compliant.1
  cases h

example : guidedFundTermsCompliant true true false false false false := by
  unfold guidedFundTermsCompliant
  decide
example : guidedFundTermsCompliant true true true true true true := by
  unfold guidedFundTermsCompliant
  decide
example : ¬ guidedFundTermsCompliant true true true false true true := by
  unfold guidedFundTermsCompliant
  decide

/- 原文
第二十一条　单位或者个人以提供虚假证明材料或者其他不正当手段，骗取科创金融奖励、补偿、补贴等资金的，由有关部门依法追回；涉嫌犯罪的，依法移送司法机关处理。
-/

/- 不正当手段骗取科创金融资金后的处理。以虚假证明材料或其他不正当手段骗取相关资金的，依法追回；同时涉嫌犯罪的，依法移送司法机关处理 -/
def sciTechFundsRecoveryRequired (obtainedFunds falseProof otherImproperMeans : Bool) :
    Prop :=
  obtainedFunds = true ∧ (falseProof = true ∨ otherImproperMeans = true)

def sciTechFundsReferralRequired (obtainedFunds falseProof otherImproperMeans
    suspectedCrime : Bool) : Prop :=
  sciTechFundsRecoveryRequired obtainedFunds falseProof otherImproperMeans ∧
    suspectedCrime = true

theorem falseProofWithSuspectedCrimeTriggersBoth (otherImproperMeans : Bool) :
    sciTechFundsRecoveryRequired true true otherImproperMeans ∧
      sciTechFundsReferralRequired true true otherImproperMeans true := by
  have recovery : sciTechFundsRecoveryRequired true true otherImproperMeans :=
    ⟨rfl, Or.inl rfl⟩
  exact ⟨recovery, ⟨recovery, rfl⟩⟩

example : sciTechFundsRecoveryRequired true false true := by
  unfold sciTechFundsRecoveryRequired
  decide
example : ¬ sciTechFundsReferralRequired true false true false := by
  unfold sciTechFundsReferralRequired sciTechFundsRecoveryRequired
  decide
example : ¬ sciTechFundsRecoveryRequired false true false := by
  unfold sciTechFundsRecoveryRequired
  decide

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市科创金融促进条例»
