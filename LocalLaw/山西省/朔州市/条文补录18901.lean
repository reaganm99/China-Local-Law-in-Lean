import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第二十三条（节选）　市人民代表大会会议设立秘书处。
专门事项的工作原则与地方行动
-/
def check_6dfd6f3d15ff_23 : Rule :=
  ⟨"市人民代表大会会议", ["设立"], "秘书处"⟩
theorem rule_6dfd6f3d15ff_23 (e : Evidence) (f : String → Fact) :
    ((review check_6dfd6f3d15ff_23 e).1 = .recorded ↔
      check_6dfd6f3d15ff_23.verbs ≠ [] ∧ e.scope check_6dfd6f3d15ff_23.context = .yes ∧
      e.sameSubject check_6dfd6f3d15ff_23.subject = .yes ∧
      ∀ v ∈ check_6dfd6f3d15ff_23.verbs, e.measure v check_6dfd6f3d15ff_23.subject = .yes) ∧
    review check_6dfd6f3d15ff_23 {e with outcome := f} = ((review check_6dfd6f3d15ff_23 e).1, f check_6dfd6f3d15ff_23.subject) :=
  ⟨recorded_iff check_6dfd6f3d15ff_23 e, outcome_independent check_6dfd6f3d15ff_23 e f⟩
example : tests check_6dfd6f3d15ff_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
