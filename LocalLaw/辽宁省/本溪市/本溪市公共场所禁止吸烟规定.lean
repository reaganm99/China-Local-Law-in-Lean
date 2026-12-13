import Std

/- 《本溪市公共场所禁止吸烟规定》
本溪市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128035e5e450f
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128035e5e450f
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市公共场所禁止吸烟规定»

/- 原文
第四条　禁止吸烟实行专业监督和群众监督相结合的社会监督制度。禁烟公共场所由自治县（区）以上爱卫会聘任禁烟监督员，负责监督检查工作。公民对违反本规定者有权劝止和举报。
-/

/- 禁烟公共场所监督员的聘任条件。禁烟公共场所的监督员由自治县（区）以上爱卫会聘任 -/
def appointmentWithinRule (smokeFreePublicPlace healthCampaignCommittee countyLevelOrAbove : Bool) : Bool :=
  smokeFreePublicPlace && healthCampaignCommittee && countyLevelOrAbove

theorem appointmentRequiresQualifiedCommittee
    (smokeFreePublicPlace healthCampaignCommittee countyLevelOrAbove : Bool)
    (appointed : appointmentWithinRule smokeFreePublicPlace healthCampaignCommittee countyLevelOrAbove = true) :
    healthCampaignCommittee = true ∧ countyLevelOrAbove = true := by
  simp [appointmentWithinRule] at appointed
  exact ⟨appointed.1.2, appointed.2⟩

example : appointmentWithinRule true true true = true := by decide
example : appointmentWithinRule true true false = false := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市公共场所禁止吸烟规定»
