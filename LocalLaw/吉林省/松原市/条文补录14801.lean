import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第四十四条（节选）　地方性法规明确要求对专门事项作出配套的具体规定的，有关国家机关应当自法规施行之日起一年内作出规定，并向常务委员会备案。
完整前件与应办分支
-/
def check_d308f6e77b95_44 : Rule :=
  ⟨"地方性法规明确要求对专门事项作出配套的具体规定的", "有关国家机关应当自法规施行之日起一年内作出规定，并向常务委员会备案", .duty⟩
theorem rule_d308f6e77b95_44 (e : Evidence) :
    applyRule check_d308f6e77b95_44 e = result check_d308f6e77b95_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d308f6e77b95_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d308f6e77b95_44.response = .yes :=
  triggered_iff check_d308f6e77b95_44 e
example : tests check_d308f6e77b95_44 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
