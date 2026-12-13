import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第四十四条（节选）　市国民经济和社会发展计划、市本级预算经市人民代表大会批准后，在执行过程中必须作部分调整的，市人民政府应当将调整方案提请市人民代表大会常务委员会会议审查和批准。
按条内指引核对完整前件与应办分支
-/
def check_d46332588422_44 : Rule :=
  ⟨"市国民经济和社会发展计划、市本级预算经市人民代表大会批准后，在执行过程中必须作部分调整的", "市人民政府应当将调整方案提请市人民代表大会常务委员会会议审查和批准", .duty⟩
theorem rule_d46332588422_44 (e : Evidence) :
    applyRule check_d46332588422_44 e = result check_d46332588422_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d46332588422_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d46332588422_44.response = .yes :=
  triggered_iff check_d46332588422_44 e
example : tests check_d46332588422_44 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
