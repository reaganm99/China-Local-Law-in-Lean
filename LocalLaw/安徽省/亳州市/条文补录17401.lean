import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文节选
第二十八条（节选）　公安机关交通管理部门对行为人违反道路交通秩序违法行为实施行政处罚时，应当坚持教育为主，处罚与教育相结合。
条件或办理时点对应的完整前件与应办分支
-/
def check_cec91aac5cfd_28 : Rule :=
  ⟨"公安机关交通管理部门对行为人违反道路交通秩序违法行为实施行政处罚时", "应当坚持教育为主，处罚与教育相结合", .duty⟩
theorem rule_cec91aac5cfd_28 (e : Evidence) :
    applyRule check_cec91aac5cfd_28 e = result check_cec91aac5cfd_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cec91aac5cfd_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cec91aac5cfd_28.response = .yes :=
  triggered_iff check_cec91aac5cfd_28 e
example : tests check_cec91aac5cfd_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
