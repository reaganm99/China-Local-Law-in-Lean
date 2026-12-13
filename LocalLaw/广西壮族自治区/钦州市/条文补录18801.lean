import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文节选
第十三条（节选）　在地表水饮用水水源二级保护区已建成的排放污染物的建设项目和设施，由县级以上人民政府责令拆除或者关闭。
事项与原文指定办理方
-/
def check_6f5d7de4f754_13 : Rule :=
  ⟨"在地表水饮用水水源二级保护区已建成的排放污染物的建设项目和设施，", "由县级以上人民政府责令拆除或者关闭", .assignment⟩
theorem rule_6f5d7de4f754_13 (e : Evidence) :
    applyRule check_6f5d7de4f754_13 e = result check_6f5d7de4f754_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6f5d7de4f754_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6f5d7de4f754_13.response = .yes :=
  triggered_iff check_6f5d7de4f754_13 e
example : tests check_6f5d7de4f754_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
