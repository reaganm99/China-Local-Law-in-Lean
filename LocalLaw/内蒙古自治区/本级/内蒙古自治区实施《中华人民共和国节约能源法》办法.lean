import Std

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2018-07-26，施行日 2018-07-26
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国节约能源法》办法»

/- 原文
第十五条　年综合能源消费量1000吨标准煤及以上或者年电力消费量500万千瓦时以上的固定资产投资项目应当取得节能审查机关出具的节能审查意见。
年综合能源消费量不满1000吨标准煤，且年电力消费量不满500万千瓦时的固定资产投资项目，以及用能工艺简单、节能潜力小的行业（参照国家公布的具体行业目录）的固定资产投资项目不单独进行节能审查。
-/

/- 固定资产投资节能审查。分别表示审查意见门槛与低用能项目的单独审查豁免。目录所列行业也是独立的豁免条件。 -/
def opinionThreshold (coal power : Nat) : Prop :=
  1000 ≤ coal ∨ 5000000 ≤ power

def exemptSeparateReview (coal power : Nat) (listedSimpleIndustry : Prop) : Prop :=
  (coal < 1000 ∧ power < 5000000) ∨ listedSimpleIndustry

theorem lowEnergyExempts (coal power : Nat) (listed : Prop)
    (hc : coal < 1000) (hp : power < 5000000) :
    exemptSeparateReview coal power listed :=
  Or.inl ⟨hc, hp⟩

example : opinionThreshold 1000 0 := by unfold opinionThreshold; decide
example : ¬ opinionThreshold 999 4999999 := by unfold opinionThreshold; decide
example : exemptSeparateReview 999 4999999 False := by unfold exemptSeparateReview; decide
example : ¬ exemptSeparateReview 999 5000000 False := by unfold exemptSeparateReview; decide

/- 原文
第二十一条　旗县级以上人民政府质量技术监督部门和出入境检验检疫机构，应当对本行政区域内纳入能源效率标识管理的产品实施监督检查。
-/

/- 能效标识监督检查。旗县级以上政府质量技术监督部门及出入境检验检疫机构依法检查本辖区纳入能源效率标识管理的产品。 -/
def efficiencyInspectionDuty (qualifiedAuthority inArea managedProduct : Prop) : Prop :=
  qualifiedAuthority ∧ inArea ∧ managedProduct

theorem outsideNoInspectionDuty (qualifiedAuthority inArea managedProduct : Prop)
    (outside : ¬ inArea) : ¬ efficiencyInspectionDuty qualifiedAuthority inArea managedProduct :=
  fun duty => outside duty.2.1

example : efficiencyInspectionDuty True True True := by unfold efficiencyInspectionDuty; decide
example : ¬ efficiencyInspectionDuty True False True := by unfold efficiencyInspectionDuty; decide
example : ¬ efficiencyInspectionDuty True True False := by unfold efficiencyInspectionDuty; decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国节约能源法》办法»
