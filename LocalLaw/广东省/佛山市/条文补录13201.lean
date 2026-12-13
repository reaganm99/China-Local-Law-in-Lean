import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第四十五条（节选）　非国有历史建筑需要依法征收的，市、区人民政府应当依法给予所有权人不低于房屋征收决定公告之日征收地块内类似房屋市场价格的百分之一百二十的补偿。
完整前件与应办分支
-/
def check_998ca2410280_45 : Rule :=
  ⟨"非国有历史建筑需要依法征收的", "市、区人民政府应当依法给予所有权人不低于房屋征收决定公告之日征收地块内类似房屋市场价格的百分之一百二十的补偿", .duty⟩
theorem rule_998ca2410280_45 (e : Evidence) :
    applyRule check_998ca2410280_45 e = result check_998ca2410280_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_998ca2410280_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_998ca2410280_45.response = .yes :=
  triggered_iff check_998ca2410280_45 e
example : tests check_998ca2410280_45 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
