import Std

/- 《佛山市批发市场消防安全管理规定》
佛山市人民代表大会常务委员会 · 索引公布日 2026-10-19，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2
-/

namespace LocalLaw.«广东省».«佛山市».«佛山市批发市场消防安全管理规定»

/- 原文
第十二条　批发市场内的经营者及其员工应当履行下列消防安全职责：
（一）不更改或者占用经营场所的平面布置、疏散通道和疏散路线，不妨碍疏散设施及其他消防设施的使用；
（二）主动接受消防安全宣传教育培训，遵守消防安全管理制度和操作规程；
（三）熟悉本工作场所灭火器、消火栓等消防设施、器材的使用方法，掌握火场逃生自救基本技能，熟悉安全出口的位置，参加批发市场组织的灭火和应急疏散预案演练；
（四）熟悉本批发市场的火灾危险性，会报火警、会扑救初起火灾、会组织疏散逃生和自救；
（五）每日到岗后及下班前检查工作设施、设备、场地、电源插座、电气设备的使用状态等，发现隐患及时排除或者报告；
（六）督促顾客访客遵守消防安全管理制度。
-/

/- 消防安全宣传教育培训职责。批发市场内经营者和员工均应主动接受消防安全宣传教育培训。 -/
inductive MarketRole where
  | operator
  | employee
  | visitor
def articleTrainingDuty : MarketRole → Bool
  | .operator | .employee => true
  | .visitor => false
theorem bothMarketRolesTrain :
    articleTrainingDuty .operator && articleTrainingDuty .employee = true := by rfl
example : articleTrainingDuty .employee = true := by rfl
example : articleTrainingDuty .visitor = false := by rfl

end LocalLaw.«广东省».«佛山市».«佛山市批发市场消防安全管理规定»
