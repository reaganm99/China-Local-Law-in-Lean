import Std

/- 《南京市城市数字治理若干规定》
南京市人民代表大会常务委员会 · 索引公布日 2025-02-05，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019540ec4ffc0475
-/

namespace LocalLaw.«江苏省».«南京市».«南京市城市数字治理若干规定»

/- 原文
第二十二条　市数据主管部门应当会同有关部门推动建设全市统一的“我的南京”系列门户。除法律、法规另有规定外，公共管理和服务机构应当按照规定整合各类政务应用，依托统建类门户进行同源管理、同源发布。
-/

/- 第二句所规定的政务应用整合和门户管理发布。公共管理和服务机构适用按规定整合政务应用并依托统建类门户同源管理、同源发布的义务，但法律、法规另有规定时除外。 -/
def portalIntegrationRequired (publicInstitution otherLegalRule : Bool) : Bool :=
  publicInstitution && !otherLegalRule

theorem portalExceptionDisplacesIntegration (publicInstitution : Bool) :
    portalIntegrationRequired publicInstitution true = false := by
  cases publicInstitution <;> decide

example : portalIntegrationRequired true false = true := by decide
example : portalIntegrationRequired false false = false := by decide

/- 原文
第二十六条　市、区人民政府和江北新区管理机构应当创新监管理念和方法，实施包容审慎监管，对探索城市数字治理工作中出现失误或者偏差的有关部门及其工作人员，符合规定条件且勤勉尽责、未牟取私利的，依法予以免责或者减轻责任。
-/

/- 探索城市数字治理中出现失误或偏差的免责或减责条件。有关部门或工作人员在探索城市数字治理工作中出现失误或偏差，且符合规定条件、勤勉尽责、未牟取私利时，依法免责或者减轻责任。 -/
def qualifiesForRelief (explorationError requiredConditions diligent privateGain : Bool) : Bool :=
  explorationError && requiredConditions && diligent && !privateGain

theorem privateGainPrecludesRelief :
    qualifiesForRelief true true true true = false := by decide

example : qualifiesForRelief true true true false = true := by decide
example : qualifiesForRelief true true false false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市城市数字治理若干规定»
