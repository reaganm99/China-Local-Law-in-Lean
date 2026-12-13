import Std

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
按索引 2024-07-30 公布版本，2024-07-30 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«河北省».«秦皇岛市».«草案征求意见»

/- 原文 · 第四十五条
第四十五条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改说明等在秦皇岛人大网站或者《秦皇岛日报》上向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«河北省».«秦皇岛市».«草案征求意见»


/- 《秦皇岛市制定地方性法规条例》
秦皇岛市人民代表大会 · 索引公布日 2024-07-30，施行日 2024-07-30
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市制定地方性法规条例».Extra8

/- 原文
第八条　常务委员会每届任期的第一年编制本届立法规划；每年的第四季度拟订下一年度的立法计划。
-/

/- 常委会立法工作时间。每届任期第一年编制本届规划，每年第四季度拟订下一年度计划。 -/
def legislativePlanningSchedule (termYear quarter : Nat) : Bool × Bool :=
  (termYear == 1, quarter == 4)

theorem firstYearFourthQuarterSchedulesBoth :
    legislativePlanningSchedule 1 4 = (true, true) := by decide

example : legislativePlanningSchedule 1 3 = (true, false) := by decide
example : legislativePlanningSchedule 2 4 = (false, true) := by decide
example : legislativePlanningSchedule 2 3 = (false, false) := by decide

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市制定地方性法规条例».Extra8
