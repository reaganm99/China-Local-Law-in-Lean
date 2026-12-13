import Std

/- 《周口市贾鲁河保护条例》
周口市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
-/

namespace LocalLaw.«河南省».«周口市».«周口市贾鲁河保护条例»

/- 原文
第一条　为了加强贾鲁河流域生态环境保护，防治水灾害，推进水资源节约集约利用，促进跨行政区域流域协同保护，推动经济社会高质量发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 生态环境与跨区保护目的。立法目的包括加强流域生态环境保护与促进跨行政区域协同保护。 -/
def basinProtectionPurposes (environmentalProtection crossRegionCooperation : Bool) : Bool :=
  environmentalProtection && crossRegionCooperation

theorem basinProtectionPurposesRequiresBoth (environmentalProtection crossRegionCooperation : Bool) (h : basinProtectionPurposes environmentalProtection crossRegionCooperation = true) :
    environmentalProtection = true ∧ crossRegionCooperation = true := by
  cases environmentalProtection <;> cases crossRegionCooperation <;> simp_all [basinProtectionPurposes]

example : basinProtectionPurposes true true = true := by decide
example : basinProtectionPurposes true false = false := by decide

/- 原文
第十四条　市人民政府应当与郑州市、开封市、许昌市人民政府建立健全贾鲁河生态环境保护联合预防预警机制和应急处置联动机制，发现重大隐患和问题的，应当采取措施及时协调处置；发生突发生态环境事件时，协同采取措施控制污染，共同推动生态环境治理和修复工作。
-/

/- 跨市生态保护机制。市政府与三市共同建立健全联合预防预警和应急处置联动机制。 -/
def jointProtectionMechanisms (jointEarlyWarning coordinatedResponse : Bool) : Bool :=
  jointEarlyWarning && coordinatedResponse

theorem jointProtectionMechanismsRequiresBoth (jointEarlyWarning coordinatedResponse : Bool) (h : jointProtectionMechanisms jointEarlyWarning coordinatedResponse = true) :
    jointEarlyWarning = true ∧ coordinatedResponse = true := by
  cases jointEarlyWarning <;> cases coordinatedResponse <;> simp_all [jointProtectionMechanisms]

example : jointProtectionMechanisms true true = true := by decide
example : jointProtectionMechanisms true false = false := by decide

/- 原文
第十八条　市、贾鲁河流域县、区司法机关应当与毗邻同级司法机关协同，建立健全贾鲁河保护工作的司法协作机制，完善执法信息交换互通、案件线索移送等工作制度，共同预防和惩治破坏流域防洪安全、生态安全、工程安全和供水安全等违法犯罪活动。
-/

/- 司法协作制度。司法机关协作机制包括执法信息交换互通和案件线索移送制度。 -/
def judicialCooperationProcedures (informationExchange clueTransfer : Bool) : Bool :=
  informationExchange && clueTransfer

theorem judicialCooperationProceduresRequiresBoth (informationExchange clueTransfer : Bool) (h : judicialCooperationProcedures informationExchange clueTransfer = true) :
    informationExchange = true ∧ clueTransfer = true := by
  cases informationExchange <;> cases clueTransfer <;> simp_all [judicialCooperationProcedures]

example : judicialCooperationProcedures true true = true := by decide
example : judicialCooperationProcedures true false = false := by decide

/- 原文
第四十七条　鼓励在保护生态环境的前提下，充分利用贾鲁河流域资源禀赋，因地制宜发展优质蔬菜、畜禽生产、农作物新品种、餐饮食品等特色产业，持续擦亮中原粮仓名片，打造中原菜都品牌，创建中原牧场样板。
-/

/- 特色产业发展前提。特色产业发展受生态保护前提约束并需因地制宜。 -/
def distinctiveIndustryCondition (protectsEcology locallyAdapted : Bool) : Bool :=
  protectsEcology && locallyAdapted

theorem distinctiveIndustryConditionRequiresBoth (protectsEcology locallyAdapted : Bool) (h : distinctiveIndustryCondition protectsEcology locallyAdapted = true) :
    protectsEcology = true ∧ locallyAdapted = true := by
  cases protectsEcology <;> cases locallyAdapted <;> simp_all [distinctiveIndustryCondition]

example : distinctiveIndustryCondition true true = true := by decide
example : distinctiveIndustryCondition true false = false := by decide

end LocalLaw.«河南省».«周口市».«周口市贾鲁河保护条例»
