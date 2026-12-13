import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第四十三条（节选）　构成犯罪的，由司法机关依法追究责任人的刑事责任。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_01507dc4aa16_43 : Rule :=
  ⟨"构成犯罪的", "由司法机关依法追究责任人的刑事责任", .assignment⟩
theorem rule_01507dc4aa16_43 (e : Evidence) :
    applyRule check_01507dc4aa16_43 e = result check_01507dc4aa16_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_01507dc4aa16_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_01507dc4aa16_43.response = .yes :=
  triggered_iff check_01507dc4aa16_43 e
example : tests check_01507dc4aa16_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第四十五条（节选）　构成犯罪的，由司法机关追究其刑事责任。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_01507dc4aa16_45 : Rule :=
  ⟨"构成犯罪的", "由司法机关追究其刑事责任", .assignment⟩
theorem rule_01507dc4aa16_45 (e : Evidence) :
    applyRule check_01507dc4aa16_45 e = result check_01507dc4aa16_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_01507dc4aa16_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_01507dc4aa16_45.response = .yes :=
  triggered_iff check_01507dc4aa16_45 e
example : tests check_01507dc4aa16_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
