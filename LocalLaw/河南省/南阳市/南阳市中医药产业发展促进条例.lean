import Std

/- 《南阳市中医药产业发展促进条例》
南阳市人民代表大会常务委员会 · 索引公布日 2025-11-02，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a806486980b32
-/

namespace LocalLaw.«河南省».«南阳市».«南阳市中医药产业发展促进条例»

/- 原文
第一条　为了促进中医药产业发展，加快中医药强市建设，根据《中华人民共和国中医药法》、《河南省中医药条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。立法目的包括促进产业发展、加快强市建设。 -/
def coversLegislativePurposes (industryDevelopment strongCity : Bool) : Bool :=
  industryDevelopment && strongCity

theorem coversLegislativePurposesCases : coversLegislativePurposes true true = true ∧ coversLegislativePurposes true false = false := by decide

example : coversLegislativePurposes true true = true := by decide
example : coversLegislativePurposes true false = false := by decide

/- 原文
第十条　市、县（市）、区人民政府应当支持符合条件的道地中药材申报国家地理标志保护产品，注册地理标志商标。
-/

/- 政府支持对象。市、县（市）、区人民政府支持符合条件的道地中药材申报地理标志产品和注册地理标志商标。 -/
def eligibleForOriginSupport (authenticOrigin meetsConditions : Bool) : Bool :=
  authenticOrigin && meetsConditions

theorem eligibleForOriginSupportCases : eligibleForOriginSupport true true = true ∧ eligibleForOriginSupport true false = false := by decide

example : eligibleForOriginSupport true true = true := by decide
example : eligibleForOriginSupport true false = false := by decide

/- 原文
第十一条　中药材种植（养殖）应当严格管理农药、化肥、植物生长调节剂、饲料添加剂等农业投入品的使用，不得使用剧毒、高毒、高残留农药和国家禁止使用的其他物质。
-/

/- 种植投入品合规。严格管理农业投入品，并排除禁用物质。 -/
def inputManagementCompliant (strictManagement usesProhibited : Bool) : Bool :=
  strictManagement && !usesProhibited

theorem inputManagementCompliantCases : inputManagementCompliant true false = true ∧ inputManagementCompliant true true = false := by decide

example : inputManagementCompliant true false = true := by decide
example : inputManagementCompliant true true = false := by decide

/- 原文
第十二条　鼓励社会团体、企业制定高于国家标准、行业标准和地方标准的中药材团体标准、企业标准。
-/

/- 较高标准。鼓励制定同时高于国家、行业和地方标准的团体或企业标准。 -/
def aboveExistingStandards (aboveNational aboveIndustry aboveLocal : Bool) : Bool :=
  aboveNational && aboveIndustry && aboveLocal

theorem aboveExistingStandardsCases : aboveExistingStandards true true true = true ∧ aboveExistingStandards true false true = false := by decide

example : aboveExistingStandards true true true = true := by decide
example : aboveExistingStandards true false true = false := by decide

/- 原文
第十六条　鼓励和支持中药生产企业向中药材产地延伸产业链，在中药材产地建立中药材生产质量管理规范基地、定制药园、趁鲜加工基地和仓储物流基地等。
-/

/- 产地产业链延伸。鼓励中药生产企业向产地延伸产业链，例如在产地建立仓储物流基地。 -/
def localLogisticsExample (isAtOrigin storageLogisticsBase : Bool) : Bool :=
  isAtOrigin && storageLogisticsBase

theorem localLogisticsExampleCases : localLogisticsExample true true = true ∧ localLogisticsExample false true = false := by decide

example : localLogisticsExample true true = true := by decide
example : localLogisticsExample false true = false := by decide

/- 原文
第十七条　市、县（市）、区人民政府应当引导并规范中药材产地趁鲜切制加工，实现中药材趁鲜切制加工与炮制一体化。
中药饮片应当按照国家药品标准炮制；国家药品标准没有规定的，应当按照省药品监督管理部门制定的炮制规范炮制。
加工和生产中药材、中药饮片、中成药、中药制剂，不得使用掺杂使假、染色增重、霉烂变质的中药材，不得违反规定采取硫熏等加工方式。
-/

/- 标准适用顺序。有国家药品标准规定时适用国家标准，无规定时适用省药监部门制定的规范。 -/
def meetsApplicableStandard (hasNational meetsNational meetsProvincial : Bool) : Bool :=
  if hasNational then meetsNational else meetsProvincial

theorem meetsApplicableStandardCases : meetsApplicableStandard false false true = true ∧ meetsApplicableStandard true false true = false := by decide

example : meetsApplicableStandard false false true = true := by decide
example : meetsApplicableStandard true false true = false := by decide

/- 原文
第十八条　医疗机构可以按照法律规定，根据本医疗机构医师处方需要，在本医疗机构炮制、使用市场上没有供应的中药饮片，并对其炮制的中药饮片质量负责，保证药品安全。
-/

/- 质量责任主体。医疗机构对本机构依法炮制的中药饮片质量负责。 -/
def hasOwnPreparationResponsibility (medicalInstitution ownPreparation : Bool) : Bool :=
  medicalInstitution && ownPreparation

theorem hasOwnPreparationResponsibilityCases : hasOwnPreparationResponsibility true true = true ∧ hasOwnPreparationResponsibility true false = false := by decide

