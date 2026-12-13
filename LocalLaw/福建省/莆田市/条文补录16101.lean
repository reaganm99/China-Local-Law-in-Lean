import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第四十八条（节选）　不文明行为实施人对劝阻者进行侮辱、威胁、推搡或者阻碍执法人员依法执行职务的，由公安机关依法予以处理。
分句明示条件·完整前件与指定办理分支
-/
def check_cbbd90c03a4a_48 : Rule :=
  ⟨"不文明行为实施人对劝阻者进行侮辱、威胁、推搡或者阻碍执法人员依法执行职务的", "由公安机关依法予以处理", .assignment⟩
theorem rule_cbbd90c03a4a_48 (e : Evidence) :
    applyRule check_cbbd90c03a4a_48 e = result check_cbbd90c03a4a_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cbbd90c03a4a_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cbbd90c03a4a_48.response = .yes :=
  triggered_iff check_cbbd90c03a4a_48 e
example : tests check_cbbd90c03a4a_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
