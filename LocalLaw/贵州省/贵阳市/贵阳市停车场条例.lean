import Std

/-!
《贵阳市停车场条例》 · 2022年12月9日通过，2023年3月25日贵州省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774

第17条　在道路停车泊位停放不超过15分钟，或在其他停车场停放不超过30分钟，免收机动车停放服务费。

以停放地点和实际停放时长为输入，时长单位为秒。本模型判定第一、二项的时长免收情形。
-/

namespace LocalLaw.«贵州省».«贵阳市».«停车场»

/- 原文 · 第十七条（全文）
第十七条　有下列情形之一的，免收机动车停放服务费：
（一）在道路停车泊位停放不超过15分钟的；
（二）在道路停车泊位以外的其他停车场停放不超过30分钟的；
（三）执行任务的军车、制式警车、消防车、抢险救灾车，执行紧急服务的救护车、市政设施维护维修车和殡葬车。
超过免费停放时长的，按照实际停放时长计费。
法律、法规对免收机动车停放服务费有其他规定的，从其规定。
-/
def durationExempt (onRoad : Bool) (seconds : Nat) : Prop :=
  seconds ≤ (if onRoad then 900 else 1800)

theorem over_fifteen_iff (onRoad : Bool) (seconds : Nat)
    (longer : 900 < seconds) (within : seconds ≤ 1800) :
    durationExempt onRoad seconds ↔ onRoad = false := by
  cases onRoad <;> simp [durationExempt, longer, within]

example : durationExempt true 900 := by unfold durationExempt; decide
example : ¬ durationExempt true 901 := by unfold durationExempt; decide
example : durationExempt false 1800 := by unfold durationExempt; decide
example : ¬ durationExempt false 1801 := by unfold durationExempt; decide

end LocalLaw.«贵州省».«贵阳市».«停车场»
