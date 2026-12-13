import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第四十三条（节选）　构成治安管理处罚的，由公安机关依法给予处罚；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_f36863c622a0_43 : Rule :=
  ⟨"构成治安管理处罚的", "由公安机关依法给予处罚", .assignment⟩
theorem rule_f36863c622a0_43 (e : Evidence) :
    applyRule check_f36863c622a0_43 e = result check_f36863c622a0_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f36863c622a0_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f36863c622a0_43.response = .yes :=
  triggered_iff check_f36863c622a0_43 e
example : tests check_f36863c622a0_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第四十四条（节选）　构成治安管理处罚的，由公安机关依法给予处罚；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_f36863c622a0_44 : Rule :=
  ⟨"构成治安管理处罚的", "由公安机关依法给予处罚", .assignment⟩
theorem rule_f36863c622a0_44 (e : Evidence) :
    applyRule check_f36863c622a0_44 e = result check_f36863c622a0_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f36863c622a0_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f36863c622a0_44.response = .yes :=
  triggered_iff check_f36863c622a0_44 e
example : tests check_f36863c622a0_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
