import Std

/- 《广西壮族自治区森林防火条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2016-07-21
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区森林防火条例»

/- 原文
第四条　森林防火工作实行各级人民政府行政首长负责制。
各级人民政府应当建立健全森林防火工作责任制和绩效考核制度。
县级以上人民政府应当将森林防火基础设施建设纳入国民经济和社会发展规划与年度计划，将森林防火经费列入本级预算。
-/

/- 第四条第三款。县级以上人民政府须同时落实规划、年度计划和本级预算要求。 -/
def article4RequirementsMet (countyOrAbove inDevelopmentPlan inAnnualPlan inBudget : Bool) : Bool :=
  !countyOrAbove || (inDevelopmentPlan && inAnnualPlan && inBudget)

theorem article4_missing_budget (development annual : Bool) :
    article4RequirementsMet true development annual false = false := by
  cases development <;> cases annual <;> decide

example : article4RequirementsMet true true true true = true := by decide
example : article4RequirementsMet true true false true = false := by decide

/- 原文
第八条　森林防火工作涉及两个以上行政区域的，有关地方人民政府应当确定森林防火联防区域，建立联防机制和制度，开展联防工作。
-/

/- 第八条。森林防火工作涉及两个以上行政区域时，有关地方政府须确定联防区域，并建立联防机制和制度、开展联防工作。 -/
def article8RequirementsMet (regions : Nat)
    (areaSet mechanismEstablished systemEstablished workCarriedOut : Bool) : Bool :=
  decide (regions < 2) ||
    (areaSet && mechanismEstablished && systemEstablished && workCarriedOut)

theorem article8_two_regions_require_joint_work :
    article8RequirementsMet 2 true true true false = false := by decide

example : article8RequirementsMet 2 true true true true = true := by decide
example : article8RequirementsMet 3 true false true true = false := by decide
example : article8RequirementsMet 1 false false false false = true := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区森林防火条例»
