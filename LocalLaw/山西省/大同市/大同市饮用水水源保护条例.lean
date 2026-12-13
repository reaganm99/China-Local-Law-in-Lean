import Std

/- 《大同市饮用水水源保护条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
-/

namespace LocalLaw.«山西省».«大同市».«大同市饮用水水源保护条例»

/- 原文
第二十条　在生活饮用水水源受到严重污染，威胁供水安全等紧急情况下，生态环境主管部门应当报经同级人民政府批准，采取强制性的应急措施，包括责令有关企业事业单位减少或者停止排放污染物。
-/

/- 生活饮用水水源严重污染并威胁供水安全的紧急情形。生态环境主管部门报经同级人民政府批准后采取强制性应急措施 -/
def emergencyProcedure (severe supplyThreat approved acted : Bool) : Bool :=
  !(severe && supplyThreat) || (approved && acted)

theorem unapprovedEmergencyMeasureFails :
    emergencyProcedure true true false true = false := by decide

example : emergencyProcedure true true true true = true := by decide
example : emergencyProcedure true true true false = false := by decide

/- 原文
第二十四条　饮用水水源保护区及其他饮用水水源所在地的乡（镇）人民政府、街道办事处及村民（居民）委员会应当教育和督促居民遵守饮用水水源保护法律、法规，做好所在区域内的生活污水和垃圾处理设施的建设和管理工作，支持、配合生态环境主管部门和其他有关部门查处污染、破坏饮用水水源的违法行为。
-/

/- 保护区及其他饮用水水源所在地的所列基层组织。设施职责同时涉及生活污水和垃圾处理设施的建设和管理 -/
def localWaterDuties (covered educated supervised built managed supported cooperated : Bool) : Bool :=
  !covered || (educated && supervised && built && managed && supported && cooperated)

theorem constructionWithoutManagementFails (educated supervised supported cooperated : Bool) :
    localWaterDuties true educated supervised true false supported cooperated = false := by
  simp [localWaterDuties]

example : localWaterDuties true true true true true true true = true := by decide
example : localWaterDuties true true true true true false true = false := by decide

end LocalLaw.«山西省».«大同市».«大同市饮用水水源保护条例»
