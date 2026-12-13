import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第十八条（节选）　市人民代表大会会议设立秘书处。
专门事项的工作原则与地方行动
-/
def check_f5f90def05f0_18 : Rule :=
  ⟨"市人民代表大会会议", ["设立"], "秘书处"⟩
theorem rule_f5f90def05f0_18 (e : Evidence) (f : String → Fact) :
    ((review check_f5f90def05f0_18 e).1 = .recorded ↔
      check_f5f90def05f0_18.verbs ≠ [] ∧ e.scope check_f5f90def05f0_18.context = .yes ∧
      e.sameSubject check_f5f90def05f0_18.subject = .yes ∧
      ∀ v ∈ check_f5f90def05f0_18.verbs, e.measure v check_f5f90def05f0_18.subject = .yes) ∧
    review check_f5f90def05f0_18 {e with outcome := f} = ((review check_f5f90def05f0_18 e).1, f check_f5f90def05f0_18.subject) :=
  ⟨recorded_iff check_f5f90def05f0_18 e, outcome_independent check_f5f90def05f0_18 e f⟩
example : tests check_f5f90def05f0_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
