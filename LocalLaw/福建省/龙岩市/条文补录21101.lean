import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第四十条（节选）　按照保护规划要求，控制历史城区人口密度，通过住房租赁管理和产业优化等措施，优化人口结构。
地方治理明确措施的记录
-/
def check_2a2e8e301f15_40 : Rule :=
  ⟨"按照保护规划要求，控制历史城区人口密度，通过住房租赁管理和产业优化等措施，", ["优化"], "人口结构"⟩
theorem rule_2a2e8e301f15_40 (e : Evidence) (f : String → Fact) :
    ((review check_2a2e8e301f15_40 e).1 = .recorded ↔
      check_2a2e8e301f15_40.verbs ≠ [] ∧ e.scope check_2a2e8e301f15_40.context = .yes ∧
      e.sameSubject check_2a2e8e301f15_40.subject = .yes ∧
      ∀ v ∈ check_2a2e8e301f15_40.verbs, e.measure v check_2a2e8e301f15_40.subject = .yes) ∧
    review check_2a2e8e301f15_40 {e with outcome := f} = ((review check_2a2e8e301f15_40 e).1, f check_2a2e8e301f15_40.subject) :=
  ⟨recorded_iff check_2a2e8e301f15_40 e, outcome_independent check_2a2e8e301f15_40 e f⟩
example : tests check_2a2e8e301f15_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第二十二条（节选）　水土流失区生态文明建设工作实行以党政领导负责制为核心的林长、河长责任制，建立县、乡（镇）、村（社区）三级林长、河长责任体系，突出建、管、防、保并举，构建责任明确、协调有序、监管严格、保护有力、持续发展的生态保护和管理机制，实行水土保持和管理责任审计制度。
地方治理明确措施的记录
-/
def check_02ca895d971c_22 : Rule :=
  ⟨"水土流失区生态文明建设工作实行以党政领导负责制为核心的林长、河长责任制，", ["建立"], "县、乡（镇）、村（社区）三级林长、河长责任体系"⟩
theorem rule_02ca895d971c_22 (e : Evidence) (f : String → Fact) :
    ((review check_02ca895d971c_22 e).1 = .recorded ↔
      check_02ca895d971c_22.verbs ≠ [] ∧ e.scope check_02ca895d971c_22.context = .yes ∧
      e.sameSubject check_02ca895d971c_22.subject = .yes ∧
      ∀ v ∈ check_02ca895d971c_22.verbs, e.measure v check_02ca895d971c_22.subject = .yes) ∧
    review check_02ca895d971c_22 {e with outcome := f} = ((review check_02ca895d971c_22 e).1, f check_02ca895d971c_22.subject) :=
  ⟨recorded_iff check_02ca895d971c_22 e, outcome_independent check_02ca895d971c_22 e f⟩
example : tests check_02ca895d971c_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
