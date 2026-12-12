import Std

/- 《青海省人民代表大会常务委员会讨论决定重大事项的规定》
青海省人民代表大会常务委员会 · 索引公布日 2017-09-27，施行日 2017-09-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128930bd749a4
-/

namespace LocalLaw.«青海省».«本级».«青海省人民代表大会常务委员会讨论决定重大事项的规定»

/- 原文
第六条　拟提请省人大常委会讨论、决定的重大事项，一般应当在每年十一月底前提出议题，经主任会议讨论通过后，列入常务委员会下一年度工作计划。重大事项议题需要临时调整的，由常务委员会主任会议决定。
-/

/- 年度工作计划。普通年度安排以十一月底前提出议题并经主任会议通过为条件。 -/
def ordinaryPlanEntry (proposedByNovemberEnd approved : Bool) : Bool :=
  proposedByNovemberEnd && approved

theorem ordinary_plan_requires_approval (timely : Bool) :
    ordinaryPlanEntry timely false = false := by
  cases timely <;> rfl

example : ordinaryPlanEntry true true = true := rfl
example : ordinaryPlanEntry false true = false := rfl

/- 原文
第十条　省人大常委会关于重大事项的决议、决定，有关国家机关应认真执行，并在决议、决定规定的时限内或者决议、决定生效后的两个月内，向常委会报告执行情况。
省人大常委会审议关于重大事项的报告不需要作决议、决定的，常委会办事机构应当将审议意见转送报告机关。报告机关应当按照省人大常委会的要求及时报告办理情况。
-/

/- 执行情况报告期限。仅核对向常委会报告执行情况这一分句。原文两种时限按“或者”分列，是否符合规定时限和是否在生效后两个月内均由外部按实际日期核定，不预设优先顺序。 -/
def reportTimely (submitted withinSpecified withinTwoMonths : Bool) : Bool :=
  submitted && (withinSpecified || withinTwoMonths)

theorem report_time_alternatives (sent specified twoMonths : Bool) :
    reportTimely sent specified twoMonths = true ↔
      sent = true ∧ (specified = true ∨ twoMonths = true) := by
  simp [reportTimely]

example : reportTimely true true false = true := rfl
example : reportTimely true false true = true := rfl
example : reportTimely true false false = false := rfl
example : reportTimely false true true = false := rfl

end LocalLaw.«青海省».«本级».«青海省人民代表大会常务委员会讨论决定重大事项的规定»
