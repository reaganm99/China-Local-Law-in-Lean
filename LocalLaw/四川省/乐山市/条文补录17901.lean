import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第十八条（节选）　加强地质灾害隐患排查，做好泥石流、山体滑坡等地质灾害的防治和抗震设防工作。
制度和政策行动的记录与成效分核
-/
def check_6ddf28d3f5e0_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "地质灾害隐患排查，做好泥石流、山体滑坡等地质灾害的防治和抗震设防工作"⟩
theorem rule_6ddf28d3f5e0_18 (e : Evidence) (f : String → Fact) :
    ((review check_6ddf28d3f5e0_18 e).1 = .recorded ↔
      check_6ddf28d3f5e0_18.verbs ≠ [] ∧ e.scope check_6ddf28d3f5e0_18.context = .yes ∧
      e.sameSubject check_6ddf28d3f5e0_18.subject = .yes ∧
      ∀ v ∈ check_6ddf28d3f5e0_18.verbs, e.measure v check_6ddf28d3f5e0_18.subject = .yes) ∧
    review check_6ddf28d3f5e0_18 {e with outcome := f} = ((review check_6ddf28d3f5e0_18 e).1, f check_6ddf28d3f5e0_18.subject) :=
  ⟨recorded_iff check_6ddf28d3f5e0_18 e, outcome_independent check_6ddf28d3f5e0_18 e f⟩
example : tests check_6ddf28d3f5e0_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第二十八条（节选）　统筹规划峨眉山的文化产业和旅游产业，组织实施文化和旅游资源普查、挖掘、保护和利用工作，提升资源环境品质，完善旅游配套设施和服务功能，促进文化和旅游融合发展。
制度和政策行动的记录与成效分核
-/
def check_6ddf28d3f5e0_28 : Rule :=
  ⟨"统筹规划峨眉山的文化产业和旅游产业，组织实施文化和旅游资源普查、挖掘、保护和利用工作，提升资源环境品质，", ["完善"], "旅游配套设施和服务功能，促进文化和旅游融合发展"⟩
theorem rule_6ddf28d3f5e0_28 (e : Evidence) (f : String → Fact) :
    ((review check_6ddf28d3f5e0_28 e).1 = .recorded ↔
      check_6ddf28d3f5e0_28.verbs ≠ [] ∧ e.scope check_6ddf28d3f5e0_28.context = .yes ∧
      e.sameSubject check_6ddf28d3f5e0_28.subject = .yes ∧
      ∀ v ∈ check_6ddf28d3f5e0_28.verbs, e.measure v check_6ddf28d3f5e0_28.subject = .yes) ∧
    review check_6ddf28d3f5e0_28 {e with outcome := f} = ((review check_6ddf28d3f5e0_28 e).1, f check_6ddf28d3f5e0_28.subject) :=
  ⟨recorded_iff check_6ddf28d3f5e0_28 e, outcome_independent check_6ddf28d3f5e0_28 e f⟩
example : tests check_6ddf28d3f5e0_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
