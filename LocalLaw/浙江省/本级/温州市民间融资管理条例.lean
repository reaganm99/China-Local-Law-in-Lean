import Std

/- 《温州市民间融资管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2013-11-22
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
-/

namespace LocalLaw.«浙江省».«本级».«温州市民间融资管理条例»

/- 原文
第二十四条　具备相应风险识别和承担能力，且自有金融资产三十万元以上的自然人或者净资产一百万元以上的企业和其他组织，为定向债券融资和定向集合资金的合格投资者。
-/

/- 定向债券融资和定向集合资金的合格投资者。风险识别和承担能力须同时具备，自然人的自有金融资产门槛为三十万元，企业及其他组织的净资产门槛为一百万元 -/
inductive Investor where
  | individual (ownedFinancialAssets : Nat)
  | enterpriseOrOtherOrganization (netAssets : Nat)

def qualifiedInvestor (riskRecognition riskBearing : Prop) (investor : Investor) : Prop :=
  riskRecognition ∧ riskBearing ∧
    match investor with
    | .individual assets => 300000 ≤ assets
    | .enterpriseOrOtherOrganization assets => 1000000 ≤ assets

theorem individual_at_threshold_requires_both_capabilities (recognition bearing : Prop) :
    qualifiedInvestor recognition bearing (.individual 300000) ↔ recognition ∧ bearing := by
  simp [qualifiedInvestor]

example : qualifiedInvestor True True (.enterpriseOrOtherOrganization 1000000) :=
  ⟨True.intro, True.intro, by decide⟩

example : ¬ qualifiedInvestor True True (.individual 299999) := by
  intro qualified
  exact (by decide : ¬ 300000 ≤ 299999) qualified.2.2

/- 原文
第四十二条　违反本条例第二十条、第二十二条规定，企业不符合规定要求进行定向债券融资或者定向集合资金募集的，由地方金融管理部门处所募集资金百分之一以上百分之五以下罚款，对已募集的资金，可以责令清退。
-/

/- 企业违规募集的罚款幅度。企业不符合第二十条、第二十二条规定要求进行相应募集的，罚款为所募集资金的百分之一以上、百分之五以下 -/
def fineWithinRange (raised fine : Nat) : Prop :=
  raised ≤ 100 * fine ∧ 100 * fine ≤ 5 * raised

theorem fine_bounds_for_one_hundred (fine : Nat) :
    fineWithinRange 100 fine ↔ 1 ≤ fine ∧ fine ≤ 5 := by
  unfold fineWithinRange
  omega

example : fineWithinRange 100 5 := by
  unfold fineWithinRange
  decide

example : ¬ fineWithinRange 100 6 := by
  unfold fineWithinRange
  decide

end LocalLaw.«浙江省».«本级».«温州市民间融资管理条例»
