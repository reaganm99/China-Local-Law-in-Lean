import Std

/- 《宁夏回族自治区乡村振兴促进条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2023-09-23，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区乡村振兴促进条例»

/- 原文
第十三条　县级人民政府指导乡（镇）人民政府编制村庄规划，坚持尊重农民意愿、方便群众生产生活、保持乡村功能和特色的原则，因地制宜、科学合理安排村庄布局，分类有序推进村庄建设。
乡（镇）人民政府组织编制村庄规划应当经村民会议或者村民代表会议讨论同意，报上一级人民政府批准后实施。
-/

/- 第二款。乡（镇）人民政府组织编制的村庄规划须经村民会议或村民代表会议讨论同意，并报上一级人民政府批准后实施。 -/
def villagePlanReady (villageConsent representativeConsent superiorApproval : Bool) : Bool :=
  (villageConsent || representativeConsent) && superiorApproval

theorem villagePlanRequiresMeetingConsent (superiorApproval : Bool) :
    villagePlanReady false false superiorApproval = false := by
  rfl

example : villagePlanReady false true true = true := by decide
example : villagePlanReady true false false = false := by decide

/- 原文
第六十六条　各级人民政府及农业农村等部门应当依法对农村土地经营权流转进行指导和管理，探索建立农村土地经营权流转风险防范和保障机制，引导农村土地经营权规范有序流转。
农村土地经营权流转不得改变土地所有权的性质和土地的农业用途，不得破坏农业综合生产能力和乡村生态环境，不得损害农民、农村集体经济组织的合法权益。
-/

/- 第二款。农村土地经营权流转不得改变所有权性质或农业用途，不得破坏农业综合生产能力或乡村生态环境，不得损害农民或农村集体经济组织合法权益。 -/
def transferComplies (ownershipChanged agriculturalUseChanged productiveCapacityDamaged
    ecologyDamaged farmerRightsHarmed collectiveRightsHarmed : Bool) : Bool :=
  !(ownershipChanged || agriculturalUseChanged || productiveCapacityDamaged ||
    ecologyDamaged || farmerRightsHarmed || collectiveRightsHarmed)

theorem changeOfAgriculturalUsePreventsCompliance
    (ownership capacity ecology farmer collective : Bool) :
    transferComplies ownership true capacity ecology farmer collective = false := by
  cases ownership <;> rfl

example : transferComplies false false false false false false = true := by decide
example : transferComplies false false false false false true = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区乡村振兴促进条例»
