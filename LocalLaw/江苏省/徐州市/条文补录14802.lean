import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第二十五条（节选）　房屋使用安全责任人发现房屋蚁害的，应当及时向白蚁防治管理机构报治。
完整前件与应办分支
-/
def check_63d14417e4a3_25 : Rule :=
  ⟨"房屋使用安全责任人发现房屋蚁害的", "应当及时向白蚁防治管理机构报治", .duty⟩
theorem rule_63d14417e4a3_25 (e : Evidence) :
    applyRule check_63d14417e4a3_25 e = result check_63d14417e4a3_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_63d14417e4a3_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_63d14417e4a3_25.response = .yes :=
  triggered_iff check_63d14417e4a3_25 e
example : tests check_63d14417e4a3_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
