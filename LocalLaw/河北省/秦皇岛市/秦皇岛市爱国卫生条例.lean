import Std

/- 《秦皇岛市爱国卫生条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2024-07-30，施行日 2024-07-30
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市爱国卫生条例»

/- 原文
第十二条　国家机关、社会团体、企业事业单位以及其他组织，应当成立爱国卫生工作组织，建立卫生管理制度，确定责任人员，配备卫生设施，确保室内外环境卫生达到规定标准；组织本单位职工参加爱国卫生活动，开展健康教育，建立工间健身制度，保护和促进职工健康。
各单位门前应当包净化、包绿化、包亮化、包美化、包秩序。
-/

/- 第二款单位门前五包。以五项独立履行事实表示门前责任，五项须同时履行 -/
def frontageDuties (clean green lit beautified orderly : Bool) : Bool :=
  clean && green && lit && beautified && orderly

theorem frontageFailsWithoutOrder (clean green lit beautified : Bool) :
    frontageDuties clean green lit beautified false = false := by
  simp [frontageDuties]

example : frontageDuties true true true true true = true := by decide
example : frontageDuties true true false true true = false := by decide

/- 原文
第十四条　每月的第一个星期五为本市的“卫生与健康行动日”，各单位应当集中开展环境卫生清理和健康教育宣传活动。
-/

/- 行动日的日期触发条件。对已给定的合法公历日期，以月内日序和星期判定各单位集中清理、宣传义务的日期触发 -/
def healthActionDay (dayOfMonth : Nat) (isFriday : Bool) : Bool :=
  isFriday && decide (1 ≤ dayOfMonth ∧ dayOfMonth ≤ 7)

theorem laterFridayOutsideActionDay (dayOfMonth : Nat) (h : 8 ≤ dayOfMonth) :
    healthActionDay dayOfMonth true = false := by
  have beyondFirstWeek : ¬ dayOfMonth ≤ 7 := by omega
  simp [healthActionDay, beyondFirstWeek]

example : healthActionDay 7 true = true := by decide
example : healthActionDay 2 false = false := by decide
example : healthActionDay 8 true = false := by decide

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市爱国卫生条例»
