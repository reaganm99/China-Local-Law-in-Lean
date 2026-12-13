import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第二十五条（节选）　市、县（区）人民代表大会常务委员会通过听取专项工作报告、开展执法检查等方式，加强对本行政区域内文明行为促进工作的监督。
地方治理明确措施的记录
-/
def check_16a035487d98_25 : Rule :=
  ⟨"市、县（区）人民代表大会常务委员会通过听取专项工作报告、开展执法检查等方式，", ["加强"], "对本行政区域内文明行为促进工作的监督"⟩
theorem rule_16a035487d98_25 (e : Evidence) (f : String → Fact) :
    ((review check_16a035487d98_25 e).1 = .recorded ↔
      check_16a035487d98_25.verbs ≠ [] ∧ e.scope check_16a035487d98_25.context = .yes ∧
      e.sameSubject check_16a035487d98_25.subject = .yes ∧
      ∀ v ∈ check_16a035487d98_25.verbs, e.measure v check_16a035487d98_25.subject = .yes) ∧
    review check_16a035487d98_25 {e with outcome := f} = ((review check_16a035487d98_25 e).1, f check_16a035487d98_25.subject) :=
  ⟨recorded_iff check_16a035487d98_25 e, outcome_independent check_16a035487d98_25 e f⟩
example : tests check_16a035487d98_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
