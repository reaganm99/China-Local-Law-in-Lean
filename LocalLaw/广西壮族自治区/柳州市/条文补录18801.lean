import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文节选
第二十二条（节选）　前款规定以外的城市绿地，由城市绿化行政主管部门指定或者委托管理养护责任人。
事项与原文指定办理方
-/
def check_ee089d6b8452_22 : Rule :=
  ⟨"前款规定以外的城市绿地，", "由城市绿化行政主管部门指定或者委托管理养护责任人", .assignment⟩
theorem rule_ee089d6b8452_22 (e : Evidence) :
    applyRule check_ee089d6b8452_22 e = result check_ee089d6b8452_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ee089d6b8452_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ee089d6b8452_22.response = .yes :=
  triggered_iff check_ee089d6b8452_22 e
example : tests check_ee089d6b8452_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
