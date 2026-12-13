import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文节选
第三十条（节选）　违反本条例第二十八条第二款规定，威胁、侮辱、殴打或者打击报复劝阻人、举报人，构成违反治安管理行为的，由公安机关依法查处。
分句明示条件·完整前件与指定办理分支
-/
def check_13d2d2e04aa2_30 : Rule :=
  ⟨"违反本条例第二十八条第二款规定，威胁、侮辱、殴打或者打击报复劝阻人、举报人，构成违反治安管理行为的", "由公安机关依法查处", .assignment⟩
theorem rule_13d2d2e04aa2_30 (e : Evidence) :
    applyRule check_13d2d2e04aa2_30 e = result check_13d2d2e04aa2_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_13d2d2e04aa2_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_13d2d2e04aa2_30.response = .yes :=
  triggered_iff check_13d2d2e04aa2_30 e
example : tests check_13d2d2e04aa2_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
