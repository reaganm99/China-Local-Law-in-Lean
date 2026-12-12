import Std

/-!
《南宁市公园条例》 · 2018年7月26日通过，2018年11月28日广西壮族自治区人大常委会批准，2021年7月28日获批修正
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
对照文本 https://gxfjylxh.cn/Htmls/news/202404/141.html

第29条第二款第二、三句　公园内车辆行驶最高时速为十五公里，执行紧急任务的车辆除外。

本规则适用于已在公园内行驶的车辆。最高时速以米每小时计，紧急任务由外部核定。
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«公园»

/- 原文 · 第二十九条（全文）
第二十九条  除以下车辆外，其他车辆未经公园管理机构准许，不得进入公园：
（一）老年人、残疾人的非机动轮椅车，婴儿手推车；
（二）正在执行任务的公安、消防、救护、抢险等特种车辆；
（三）在设有自行车道的公园，未安装动力驱动装置的自行车。
准许进入公园的车辆，应当按照公园管理机构规定的路线行驶，在指定的地点停放。公园内车辆行驶最高时速不得超过十五公里。但执行紧急任务的车辆除外。
-/
def meetsSpeedRule (speedMetersPerHour : Nat) (emergencyDuty : Bool) : Prop :=
  speedMetersPerHour ≤ 15000 ∨ emergencyDuty = true

theorem above_park_limit_iff_emergency (speedMetersPerHour : Nat) (emergencyDuty : Bool)
    (aboveLimit : 15000 < speedMetersPerHour) :
    meetsSpeedRule speedMetersPerHour emergencyDuty ↔ emergencyDuty = true := by
  simp [meetsSpeedRule, Nat.not_le_of_gt aboveLimit]

example : meetsSpeedRule 15000 false := by unfold meetsSpeedRule; decide
example : ¬ meetsSpeedRule 15001 false := by unfold meetsSpeedRule; decide
example : meetsSpeedRule 15001 true := by unfold meetsSpeedRule; decide

end LocalLaw.«广西壮族自治区».«南宁市».«公园»
