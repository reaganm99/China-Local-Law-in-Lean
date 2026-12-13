import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第四十九条（节选）　违反本条例规定，企业事业单位和其他生产经营者有下列违法行为之一，受到罚款处罚，被责令停止或者改正违法行为，拒不停止或者改正违法行为的，依法作出处罚决定的行政机关可以自责令停止或者改正违法行为之日起的次日，按照原处罚数额按日连续处罚。
按条内指引核对完整前件与可选分支
-/
def check_63b72d68c5c6_49 : Rule :=
  ⟨"违反本条例规定，企业事业单位和其他生产经营者有下列违法行为之一，受到罚款处罚，被责令停止或者改正违法行为，拒不停止或者改正违法行为的", "依法作出处罚决定的行政机关可以自责令停止或者改正违法行为之日起的次日，按照原处罚数额按日连续处罚", .option⟩
theorem rule_63b72d68c5c6_49 (e : Evidence) :
    applyRule check_63b72d68c5c6_49 e = result check_63b72d68c5c6_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_63b72d68c5c6_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_63b72d68c5c6_49.response = .yes :=
  triggered_iff check_63b72d68c5c6_49 e
example : tests check_63b72d68c5c6_49 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
