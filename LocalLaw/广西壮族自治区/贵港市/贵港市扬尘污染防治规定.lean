import Std

/- 《贵港市扬尘污染防治规定》
贵港市人民代表大会常务委员会 · 索引公布日 2025-12-05，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b683d03a42a2d
-/

namespace LocalLaw.«广西壮族自治区».«贵港市».«贵港市扬尘污染防治规定»

/- 原文
第九条　扬尘污染防治监督管理有关部门可以通过现场检查监测、自动监测、遥感监测、无人机巡查、远红外摄像等监控措施开展扬尘污染动态监管，依法及时处理扬尘污染违法行为。
-/

/- 扬尘污染违法行为的处理。监督管理有关部门负责依法及时处理扬尘污染违法行为 -/
def timelyHandlingRequired (responsibleDepartment dustViolation : Bool) : Bool :=
  responsibleDepartment && dustViolation

theorem violationTriggersTimelyHandling :
    timelyHandlingRequired true true = true := by decide

example : timelyHandlingRequired true false = false := by decide
example : timelyHandlingRequired false true = false := by decide

/- 原文
第十八条　开矿采石及其加工作业，应当采取下列扬尘污染防治措施：
（一）开采作业采用自带收尘器的钻孔设备，在爆破环节采取水泡泥除尘、湿式喷淋除尘等措施；
（二）产生粉尘的生产设备、生产环节采取负压除尘措施或者其他有效除尘措施；
（三）矿石输送采用封闭输送带，并对上、下料口进行密闭，矿石装卸采取密闭措施，并采取喷淋等降尘措施；
（四）法律、法规规定的其他措施。
-/

/- 产生粉尘的生产设备及生产环节。须采取负压除尘或其他有效除尘措施 -/
def productionDustControl (negativePressure otherEffective : Bool) : Bool :=
  negativePressure || otherEffective

theorem effectiveAlternativeSuffices (negativePressure : Bool) :
    productionDustControl negativePressure true = true := by
  cases negativePressure <;> decide

example : productionDustControl true false = true := by decide
example : productionDustControl false false = false := by decide

end LocalLaw.«广西壮族自治区».«贵港市».«贵港市扬尘污染防治规定»
