import Std

/- 《黄山市文明行为促进条例》
黄山市人民代表大会常务委员会 · 索引公布日 2020-10-20，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
-/

namespace LocalLaw.«安徽省».«黄山市».«黄山市文明行为促进条例»

/- 原文
第十三条　非机动车驾驶人不得有下列行为：
不按照交通信号灯、标志标线通行，违反规定逆向行驶；
（二）行经没有交通信号灯的道路或者人行横道，不主动避让行人；
（三）违反规定在机动车道内行驶、滞留；
（四）驾驶电动自行车不佩戴安全头盔；
（五）驾驶中手持使用通讯工具、牵引动物；
（六）违反规定载人载物，违反规定加装雨蓬等装置；
（七）在建筑内的共用走道、楼梯间、安全出口处等公共区域停放电动车或者给电动车充电。
-/

/- 非机动车驾驶人在无信号灯处对行人的避让。非机动车驾驶人行经没有交通信号灯的道路或者人行横道，不主动避让行人，属于禁止行为。 -/
def failureToYield (road crossing trafficLights yieldedToPedestrians : Bool) : Bool :=
  (road || crossing) && !trafficLights && !yieldedToPedestrians

theorem failureToYieldProhibited (road trafficLights yieldedToPedestrians : Bool)
    (noLights : trafficLights = false) (noYield : yieldedToPedestrians = false) :
    failureToYield road true trafficLights yieldedToPedestrians = true := by
  simp [failureToYield, noLights, noYield]

example : failureToYield true false false false = true := by decide
example : failureToYield false true false true = false := by decide
example : failureToYield false true true false = false := by decide

/- 原文
第二十五条　物业服务企业、业主委员会应当对物业管理区域内禁止的不文明行为，及时予以劝阻、制止，劝阻、制止无效的，应当及时向有关行政主管部门报告并协助取证。
-/

/- 物业管理区域内的报告与协助取证。物业服务企业、业主委员会劝阻、制止禁止的不文明行为无效时，应当及时报告有关行政主管部门，并协助取证。 -/
def reportAndAssist (inManagedArea prohibitedConduct interventionFailed : Bool) : Bool :=
  inManagedArea && prohibitedConduct && interventionFailed

theorem ineffectiveInterventionRequiresReporting (inManagedArea prohibitedConduct interventionFailed : Bool)
    (area : inManagedArea = true) (prohibited : prohibitedConduct = true)
    (failed : interventionFailed = true) :
    reportAndAssist inManagedArea prohibitedConduct interventionFailed = true := by
  simp [reportAndAssist, area, prohibited, failed]

example : reportAndAssist true true true = true := by decide
example : reportAndAssist true true false = false := by decide

end LocalLaw.«安徽省».«黄山市».«黄山市文明行为促进条例»
