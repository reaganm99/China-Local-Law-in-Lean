import Std

/- 《西安市机动车和非道路移动机械排气污染防治条例》
西安市人民代表大会常务委员会 · 索引公布日 2024-10-30，施行日 2024-10-30
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
-/

namespace LocalLaw.«陕西省».«西安市».«西安市机动车和非道路移动机械排气污染防治条例»

/- 原文
第十一条　本市机动车和非道路移动机械的污染物排放及其防治执行国家标准、国家和本省有关规定。
-/

/- 排放防治适用国家和省规范。市内机动车及非道路移动机械污染物排放防治适用国家标准和国家省有关规定 -/
def emissionsStandardsApply (withinCity motorVehicle nonRoadMobileMachinery emissionOrControl : Bool) : Bool :=
  withinCity && (motorVehicle || nonRoadMobileMachinery) && emissionOrControl

theorem emissionsStandardsApplyBoundary :
    emissionsStandardsApply true true true true = true ∧ emissionsStandardsApply true true true false = false := by decide

example : emissionsStandardsApply true true true true = true := by decide
example : emissionsStandardsApply true true true false = false := by decide

/- 原文
第二十四条　公安机关交通管理部门对未达到本市执行的污染物排放标准或者未进行环保信息公开的机动车，不予办理注册登记。
公安机关交通管理部门对未经定期排放检验或者经检验不合格的机动车，不予办理转入登记。
免予安全技术检验的车辆，不进行排放检验。
-/

/- 机动车注册登记禁限。未达到本市执行排放标准或未环保信息公开，公安交管部门不办理注册登记 -/
def emissionsNewRegistrationBar (trafficAuthority motorVehicle newRegistration emissionsStandardMet environmentalDisclosure : Bool) : Bool :=
  trafficAuthority && motorVehicle && newRegistration && (!emissionsStandardMet || !environmentalDisclosure)

theorem emissionsNewRegistrationBarBoundary :
    emissionsNewRegistrationBar true true true true false = true ∧ emissionsNewRegistrationBar true true true true true = false := by decide

example : emissionsNewRegistrationBar true true true true false = true := by decide
example : emissionsNewRegistrationBar true true true true true = false := by decide

end LocalLaw.«陕西省».«西安市».«西安市机动车和非道路移动机械排气污染防治条例»
