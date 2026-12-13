import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第三十条（节选）　防汛车辆标志由省防汛指挥机构商同省交通运输行政主管部门制发。
事项与原文指定办理方
-/
def check_0fe6b905fee2_30 : Rule :=
  ⟨"防汛车辆标志", "由省防汛指挥机构商同省交通运输行政主管部门制发", .assignment⟩
theorem rule_0fe6b905fee2_30 (e : Evidence) :
    applyRule check_0fe6b905fee2_30 e = result check_0fe6b905fee2_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0fe6b905fee2_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0fe6b905fee2_30.response = .yes :=
  triggered_iff check_0fe6b905fee2_30 e
example : tests check_0fe6b905fee2_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
