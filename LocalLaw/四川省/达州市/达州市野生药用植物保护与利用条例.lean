import Std

/- 《达州市野生药用植物保护与利用条例》
达州市人民代表大会常务委员会 · 索引公布日 2025-10-10，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24773e3d7603
-/

namespace LocalLaw.«四川省».«达州市».«达州市野生药用植物保护与利用条例»

/- 原文
第一条　为了保护和合理利用野生药用植物，促进中医药产业高质量发展，根据《中华人民共和国中医药法》、国务院《中华人民共和国野生植物保护条例》、国务院《野生药材资源保护管理条例》、《四川省野生植物保护条例》等有关法律法规，结合达州市实际，制定本条例。
-/

/- 立法目的。保护和合理利用并列，并促进中医药产业高质量发展 -/
def plantPolicyPurposes (protection reasonableUse industryQuality : Bool) : Bool :=
  protection && reasonableUse && industryQuality
theorem plantProtectionPurposeRequired (reasonableUse industryQuality : Bool) :
    plantPolicyPurposes false reasonableUse industryQuality = false := by rfl
example : plantPolicyPurposes true true true = true := by decide
example : plantPolicyPurposes false true true = false := by decide

/- 原文
第二条　在达州市行政区域内从事野生药用植物保护和利用活动，适用本条例。
-/

/- 地域与活动范围。在本市从事保护或利用活动纳入条例范围 -/
def plantOrdinanceApplies (withinDazhou protection useActivity : Bool) : Bool :=
  withinDazhou && (protection || useActivity)
theorem localProtectionInScope (useActivity : Bool) :
    plantOrdinanceApplies true true useActivity = true := by rfl
example : plantOrdinanceApplies true false true = true := by decide
example : plantOrdinanceApplies false true true = false := by decide

/- 原文
第三条　本条例所称野生药用植物，包括在原生地天然生长和经人工培育后自然生长的药用植物。
-/

/- 法定对象定义。药用植物的生长状态须属于原生地天然生长或人工培育后自然生长 -/
def statutoryWildMedicinalPlant (medicinal nativeNatural naturalAfterCultivation : Bool) : Bool :=
  medicinal && (nativeNatural || naturalAfterCultivation)
theorem nonMedicinalPlantExcluded (nativeNatural naturalAfterCultivation : Bool) :
    statutoryWildMedicinalPlant false nativeNatural naturalAfterCultivation = false := by rfl
example : statutoryWildMedicinalPlant true false true = true := by decide
example : statutoryWildMedicinalPlant false true false = false := by decide

/- 原文
第十条　市、县（市、区）人民政府中医药、住房城乡建设、农业农村、林业等主管部门应当对野生药用植物资源实行动态监测，建立资源保护预警机制，按照国家有关规定，将野生药用植物资源纳入中药资源数据库，加强数据互通共享。
-/

/- 主管部门资源管理。监测、预警、按国家规定纳入数据库和数据共享为并列事项 -/
def plantResourceAdministration (monitoring warning databaseInclusion dataSharing : Bool) : Bool :=
  monitoring && warning && databaseInclusion && dataSharing
theorem warningMechanismRequired (monitoring databaseInclusion dataSharing : Bool) :
    plantResourceAdministration monitoring false databaseInclusion dataSharing = false := by
  cases monitoring <;> rfl
example : plantResourceAdministration true true true true = true := by decide
example : plantResourceAdministration true false true true = false := by decide

/- 原文
第十二条　市、县（市、区）人民政府应当根据需要建立野生药用植物保护种类种质资源库或者种质资源收集圃。
-/

/- 地方政府职责。存在建立需求时，应有种质资源库或收集圃 -/
def resourceFacilityDutyMet (needed repository collectionGarden : Bool) : Bool :=
  !needed || repository || collectionGarden
theorem necessaryResourceFacilityMissing :
    resourceFacilityDutyMet true false false = false := by decide
example : resourceFacilityDutyMet true false true = true := by decide
example : resourceFacilityDutyMet true false false = false := by decide

/- 原文
第十九条　鼓励设立野生药用植物良种繁育基地、野生药用植物种植基地，市、县（市、区）人民政府中医药主管部门应当加强对基地的监督管理，支持基地开展产地保护和种质资源的选育及保护工作，指导基地建立中药材质量追溯档案，记录种子、菌种、种苗或者其他繁殖材料的来源、生产技术、田间管理和采收加工过程等。
-/

/- 基地行政监督。模型覆盖中医药主管部门的监督与追溯档案指导两项职责 -/
def baseGovernanceDutiesMet (supervision traceabilityGuidance : Bool) : Bool :=
  supervision && traceabilityGuidance
theorem baseSupervisionRequired (traceabilityGuidance : Bool) :
    baseGovernanceDutiesMet false traceabilityGuidance = false := by rfl
example : baseGovernanceDutiesMet true true = true := by decide
example : baseGovernanceDutiesMet false true = false := by decide

/- 原文
第二十二条　支持人工培育野生药用植物全产业链发展，引导和支持乌梅、天麻、淫羊藿等道地中药材大品种和萼贝等特色品种产业化开发。
鼓励各县（市、区）人民政府根据当地实际确定重点支持发展的中药材品种。
-/

/- 县级政府产业扶持。鼓励县级政府按当地实际确定重点扶持的药材品种 -/
def encouragedPrioritySelection (countyGovernment basedOnLocalConditions selectedPriorities : Bool) : Bool :=
  countyGovernment && basedOnLocalConditions && selectedPriorities
theorem prioritySelectionMustReflectLocalConditions (countyGovernment selectedPriorities : Bool) :
    encouragedPrioritySelection countyGovernment false selectedPriorities = false := by
  cases countyGovernment <;> rfl
example : encouragedPrioritySelection true true true = true := by decide
example : encouragedPrioritySelection true false true = false := by decide

/- 原文
第二十三条　支持引进培育中药材精深加工企业，鼓励企业建立中药材集中加工点，地方政府和相关部门可以根据实际需要规划建立中药材集中加工区。
支持建立区域中药材交易市场或者仓储物流中心。
-/

/- 集中加工区规划。地方政府和相关部门可根据实际需要规划建立集中加工区 -/
def processingZonePlanningInScope (localGovernmentOrDepartment actualNeed : Bool) : Bool :=
  localGovernmentOrDepartment && actualNeed
theorem processingZoneNeedsLocalNeed (localGovernmentOrDepartment : Bool) :
    processingZonePlanningInScope localGovernmentOrDepartment false = false := by
  cases localGovernmentOrDepartment <;> rfl
example : processingZonePlanningInScope true true = true := by decide
example : processingZonePlanningInScope true false = false := by decide

end LocalLaw.«四川省».«达州市».«达州市野生药用植物保护与利用条例»
