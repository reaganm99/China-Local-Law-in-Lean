import Std

/-!
《南昌市电梯安全管理条例》 · 2024年12月30日通过，2025年3月26日江西省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
对照文本 https://www.nc.gov.cn/scgzbz/scjggzhbz/202506/8486a36ccc0547c48d31be49450034c9.shtml

第31条第一款第一句及第二款第二分句　电梯检验、检测应在受理后二十个工作日内完成，经机构负责人批准可延长十个工作日，整改期限不计入。

输入为从受理到完成的工作日数，已依法扣除整改期限。是否经机构负责人批准延长由外部核定。
-/

namespace LocalLaw.«江西省».«南昌市».«电梯安全»

/- 原文 · 第三十一条（全文）
第三十一条　电梯检验、检测机构应当自受理之日起二十个工作日内完成检验、检测；经本机构负责人批准，可以延长十个工作日。检验、检测工作完成后五个工作日内，出具检验、检测报告。
电梯经检验、检测发现问题需要整改的，电梯使用管理人应当按照国家安全技术规范进行整改；整改期限不计入检验、检测期限。
-/
def timelyCompletion (countedWorkdays : Nat) (extensionApproved : Bool) : Prop :=
  countedWorkdays ≤ (if extensionApproved then 30 else 20)

theorem completion_after_twenty_iff_approved (countedWorkdays : Nat)
    (extensionApproved : Bool) (afterBase : 20 < countedWorkdays) (withinExtended : countedWorkdays ≤ 30) :
    timelyCompletion countedWorkdays extensionApproved ↔ extensionApproved = true := by
  cases extensionApproved <;> simp [timelyCompletion, withinExtended] <;> omega

example : timelyCompletion 20 false := by unfold timelyCompletion; decide
example : ¬ timelyCompletion 21 false := by unfold timelyCompletion; decide
example : timelyCompletion 30 true := by unfold timelyCompletion; decide
example : ¬ timelyCompletion 31 true := by unfold timelyCompletion; decide

end LocalLaw.«江西省».«南昌市».«电梯安全»


/- 《南昌市电梯安全管理条例》
南昌市人民代表大会常务委员会 · 索引公布日 2025-04-03，施行日 2025-06-01
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市电梯安全管理条例».Extra35

/- 原文
第三十五条　电梯应急处置服务平台应当汇集电梯运行监测、维护保养、检验、检测、应急处置等数据，实现电梯基础信息查询、应急指挥调度、运行状态监测、数据统计分析、风险预警等功能，并负责下列电梯应急处置工作：
（一）设置96369等专用应急求助电话，并保持二十四小时畅通；
（二）受理电梯困人求助，按照就近就快原则指挥调度应急救援；
（三）对电梯困人故障信息、应急处置和事故情况等进行分析研判；
（四）对发现的电梯使用管理人和维护保养单位违法违规行为，及时处理或者转交有关部门调查处理。
-/

/- 电梯应急平台受理、全天通畅及违法移交职责。平台应设置应急求助电话并保持二十四小时畅通，受理困人求助，及时处理或移送违法行为 -/
def elevatorEmergencyPlatformDuty (elevatorEmergencyPlatform continuousEmergencyLine acceptsEntrapmentRequests timelyEnforcementOrReferral : Bool) : Bool :=
  elevatorEmergencyPlatform && continuousEmergencyLine && acceptsEntrapmentRequests && timelyEnforcementOrReferral

theorem elevatorEmergencyPlatformDutyBoundary :
    elevatorEmergencyPlatformDuty true true true true = true ∧ elevatorEmergencyPlatformDuty true true true false = false := by decide

example : elevatorEmergencyPlatformDuty true true true true = true := by decide
example : elevatorEmergencyPlatformDuty true true true false = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市电梯安全管理条例».Extra35
