import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第七十条（节选）　市人民代表大会及其常务委员会制定的地方性法规与省人民代表大会及其常务委员会新制定的地方性法规不一致时，适用省人民代表大会及其常务委员会新制定的地方性法规。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_8197d3d17f94_70 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规与省人民代表大会及其常务委员会新制定的地方性法规不一致时", "适用省人民代表大会及其常务委员会新制定的地方性法规", .referral⟩
theorem rule_8197d3d17f94_70 (e : Evidence) :
    applyRule check_8197d3d17f94_70 e = result check_8197d3d17f94_70.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8197d3d17f94_70.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8197d3d17f94_70.response = .yes :=
  triggered_iff check_8197d3d17f94_70 e
example : tests check_8197d3d17f94_70 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
