import Std

/- 《江苏省城市市容和环境卫生管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
-/

namespace LocalLaw.«江苏省».«本级».«江苏省城市市容和环境卫生管理条例»

/- 原文
第二条　本省行政区域内城市市容和环境卫生（以下简称市容环卫）管理及其相关活动，适用本条例。
依照本条例实施市容环卫管理的区域范围，包括设市城市和县城的建成区，以及设区的市、县（市）人民政府决定实施市容环卫管理的建制镇和集镇的建成区。具体范围由设区的市、县（市）人民政府根据人民群众生产生活需要和城镇化进程确定，并向社会公布。
-/

/- 市容环卫管理区域。判断本省建成区是否符合第二款列举的区域类别条件。 -/
def includedSanitationArea
    (inProvince builtUp cityOrCountySeat townOrMarketTown governmentDecision : Bool) : Bool :=
  inProvince && builtUp && (cityOrCountySeat || (townOrMarketTown && governmentDecision))

theorem townBuiltUpAreaNeedsGovernmentDecision (governmentDecision : Bool) :
    includedSanitationArea true true false true governmentDecision = governmentDecision := by
  cases governmentDecision <;> decide

example : includedSanitationArea true true true false false = true := by decide
example : includedSanitationArea true false false true true = false := by decide

/- 原文
第九条　市容环卫责任人应当保持责任区内地面干净、立面整洁、设施完好，具体要求由设区的市人民政府制定并向社会公布。
市容环卫责任人对责任区内损害市容环卫的行为，应当予以劝阻、制止；劝阻、制止无效的，向所在地城市管理等有关部门或者乡镇人民政府报告。
-/

/- 劝阻制止无效后的报告。判断市容环卫责任人向所在地有权部门或者乡镇人民政府报告的条件。 -/
def requiresSanitationReport
    (responsiblePerson withinArea harmfulConduct interventionFailed : Bool) : Bool :=
  responsiblePerson && withinArea && harmfulConduct && interventionFailed

theorem failedInterventionRequiresReporting (interventionFailed : Bool) :
    requiresSanitationReport true true true interventionFailed = interventionFailed := by
  cases interventionFailed <;> decide

example : requiresSanitationReport true true true true = true := by decide
example : requiresSanitationReport true false true true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省城市市容和环境卫生管理条例»
