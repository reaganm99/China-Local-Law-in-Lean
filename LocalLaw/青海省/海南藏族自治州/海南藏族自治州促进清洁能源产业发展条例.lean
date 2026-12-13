import Std

/- 《海南藏族自治州促进清洁能源产业发展条例》
海南藏族自治州人民代表大会 · 索引公布日 2026-06-16，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
-/

namespace LocalLaw.«青海省».«海南藏族自治州».«海南藏族自治州促进清洁能源产业发展条例»

/- 原文
第二条　自治州行政区域内清洁能源产业发展的相关活动，适用本条例。
本条例所称清洁能源产业，包括太阳能、风能、水能、地热能、生物质能、绿氢等能源产业和智能电网产业。
-/

/- 条例适用条件。自治州行政区域内的清洁能源产业发展相关活动适用条例。 -/
def energyRegulationApplies (withinPrefecture relatedDevelopment : Bool) : Bool :=
  withinPrefecture && relatedDevelopment

theorem outsideCountyRegionExcludesEnergyActivity (related : Bool) :
    energyRegulationApplies false related = false := rfl

example : energyRegulationApplies true true = true := rfl
example : energyRegulationApplies true false = false := rfl

/- 原文
第十一条　自治州、县人民政府及其有关部门鼓励和支持清洁能源产业与制造业、种植业、养殖业、旅游业等融合发展，促进产业协同增效，生态良性循环。
自治州、县人民政府及其有关部门鼓励和支持牧光互补生态牧场建设，建立健全光伏发电企业与村集体经济组织、专业合作社的利益联结机制，开展板上发电、板下种草、板间放羊，推动光伏产业、绿色养殖、生态保护融合发展，实现生态效益、经济效益、社会效益有机统一。
-/

/- 产业融合发展支持。自治州、县政府及其有关部门鼓励并支持清洁能源与制造业等产业的融合发展。 -/
def manufacturingIntegrationSupport
    (prefecture county relevantDepartment integrationProject : Bool) : Bool :=
  (prefecture || county || relevantDepartment) && integrationProject

theorem countySupportsManufacturingIntegration (prefecture department : Bool) :
    manufacturingIntegrationSupport prefecture true department true = true := by
  cases prefecture <;> rfl

example : manufacturingIntegrationSupport false false true true = true := rfl
example : manufacturingIntegrationSupport false true false false = false := rfl

/- 原文
第十四条　自治州、县人民政府鼓励和支持各类市场主体参与抽水蓄能、太阳能热发电、电化学储能、压缩空气储能、熔盐储热、重力储能、氢储能等项目开发建设，推动构建新型电力系统多元化储能体系。
-/

/- 抽水蓄能项目参与。自治州、县政府鼓励和支持市场主体参与抽水蓄能项目开发建设。 -/
def pumpedStorageParticipationSupport
    (prefecture county marketParticipant projectDevelopment : Bool) : Bool :=
  (prefecture || county) && marketParticipant && projectDevelopment

theorem countySupportsPumpedStorageParticipation (prefecture : Bool) :
    pumpedStorageParticipationSupport prefecture true true true = true := by
  cases prefecture <;> rfl

example : pumpedStorageParticipationSupport true false true true = true := rfl
example : pumpedStorageParticipationSupport false true false true = false := rfl

end LocalLaw.«青海省».«海南藏族自治州».«海南藏族自治州促进清洁能源产业发展条例»
