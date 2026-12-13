import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
原文节选
第十九条（节选）　鼓励用人单位给予女职工除本条例规定之外的劳动保护。
工作措施与目标分列核对
-/
def check_5fdd8cd342ff_19 : Rule :=
  ⟨"", ["鼓励"], "用人单位给予女职工除本条例规定之外的劳动保护"⟩
theorem rule_5fdd8cd342ff_19 (e : Evidence) (f : String → Fact) :
    ((review check_5fdd8cd342ff_19 e).1 = .recorded ↔
      check_5fdd8cd342ff_19.verbs ≠ [] ∧ e.scope check_5fdd8cd342ff_19.context = .yes ∧
      e.sameSubject check_5fdd8cd342ff_19.subject = .yes ∧
      ∀ v ∈ check_5fdd8cd342ff_19.verbs, e.measure v check_5fdd8cd342ff_19.subject = .yes) ∧
    review check_5fdd8cd342ff_19 {e with outcome := f} = ((review check_5fdd8cd342ff_19 e).1, f check_5fdd8cd342ff_19.subject) :=
  ⟨recorded_iff check_5fdd8cd342ff_19 e, outcome_independent check_5fdd8cd342ff_19 e f⟩
example : tests check_5fdd8cd342ff_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
