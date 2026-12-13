import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第三十七条（节选）　国民经济和社会发展计划、财政预算经代表大会批准后，在执行过程中必须作部分调整的，市人民政府应当将调整方案提请常务委员会审查、批准。
按条内指引核对完整前件与应办分支
-/
def check_7984eee300de_37 : Rule :=
  ⟨"国民经济和社会发展计划、财政预算经代表大会批准后，在执行过程中必须作部分调整的", "市人民政府应当将调整方案提请常务委员会审查、批准", .duty⟩
theorem rule_7984eee300de_37 (e : Evidence) :
    applyRule check_7984eee300de_37 e = result check_7984eee300de_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7984eee300de_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7984eee300de_37.response = .yes :=
  triggered_iff check_7984eee300de_37 e
example : tests check_7984eee300de_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
