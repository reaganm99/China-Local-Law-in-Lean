import Std

/- 《呼和浩特市城市排水管理条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2025-10-11，施行日 2025-10-11
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市城市排水管理条例»

/- 原文
第四条　市、区人民政府住房和城乡建设主管部门是城市排水主管部门，负责本行政区域内城市排水的监督管理工作。
发展改革、工业和信息化、公安、财政、自然资源、生态环境、水行政、卫生健康、应急管理、市场监督管理、行政审批和政务服务、城市管理等部门按照各自职责做好城市排水相关工作。
-/

/- 第一款规定的城市排水监管职责。市或区住建主管部门在本行政区域负责监管 -/
def drainageOversight (municipalOrDistrict housingAuthority withinJurisdiction : Bool) : Bool :=
  municipalOrDistrict && housingAuthority && withinJurisdiction

theorem drainageOversight_iff (l h j : Bool) :
    drainageOversight l h j = true ↔ l = true ∧ h = true ∧ j = true := by
  cases l <;> cases h <;> cases j <;> decide

example : drainageOversight true true true = true := rfl
example : drainageOversight true true false = false := rfl

/- 原文
第十九条　城市排水主管部门应当在汛期前对公共排水设施进行全面检查，发现问题的，责成有关单位限期处理；加强对涵洞、隧道、老旧小区、地下空间等易涝区域的巡查，配备必要的强制排水设施和装备。
-/

/- 首句的检查及限期处理。主管部门汛期前全面检查公共排水设施，发现问题则责成有关单位限期处理 -/
def inspectionRequired (beforeFloodSeason publicFacility : Bool) : Bool :=
  beforeFloodSeason && publicFacility

def correctionOrder (beforeFloodSeason publicFacility problemFound : Bool) : Bool :=
  inspectionRequired beforeFloodSeason publicFacility && problemFound

theorem correctionOrder_iff (s f p : Bool) :
    correctionOrder s f p = true ↔ s = true ∧ f = true ∧ p = true := by
  cases s <;> cases f <;> cases p <;> decide

example : correctionOrder true true true = true := rfl
example : inspectionRequired true true = true ∧ correctionOrder true true false = false :=
  ⟨rfl, rfl⟩

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市城市排水管理条例»
