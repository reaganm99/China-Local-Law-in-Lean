import Std

/- 《临沧市河道采砂管理条例》
临沧市人民代表大会常务委员会 · 索引公布日 2023-12-05，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9e9a752a5421
-/

namespace LocalLaw.«云南省».«临沧市».«临沧市河道采砂管理条例»

/- 原文
第一条　为了加强生态文明建设，强化河道管理，规范河道采砂，保持河势稳定，保障防洪、供水、航运和基础设施安全，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。列举河道采砂管理的生态、河势和公共安全目标 -/
def riverSandPurpose : String → String
  | "加强生态文明建设" => "立法目的"
  | "强化河道管理" => "立法目的"
  | "规范河道采砂" => "立法目的"
  | "保持河势稳定" => "立法目的"
  | "保障防洪安全" => "立法目的"
  | "保障供水安全" => "立法目的"
  | "保障航运安全" => "立法目的"
  | "保障基础设施安全" => "立法目的"
  | _ => "不适用"

theorem riverSandPurposeFirstCase : riverSandPurpose "加强生态文明建设" = "立法目的" := by decide

example : riverSandPurpose "保障基础设施安全" = "立法目的" := by decide
example : riverSandPurpose "未列举情形" = "不适用" := by decide

/- 原文
第六条　县（区）人民政府全面统筹河道采砂管理联合执法检查工作，组织水务、公安、自然资源、生态环境、交通运输、农业农村、应急管理、市场监管、林业和草原、税务等部门，共同对河道采砂中开采、运输、销售等活动开展执法检查，查处违法违规采砂行为，维护河道采砂秩序。
-/

/- 联合执法检查。县区政府统筹联合检查，检查涵盖开采、运输、销售 -/
def sandInspection : String → String
  | "开采" => "县区政府统筹联合检查"
  | "运输" => "县区政府统筹联合检查"
  | "销售" => "县区政府统筹联合检查"
  | _ => "不适用"

theorem sandInspectionFirstCase : sandInspection "开采" = "县区政府统筹联合检查" := by decide

example : sandInspection "销售" = "县区政府统筹联合检查" := by decide
example : sandInspection "未列举情形" = "不适用" := by decide

/- 原文
第十条　河道采砂规划确定的可采区或者可采期内出现影响河势稳定、防洪安全、通航安全、生态环境等重大事件，应当按照县（区）人民政府水行政主管部门的要求采取暂停采砂等应急管理措施。
前款规定的情形消除后，县（区）人民政府水行政主管部门应当及时解除应急管理措施。
-/

/- 应急管理措施。可采区或可采期内发生影响所列事项的重大事件时，按水行政主管部门要求采取应急管理措施；前述情形消除后，主管部门及时解除措施 -/
def mustTakeSandEmergencyMeasures (inMiningZone inMiningPeriod majorImpact : Bool) : Bool :=
  (inMiningZone || inMiningPeriod) && majorImpact

theorem mustTakeSandEmergencyMeasuresSatisfied : mustTakeSandEmergencyMeasures false true true = true := by decide

example : mustTakeSandEmergencyMeasures false true true = true := by decide
example : mustTakeSandEmergencyMeasures true true false = false := by decide

def mustLiftSandEmergencyMeasures (measuresInPlace triggeringCircumstancesEnded : Bool) : Bool :=
  measuresInPlace && triggeringCircumstancesEnded

example : mustLiftSandEmergencyMeasures true true = true := by decide
example : mustLiftSandEmergencyMeasures true false = false := by decide

end LocalLaw.«云南省».«临沧市».«临沧市河道采砂管理条例»
