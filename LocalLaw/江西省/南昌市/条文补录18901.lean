import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第十七条（节选）　市人民代表大会会议设立秘书处。
专门事项的工作原则与地方行动
-/
def check_04048ecbfdd0_17 : Rule :=
  ⟨"市人民代表大会会议", ["设立"], "秘书处"⟩
theorem rule_04048ecbfdd0_17 (e : Evidence) (f : String → Fact) :
    ((review check_04048ecbfdd0_17 e).1 = .recorded ↔
      check_04048ecbfdd0_17.verbs ≠ [] ∧ e.scope check_04048ecbfdd0_17.context = .yes ∧
      e.sameSubject check_04048ecbfdd0_17.subject = .yes ∧
      ∀ v ∈ check_04048ecbfdd0_17.verbs, e.measure v check_04048ecbfdd0_17.subject = .yes) ∧
    review check_04048ecbfdd0_17 {e with outcome := f} = ((review check_04048ecbfdd0_17 e).1, f check_04048ecbfdd0_17.subject) :=
  ⟨recorded_iff check_04048ecbfdd0_17 e, outcome_independent check_04048ecbfdd0_17 e f⟩
example : tests check_04048ecbfdd0_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
