import Std

/- 《内江市甜城湖保护条例》
内江市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d
-/

namespace LocalLaw.«四川省».«内江市».«内江市甜城湖保护条例»

/- 原文
第九条　甜城湖保护的规划与建设坚持绿色发展理念，与内江市国土空间规划以及沱江流域综合规划和四川省沱江干流岸线保护与利用规划相协调。
-/

/- 甜城湖保护规划与建设的规划协调。同时核对市国土空间规划、沱江流域综合规划和四川省沱江干流岸线保护与利用规划。 -/
def article9PlansAligned (citySpatial basinComprehensive provincialShoreline : Bool) : Bool :=
  citySpatial && basinComprehensive && provincialShoreline

theorem article9_requires_shoreline_plan_alignment :
    article9PlansAligned true true false = false := rfl

example : article9PlansAligned true true true = true := rfl
example : article9PlansAligned true false true = false := rfl

/- 原文
第二十一条　甜城湖保护范围内依法严格控制排放水污染物。
-/

/- 水污染物排放严格控制的空间适用范围。排放事件发生在甜城湖保护范围内且排放对象为水污染物时，触发本条规定的依法严格控制。 -/
def article21StrictControlApplies (withinProtectedArea dischargesWaterPollutants : Bool) : Bool :=
  withinProtectedArea && dischargesWaterPollutants

theorem article21_control_requires_protected_area (dischargesWaterPollutants : Bool) :
    article21StrictControlApplies false dischargesWaterPollutants = false := rfl

example : article21StrictControlApplies true true = true := rfl
example : article21StrictControlApplies true false = false := rfl

/- 原文
第二十五条　甜城湖保护范围内有害生物防控提倡使用生物防治、物理防治和先进实用技术，严控农药使用。
-/

/- 严控农药使用的适用范围。仅翻译严控要求的触发范围。甜城湖保护范围内的有害生物防控涉及农药使用时，适用本条的严控要求。严控的落实情况及其他要求另核。 -/
def lakeControlDutyApplies (insideLakeArea pestControlMatter pesticideUse : Bool) : Bool :=
  insideLakeArea && pestControlMatter && pesticideUse

theorem lakeControlScope (inside matter : Bool) :
    lakeControlDutyApplies inside matter true = true ↔ inside = true ∧ matter = true := by
  cases inside <;> cases matter <;> decide

example : lakeControlDutyApplies true true true = true := rfl
example : lakeControlDutyApplies false true true = false := rfl
example : lakeControlDutyApplies true false true = false := rfl

end LocalLaw.«四川省».«内江市».«内江市甜城湖保护条例»
