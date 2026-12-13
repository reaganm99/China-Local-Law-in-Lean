import Std

/- 《东营市黄河三角洲生态保护与修复条例》
东营市人民代表大会常务委员会 · 索引公布日 2024-05-31，施行日 2024-05-31
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
-/

namespace LocalLaw.«山东省».«东营市».«东营市黄河三角洲生态保护与修复条例»

/- 原文
第一条　为了贯彻落实黄河流域生态保护和高质量发展重大国家战略，加强黄河三角洲生态保护与修复，促进生态系统健康，提高生物多样性，根据《中华人民共和国黄河保护法》《中华人民共和国湿地保护法》《山东省黄河三角洲生态保护条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的中的保护与修复。加强黄河三角洲生态保护与修复属于立法目的 -/
def deltaProtectionPurpose (strengthensProtection strengthensRestoration : Bool) : Bool :=
  strengthensProtection && strengthensRestoration

theorem deltaProtectionPurposeExample : deltaProtectionPurpose true true = true := by decide

example : deltaProtectionPurpose true true ≠ false := by decide
example : deltaProtectionPurpose true false = false := by decide

/- 原文
第六条　一切单位和个人都有合理利用自然资源、享有良好生态环境的权利，并有依法保护生态环境和节约自然资源的义务。
-/

/- 单位和个人的环境与资源义务。单位及个人均有依法保护生态环境和节约自然资源的义务 -/
def environmentalDutiesSatisfied (protectsEnvironmentUnderLaw conservesResources : Bool) : Bool :=
  protectsEnvironmentUnderLaw && conservesResources

theorem environmentalDutiesSatisfiedExample : environmentalDutiesSatisfied true true = true := by decide

example : environmentalDutiesSatisfied true true ≠ false := by decide
example : environmentalDutiesSatisfied true false = false := by decide

/- 原文
第四十三条　自然资源和规划、农业农村、海洋发展和渔业部门应当对濒危的陆生和水生野生动植物、受到破坏的野生动物栖息地、野生植物天然集中分布区和破碎化的典型生态系统，以及具有重要经济、社会价值的已遭到破坏的海洋生态区域，采取封育保护、迁地保护、建立遗传基因库等方式进行抢救性修复。
-/

/- 主管部门对相关海洋生态区域的抢救性修复。有关部门应对已遭破坏且具有重要经济和社会价值的海洋生态区域进行抢救性修复 -/
def marineRescueRestorationRequired (competentDepartment marineArea damaged importantEconomicValue importantSocialValue : Bool) : Bool :=
  competentDepartment && marineArea && damaged && importantEconomicValue && importantSocialValue

theorem marineRescueRestorationRequiredExample : marineRescueRestorationRequired true true true true true = true := by decide

example : marineRescueRestorationRequired true true true true true ≠ false := by decide
example : marineRescueRestorationRequired true true false true true = false := by decide

/- 原文
第四十六条　市、县（区）人民政府应当按照权责统一、合理补偿，谁受益、谁补偿的原则建立生态补偿制度，拓宽补偿资金渠道，对因生态保护与修复给相关权益人合法权益造成损失的，应当给予补偿。
-/

/- 合法权益损失的补偿。因生态保护与修复给相关权益人合法权益造成损失的，应给予补偿 -/
def ecologicalCompensationRequired (affectedRightHolder lossOfLawfulInterest causedByProtectionAndRestoration : Bool) : Bool :=
  affectedRightHolder && lossOfLawfulInterest && causedByProtectionAndRestoration

theorem ecologicalCompensationRequiredExample : ecologicalCompensationRequired true true true = true := by decide

example : ecologicalCompensationRequired true true true ≠ false := by decide
example : ecologicalCompensationRequired true true false = false := by decide

end LocalLaw.«山东省».«东营市».«东营市黄河三角洲生态保护与修复条例»
