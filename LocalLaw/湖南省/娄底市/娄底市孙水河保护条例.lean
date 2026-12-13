import Std

/- 《娄底市孙水河保护条例》
娄底市人民代表大会常务委员会 · 索引公布日 2026-10-22，施行日 2026-10-22
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
-/

namespace LocalLaw.«湖南省».«娄底市».«娄底市孙水河保护条例»

/- 原文
第十九条　直接或者间接向孙水河流域水体排放工业废水、医疗污水以及其他按照规定应当取得排污许可证方可排放废水、污水的企业事业单位和其他生产经营者，应当取得入河排污口设置许可和排污许可证；城镇污水集中处理设施的运营单位，也应当取得入河排污口设置许可和排污许可证。
禁止企业事业单位和其他生产经营者无入河排污口设置许可、排污许可证或者违反排污许可证的规定向孙水河流域水体排放前款规定的废水、污水。
-/

/- 第一款，孙水河流域排放许可。许可规定覆盖相关排放单位及城镇污水集中处理设施运营单位。 -/
def article19Compliant (regulatedDischarger treatmentOperator outletPermit dischargePermit : Bool) : Bool :=
  !(regulatedDischarger || treatmentOperator) || (outletPermit && dischargePermit)

theorem article19_requires_both_permits (outlet discharge : Bool) :
    article19Compliant false true outlet discharge = (outlet && discharge) ∧
    article19Compliant true false outlet discharge = (outlet && discharge) := by
  constructor <;> rfl

example : article19Compliant false true true true = true := by decide
example : article19Compliant true false false true = false := by decide

/- 原文
第二十二条　孙水河流域县级以上人民政府应当在孙水河流域依法划定禁止建设畜禽养殖场、养殖小区的区域。禁止建设畜禽养殖场、养殖小区的区域和禁养畜禽的规模应当向社会公布。
禁养区范围内现有的畜禽养殖场、养殖小区，应当依法限期退出。
-/

/- 第二款，禁养区内现有养殖场和养殖小区退出。禁养区内现有的养殖场、小区应当依法限期退出。 -/
def article22ExitRequired (insideZone existingFarm existingCommunity : Bool) : Bool :=
  insideZone && (existingFarm || existingCommunity)

theorem article22_existing_facilities_must_exit (farm community : Bool) :
    article22ExitRequired true farm community = (farm || community) := by rfl

example : article22ExitRequired true false true = true := by decide
example : article22ExitRequired false true true = false := by decide

end LocalLaw.«湖南省».«娄底市».«娄底市孙水河保护条例»
