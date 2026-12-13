import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第四十六条（节选）　入住符合规定条件的医养结合机构的老年人，患有疾病需要住院治疗的，可以在医养结合机构内部实施治疗，其治疗费用纳入医保支付范围。
条件或办理时点对应的完整前件与可选分支
-/
def check_fa42ff21b7f9_46 : Rule :=
  ⟨"入住符合规定条件的医养结合机构的老年人，患有疾病需要住院治疗的", "可以在医养结合机构内部实施治疗，其治疗费用纳入医保支付范围", .option⟩
theorem rule_fa42ff21b7f9_46 (e : Evidence) :
    applyRule check_fa42ff21b7f9_46 e = result check_fa42ff21b7f9_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fa42ff21b7f9_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fa42ff21b7f9_46.response = .yes :=
  triggered_iff check_fa42ff21b7f9_46 e
example : tests check_fa42ff21b7f9_46 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《连云港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
原文节选
第十三条（节选）　农贸市场改建、扩建时，确需为场内经营者设置临时农贸市场的，由县（区）农贸市场管理协调机制确定。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_066b49700ce5_13 : Rule :=
  ⟨"农贸市场改建、扩建时，确需为场内经营者设置临时农贸市场的", "由县（区）农贸市场管理协调机制确定", .assignment⟩
theorem rule_066b49700ce5_13 (e : Evidence) :
    applyRule check_066b49700ce5_13 e = result check_066b49700ce5_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_066b49700ce5_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_066b49700ce5_13.response = .yes :=
  triggered_iff check_066b49700ce5_13 e
example : tests check_066b49700ce5_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
