import Std

/- 《浙江省公益林和森林公园条例》
浙江省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9
-/

namespace LocalLaw.«浙江省».«本级».«浙江省公益林和森林公园条例»

/- 原文
第十条　县（市、区）人民政府应当与有公益林管护任务的乡镇人民政府、街道办事处或者国有林场等单位，签订公益林保护管理责任书；有公益林管护任务的乡镇人民政府、街道办事处应当与村集体经济组织签订公益林保护管理责任书。
乡镇人民政府、街道办事处和村集体经济组织、国有林场等单位，应当根据公益林管护需要划分管护责任区，配备相应的护林员，落实管护责任。
-/

/- 有公益林管护任务的乡镇政府或街道办事处。核验县级政府与本单位及本单位与村集体经济组织签订责任书，并按需划分责任区、配备护林员、落实责任 -/
def townshipForestDutiesMet (countyAgreement villageAgreement allocatedZones
    assignedRangers implementedResponsibilities : Bool) : Bool :=
  countyAgreement && villageAgreement && allocatedZones && assignedRangers &&
    implementedResponsibilities

theorem townshipDutiesRequireForestRangers (county village zones rangers responsibilities : Bool)
    (h : townshipForestDutiesMet county village zones rangers responsibilities = true) :
    rangers = true := by
  cases rangers <;> simp_all [townshipForestDutiesMet]

example : townshipForestDutiesMet true true true true true = true := by decide
example : townshipForestDutiesMet true true true false true = false := by decide

/- 原文
第二十六条　违反本条例第二十三条第一款规定，在森林公园内从事禁止行为的，由林业、民政、自然资源、住房城乡建设等部门，按照各自职责依法处理。
-/

/- 森林公园禁止行为的处理条件。适用第二十三条第一款的禁止行为须发生在森林公园内，由有相应职责的部门依法处理 -/
def parkEnforcementApplies (withinPark prohibitedUnderArticle23
    withinDepartmentJurisdiction : Bool) : Bool :=
  withinPark && prohibitedUnderArticle23 && withinDepartmentJurisdiction

theorem parkEnforcementRequiresDepartmentJurisdiction (inside prohibited : Bool) :
    parkEnforcementApplies inside prohibited false = false := by
  simp [parkEnforcementApplies]

example : parkEnforcementApplies true true true = true := by decide
example : parkEnforcementApplies false true true = false := by decide
example : parkEnforcementApplies true true false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省公益林和森林公园条例»
