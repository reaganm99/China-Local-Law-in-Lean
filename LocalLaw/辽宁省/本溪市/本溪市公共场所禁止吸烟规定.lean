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


/- 《本溪市公共场所禁止吸烟规定》
本溪市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128035e5e450f
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128035e5e450f
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市公共场所禁止吸烟规定».Extra9

/- 原文
第九条　禁烟监督员执行公务时应佩戴标志。对当事人实施处罚须出示执法证件，罚款应使用财政部门统一印制的罚款票据。罚没收入上缴同级财政。
-/

/- 全条。公务佩戴标志、处罚出示证件、罚款使用统一票据，罚没收入上缴同级财政。 -/
structure TobaccoEnforcement where
  onDuty : Bool
  wearsBadge : Bool
  imposesPenalty : Bool
  showsCredential : Bool
  fines : Bool
  usesUniformFinanceReceipt : Bool
  hasConfiscationOrFineRevenue : Bool
  remitsToSameLevelFinance : Bool

def followsEnforcementProcedure (action : TobaccoEnforcement) : Bool :=
  (!action.onDuty || action.wearsBadge) &&
  (!action.imposesPenalty || action.showsCredential) &&
  (!action.fines || action.usesUniformFinanceReceipt) &&
  (!action.hasConfiscationOrFineRevenue || action.remitsToSameLevelFinance)

theorem penaltyRequiresCredential (badge fine receipt revenue remits : Bool) :
    followsEnforcementProcedure ⟨true, badge, true, false, fine, receipt, revenue, remits⟩ =
      false := by cases badge <;> rfl

example : followsEnforcementProcedure ⟨true, true, true, true, true, true, true, true⟩ = true := rfl
example : followsEnforcementProcedure ⟨true, true, true, true, true, false, true, true⟩ = false := rfl

end LocalLaw.«辽宁省».«本溪市».«本溪市公共场所禁止吸烟规定».Extra9
