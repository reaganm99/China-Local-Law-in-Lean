import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文节选
第二十六条（节选）　因城市道路交通存在重大事故隐患，可能致使国家利益或者社会公共利益受到侵害，道路交通安全相关部门未依法履行职责的，由人民检察院依法提起公益诉讼。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_d722b24661b9_26 : Rule :=
  ⟨"因城市道路交通存在重大事故隐患，可能致使国家利益或者社会公共利益受到侵害，道路交通安全相关部门未依法履行职责的", "由人民检察院依法提起公益诉讼", .assignment⟩
theorem rule_d722b24661b9_26 (e : Evidence) :
    applyRule check_d722b24661b9_26 e = result check_d722b24661b9_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d722b24661b9_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d722b24661b9_26.response = .yes :=
  triggered_iff check_d722b24661b9_26 e
example : tests check_d722b24661b9_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
