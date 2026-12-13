import Std

/- 《无锡市消防条例》
无锡市人民代表大会常务委员会 · 索引公布日 2024-08-09，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市消防条例»

/- 原文
第十三条　市、县级市、区公安机关应当履行下列消防工作职责：
（一）查处职责范围内涉及消防安全的违法犯罪行为；
（二）组织指导公安派出所按照分级分类监管要求开展日常消防监督检查和消防宣传教育活动；
（三）协助维护火灾现场秩序，保护现场，参与火灾事故调查处理；
（四）法律、法规、规章规定的其他消防工作职责。
-/

/- 第（二）项的公安机关组织指导职责。市、县级市、区公安机关应当组织指导公安派出所按分级分类监管要求开展日常消防监督检查和宣传教育。 -/
inductive PoliceOrganLevel where
  | city | countyCity | district | other

def mustOrganizeAndGuidePoliceStations : PoliceOrganLevel → Bool
  | .city | .countyCity | .district => true
  | .other => false

theorem policeGuidanceCoversCountyCityAndDistrict :
    mustOrganizeAndGuidePoliceStations .countyCity &&
      mustOrganizeAndGuidePoliceStations .district = true := by decide

example : mustOrganizeAndGuidePoliceStations .city = true := by decide
example : mustOrganizeAndGuidePoliceStations .other = false := by decide

/- 原文
第十五条　消防救援机构、住房城乡建设、公安机关、应急管理、市场监督管理以及其他有关部门和镇人民政府、街道办事处，应当依托全市统一的指挥调度平台，建立健全消防安全信息共享、执法协作、应急联合处置机制。
消防救援机构可以统筹调用镇人民政府、街道办事处的综合行政执法力量配合开展消防监督执法工作，建立联合执法、异地交叉执法检查机制。
-/

/- 第一款的行政协作机制。条文列举的部门和镇人民政府、街道办事处依托统一平台建立健全信息共享、执法协作和应急联合处置机制。 -/
def satisfiesCoordinationDuty
    (coveredBody usesCityPlatform sharesInformation cooperatesInEnforcement coordinatesResponse : Bool) :
    Bool :=
  !coveredBody ||
    (usesCityPlatform && sharesInformation && cooperatesInEnforcement && coordinatesResponse)

theorem missingEnforcementCooperationFails
    (platform information response : Bool) :
    satisfiesCoordinationDuty true platform information false response = false := by
  cases platform <;> cases information <;> cases response <;> rfl

example : satisfiesCoordinationDuty true true true true true = true := by decide
example : satisfiesCoordinationDuty true false true true true = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市消防条例»


/- 《无锡市消防条例》
无锡市人民代表大会常务委员会 · 索引公布日 2024-08-09，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市消防条例».Extra6

/- 原文
第六条　维护消防安全是全社会的共同责任。任何单位和个人都有遵守消防法律法规、保护消防设施、学习消防知识、预防火灾和报告火警的义务。
-/

/- 全文。单位和个人须履行守法、保护设施、学习、预防和报告义务。 -/
def fireDutiesMet6 (unit individual compliesLaw protectsFacilities learns prevents reports : Bool) : Bool := (unit || individual) && compliesLaw && protectsFacilities && learns && prevents && reports
theorem fireDutiesMet6Positive : fireDutiesMet6 false true true true true true true = true := rfl
example : fireDutiesMet6 false true true true true true true = true := rfl
example : fireDutiesMet6 true false true true true true false = false := rfl

end LocalLaw.«江苏省».«无锡市».«无锡市消防条例».Extra6