example : hasOwnPreparationResponsibility true true = true := by decide
example : hasOwnPreparationResponsibility true false = false := by decide

/- 原文
第十九条　鼓励和支持中医医疗机构建设符合中药制剂生产规范的制剂中心，推动医疗机构中药制剂共享和研发转化。
医疗机构配制的中药制剂品种，应当依法取得制剂批准文号。仅应用传统工艺配制的中药制剂品种，按照国家有关规定向省药品监督管理部门备案后即可配制，不需要取得制剂批准文号。
医疗机构配制的中药制剂，依法经省药品监督管理部门批准，可以在指定的医疗机构之间调剂使用。
市中医药主管部门会同市场监管部门按照程序向省药品监督管理部门推荐适宜调剂使用的医疗机构中药制剂品种目录。
-/

/- 跨机构调剂审批。医疗机构制剂经省药监部门批准，可以在指定机构间调剂。 -/
def transferApprovalSatisfied (provincialApproval designatedInstitutions : Bool) : Bool :=
  provincialApproval && designatedInstitutions

theorem transferApprovalSatisfiedCases : transferApprovalSatisfied true true = true ∧ transferApprovalSatisfied true false = false := by decide

example : transferApprovalSatisfied true true = true := by decide
example : transferApprovalSatisfied true false = false := by decide

/- 原文
第二十三条　鼓励医疗机构、科研机构、高等院校依据张仲景学术理论，开展药食同源中药材的药膳、食疗基础理论研究，建立仲景药膳体系和食疗食养标准。
鼓励生产企业、餐饮企业生产销售以药食同源中药材为主要原料的药膳、食养产品，鼓励医疗机构、养生保健机构等提供药膳服务。
-/

/- 研究倡导。鼓励医疗机构、科研机构和高校依据张仲景学术理论开展相关食养基础理论研究。 -/
def foodResearchEncouraged (listedInstitution usesZhongjingTheory relevantBasicResearch : Bool) : Bool :=
  listedInstitution && usesZhongjingTheory && relevantBasicResearch

theorem foodResearchEncouragedCases : foodResearchEncouraged true true true = true ∧ foodResearchEncouraged true false true = false := by decide

example : foodResearchEncouraged true true true = true := by decide
example : foodResearchEncouraged true false true = false := by decide

/- 原文
第二十八条　鼓励医疗机构、科研机构、生产企业、高等院校等开展中药作用机理、质量控制及循证医学研究，促进经典名方、名老中医验方及医疗机构中药制剂的转化应用。
支持医疗机构、科研机构、生产企业、高等院校等发展中药炮制技术，创新生产制备工艺，开展中药新药、新型中药饮片、中药配方颗粒的研究、生产和应用，研发中医药健康产品、中药制药设备和以中医药理论为指导的医疗器械。
-/

/- 质量控制研究。鼓励医疗机构、科研机构、生产企业、高等院校等开展中药质量控制研究。 -/
def qualityResearchEncouraged (coveredInstitution herbalQualityResearch : Bool) : Bool :=
  coveredInstitution && herbalQualityResearch

theorem qualityResearchEncouragedCases : qualityResearchEncouraged true true = true ∧ qualityResearchEncouraged true false = false := by decide

example : qualityResearchEncouraged true true = true := by decide
example : qualityResearchEncouraged true false = false := by decide

/- 原文
第三十条　市、县（市）、区人民政府应当支持医疗机构、科研机构、生产企业、高等院校等建设人才培育平台，开展中医药技术技能培训，培养应用型、复合型、创新型、技能型中医药人才队伍。
-/

/- 人才培育平台支持。市、县（市）、区人民政府应支持有关单位建设中医药人才培育平台。 -/
def trainingPlatformSupport (coveredInstitution talentPlatform : Bool) : Bool :=
  coveredInstitution && talentPlatform

theorem trainingPlatformSupportCases : trainingPlatformSupport true true = true ∧ trainingPlatformSupport true false = false := by decide

example : trainingPlatformSupport true true = true := by decide
example : trainingPlatformSupport true false = false := by decide

/- 原文
第三十三条　提供中医养生保健服务的非医疗机构及其人员，不得开展中医医疗活动，不得进行带有中医医疗性质的宣传，不得假借中医药理论和术语开展虚假宣传，欺骗和误导消费者，牟取不正当利益。
中医药、卫生健康部门应当会同市场监管等有关部门，加强对中医养生保健机构的监督管理，依法查处养生保健服务中的虚假宣传和欺诈等行为。
-/

/- 协同监管与虚假宣传查处。中医药、卫生健康部门会同市场监管等有关部门依法查处养生保健服务中的虚假宣传。 -/
def jointFalseAdvertisingEnforcement (medicineDepartment healthDepartment marketRegulator falseAdvertising : Bool) : Bool :=
  medicineDepartment && healthDepartment && marketRegulator && falseAdvertising

theorem jointFalseAdvertisingEnforcementCases : jointFalseAdvertisingEnforcement true true true true = true ∧ jointFalseAdvertisingEnforcement true true false true = false := by decide

example : jointFalseAdvertisingEnforcement true true true true = true := by decide
example : jointFalseAdvertisingEnforcement true true false true = false := by decide

end LocalLaw.«河南省».«南阳市».«南阳市中医药产业发展促进条例»
