import Std

/- 《铜仁古城保护条例》
铜仁市人民代表大会常务委员会 · 索引公布日 2021-11-29，施行日 2022-01-10
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
-/

namespace LocalLaw.«贵州省».«铜仁市».«铜仁古城保护条例»

/- 原文
第三条　铜仁古城保护坚持政府主导、统一管理、分类保护、合理利用、多方参与的原则。
-/

/- 保护原则。将五项原则分别核对 -/
def observesPrinciples (governmentLed unified classified reasonable participatory : Bool) : Bool :=
  governmentLed && unified && classified && reasonable && participatory

theorem withoutClassifiedProtection (g u r p : Bool) :
    observesPrinciples g u false r p = false := by
  cases g <;> cases u <;> rfl

example : observesPrinciples true true true true true = true := rfl
example : observesPrinciples true true true true false = false := rfl

/- 原文
第五条　市人民政府设立的铜仁古城保护管理机构（以下统称古城保护机构），负责古城保护管理的日常工作，履行下列职责：\
（一）宣传实施古城保护有关法律、法规和本条例；\
（二）组织编制古城保护名录、建立档案、设置保护标识、明确保护责任单位；
（三）负责古城公共基础设施和有关建设、修缮、经营活动的监督管理工作；
（四）会同碧江区人民政府、古城所在地街道办事处和相关部门建立古城保护共管共建机制；
（五）与古城保护管理有关的其他工作。
-/

/- 保护名录相关职责。核对编制名录、建档、设置标识和明确保护责任单位 -/
def listDutiesComplete (listed archived marked assigned : Bool) : Bool :=
  listed && archived && marked && assigned

theorem missingProtectionSigns (l a s : Bool) :
    listDutiesComplete l a false s = false := by
  cases l <;> cases a <;> rfl

example : listDutiesComplete true true true true = true := rfl
example : listDutiesComplete true true true false = false := rfl

end LocalLaw.«贵州省».«铜仁市».«铜仁古城保护条例»
