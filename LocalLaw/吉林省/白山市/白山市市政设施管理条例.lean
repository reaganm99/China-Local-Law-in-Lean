import Std

/- 《白山市市政设施管理条例》
白山市人民代表大会常务委员会 · 索引公布日 2018-12-06，施行日 2019-02-01
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
-/

namespace LocalLaw.«吉林省».«白山市».«白山市市政设施管理条例»

/- 原文
第十条　市政设施建设工程的设计和施工，应当严格执行有关技术标准、规范和操作规程，由取得相应资质的单位进行设计和施工，接受市政设施行政主管部门的监督检查。
-/

/- 市政设施建设工程设计和施工的义务。设计、施工应遵循相关标准规范和操作规程，由有相应资质的单位承担，并接受行政主管部门监督检查。 -/
def art10ProjectCompliance (designQualified constructionQualified
    designFollowsRules constructionFollowsRules acceptsInspection : Bool) : Bool :=
  designQualified && constructionQualified && designFollowsRules &&
    constructionFollowsRules && acceptsInspection

theorem art10_design_and_construction (designFollowsRules constructionFollowsRules : Bool) :
    art10ProjectCompliance true true designFollowsRules constructionFollowsRules true =
      (designFollowsRules && constructionFollowsRules) := by
  simp [art10ProjectCompliance]

example : art10ProjectCompliance true true true true true = true := by decide
example : art10ProjectCompliance true false true true true = false := by decide
example : art10ProjectCompliance true true true false true = false := by decide

/- 原文
第二十条　城市道路自十一月一日至翌年四月十五日期间不得挖掘；新建、扩建、改建的城市道路交付使用五年内，大修的城市道路竣工后三年内不得挖掘。
前款规定的情形，因特殊情况需要挖掘的，按有关规定办理，并履行相关义务。
-/

/- 道路禁挖期间及特殊办理条件。以有效日历日期的月日编码表示年度禁挖期，以是否仍在交付使用五年内或大修竣工三年内表示工程禁挖期。落入禁挖期的特殊挖掘须按规定办理并履行相关义务。 -/
def art20AnnualRestriction (monthDay : Nat) : Bool :=
  decide (1101 ≤ monthDay ∨ monthDay ≤ 415)

def art20ExcavationCondition (monthDay : Nat) (withinDeliveryFiveYears withinOverhaulThreeYears
    specialNeed requiredProcedure fulfilledDuties : Bool) : Bool :=
  !(art20AnnualRestriction monthDay || withinDeliveryFiveYears || withinOverhaulThreeYears) ||
    (specialNeed && requiredProcedure && fulfilledDuties)

theorem art20_winter_requires_exception (monthDay : Nat)
    (withinDeliveryFiveYears withinOverhaulThreeYears specialNeed requiredProcedure fulfilledDuties : Bool)
    (season : art20AnnualRestriction monthDay = true) :
    art20ExcavationCondition monthDay withinDeliveryFiveYears withinOverhaulThreeYears
      specialNeed requiredProcedure fulfilledDuties =
      (specialNeed && requiredProcedure && fulfilledDuties) := by
  simp [art20ExcavationCondition, season]

example : art20ExcavationCondition 415 false false true true true = true := by decide
example : art20ExcavationCondition 415 false false true false true = false := by decide
example : art20ExcavationCondition 416 false false false false false = true := by decide
example : art20ExcavationCondition 416 true false false false false = false := by decide

end LocalLaw.«吉林省».«白山市».«白山市市政设施管理条例»
