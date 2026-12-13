import Std

/- 《太原市大气污染防治条例》
太原市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-10
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
-/

namespace LocalLaw.«山西省».«太原市».«太原市大气污染防治条例»

/- 原文
第三十三条　市、县（市、区）人民政府应当将重污染天气应对纳入突发事件应急管理体系，制定重污染天气应对预案，报上一级人民政府生态环境主管部门备案并公布。
市、县（市）人民政府应当依据重污染天气的预警等级，及时启动应急预案，根据应急需要可以采取责令有关企业停产或者限产、限制部分机动车行驶、禁止燃放烟花爆竹、停止工地土石方作业和建筑物拆除施工、停止露天烧烤、停止幼儿园和学校组织的户外活动、组织开展人工影响天气作业等应急措施。
-/

/- 重污染天气预案编制、备案及公开。按本条第一款，市和县级政府应将应对纳入突发事件应急管理体系，制定预案并报上一级政府生态环境主管部门备案，同时公布 -/
def emergencyPlanComplete (integrated prepared filedWithSuperiorAuthority published : Bool) : Bool :=
  integrated && prepared && filedWithSuperiorAuthority && published

theorem filing_without_publication_incomplete (integrated prepared filed : Bool) :
    emergencyPlanComplete integrated prepared filed false = false := by
  simp [emergencyPlanComplete]

example : emergencyPlanComplete true true true true = true := by decide
example : emergencyPlanComplete true true false true = false := by decide

/- 原文
第三十六条　机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的，由公安机关交通管理部门依法予以处罚。
-/

/- 机动车排放检验不合格时的道路行驶。机动车驾驶人驾驶排放检验不合格的机动车上道路行驶，由公安机关交通管理部门依法予以处罚 -/
def triggersEmissionInspectionPenalty (driver operatingMotorVehicle onRoad failedInspection : Bool) : Bool :=
  driver && operatingMotorVehicle && onRoad && failedInspection

theorem failed_inspection_without_road_driving (driver operatingMotorVehicle : Bool) :
    triggersEmissionInspectionPenalty driver operatingMotorVehicle false true = false := by
  simp [triggersEmissionInspectionPenalty]

example : triggersEmissionInspectionPenalty true true true true = true := by decide
example : triggersEmissionInspectionPenalty true true true false = false := by decide

end LocalLaw.«山西省».«太原市».«太原市大气污染防治条例»
