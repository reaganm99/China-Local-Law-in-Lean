import Std

/- 《本溪市绿色矿山建设条例》
本溪市人民代表大会常务委员会 · 索引公布日 2021-04-12，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c52effba07fa
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市绿色矿山建设条例»

/- 原文
第一条　为了促进矿业经济绿色发展，提高矿产资源利用效率，实施绿色矿山建设。根据《中华人民共和国矿产资源法》、《辽宁省地质环境保护条例》、《辽宁省矿山综合治理条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。列举绿色发展的三个目的 -/
inductive PolicyGoal where
  | greenGrowth | resourceEfficiency | greenMineConstruction | priceControl

def statedGoal : PolicyGoal → Bool
  | .greenGrowth | .resourceEfficiency | .greenMineConstruction => true
  | .priceControl => false
theorem efficiency_is_stated_goal : statedGoal .resourceEfficiency = true := rfl
example : statedGoal .greenGrowth = true := by decide
example : statedGoal .priceControl = false := by decide

/- 原文
第二条　绿色矿山建设，应坚持生态优先、协调发展，示范先行、逐步达标，矿业经济与矿山环境共同发展原则。
-/

/- 建设原则。选取示范先行与逐步达标两项 -/
def stagedCompliance (demonstrationFirst gradualCompliance : Bool) : Bool :=
  demonstrationFirst && gradualCompliance
theorem demonstration_alone_insufficient : stagedCompliance true false = false := rfl
example : stagedCompliance true true = true := by decide
example : stagedCompliance true false = false := by decide

/- 原文
第十一条　采矿权人在矿产资源开发时，按照绿色开发、节约集约、技术创新的要求，应当选择国家鼓励、支持和推广的自动化、信息化和智能化开采技术和工艺，提高生产装备和现代化管理水平。
-/

/- 开发技术选择。采矿权人开发时适用技术选择要求 -/
def owesTechnologySelection (miningRightHolder developingResources : Bool) : Bool :=
  miningRightHolder && developingResources
theorem selection_applies_during_development : owesTechnologySelection true true = true := rfl
example : owesTechnologySelection true true = true := by decide
example : owesTechnologySelection true false = false := by decide

/- 原文
第十八条　矿山地质环境保护，坚持预防为主、防治结合，谁开发谁保护、谁破坏谁治理、谁投资谁受益的原则。
-/

/- 开发者的保护责任。保护责任随开发行为归于开发者 -/
def protectionAndRestorationDuties (performedDevelopment causedDamage : Bool) : Bool × Bool :=
  (performedDevelopment, causedDamage)
theorem developer_owes_protection : protectionAndRestorationDuties true false = (true, false) := rfl
example : protectionAndRestorationDuties true false = (true, false) := by decide
example : protectionAndRestorationDuties false true = (false, true) := by decide

/- 原文
第三十条　绿色矿山企业应主动接受社会监督，建立重大环境、健康、安全和社会风险事件投诉回应机制，及时受理并回应所在地民众、社会团体和其他利益相关者的诉求，树立良好企业形象。
-/

/- 投诉受理与回应。企业应及时受理并回应诉求 -/
def timelyComplaintHandling (acceptedInTime answeredInTime : Bool) : Bool :=
  acceptedInTime && answeredInTime
theorem acceptance_without_response_insufficient : timelyComplaintHandling true false = false := rfl
example : timelyComplaintHandling true true = true := by decide
example : timelyComplaintHandling true false = false := by decide

/- 原文
第三十二条　违反本条例规定，对于未按照规定提取、使用矿山地质环境治理修复基金及未按照矿山地质环境保护与土地复垦方案完成修复治理任务的采矿权人，应当列入矿业权人异常名录，责令其限期整改。
-/

/- 并存违规的处理。同时取得基金不合规与修复治理任务未完成的事实时列入异常名录并责令限期整改 -/
def measuresForJointFailures (fundNoncompliant restorationIncomplete : Bool) : Option (Bool × Bool) :=
  if fundNoncompliant && restorationIncomplete then some (true, true) else none
theorem joint_failures_trigger_both_actions : measuresForJointFailures true true = some (true, true) := rfl
example : measuresForJointFailures true true = some (true, true) := by decide
example : measuresForJointFailures false false = none := by decide

/- 原文
第三十五条　本条例自2021年5月1日起施行。
- 3 -
- 15 -
-/

/- 施行日。用年月日整数比较档案施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def reachedGreenMineStart (yyyymmdd : Nat) : Bool := decide (20210501 ≤ yyyymmdd)
theorem day_before_green_mine_start : reachedGreenMineStart 20210430 = false := by decide
example : reachedGreenMineStart 20210501 = true := by decide
example : reachedGreenMineStart 20210430 = false := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市绿色矿山建设条例»
