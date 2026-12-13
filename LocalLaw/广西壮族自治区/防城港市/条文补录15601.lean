import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《防城港市海域污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a254bfeb05ddf
原文节选
第八条（节选）　鼓励、支持从事水产养殖的单位和个人采取绿色健康养殖方式，使用新型环保材料，减少养殖垃圾产生。
同一事项的两项地方行动记录
-/
def check_0afc9aad1b2a_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "从事水产养殖的单位和个人采取绿色健康养殖方式，使用新型环保材料，减少养殖垃圾产生"⟩
theorem rule_0afc9aad1b2a_8 (e : Evidence) (f : String → Fact) :
    ((review check_0afc9aad1b2a_8 e).1 = .recorded ↔
      check_0afc9aad1b2a_8.verbs ≠ [] ∧ e.scope check_0afc9aad1b2a_8.context = .yes ∧
      e.sameSubject check_0afc9aad1b2a_8.subject = .yes ∧
      ∀ v ∈ check_0afc9aad1b2a_8.verbs, e.measure v check_0afc9aad1b2a_8.subject = .yes) ∧
    review check_0afc9aad1b2a_8 {e with outcome := f} = ((review check_0afc9aad1b2a_8 e).1, f check_0afc9aad1b2a_8.subject) :=
  ⟨recorded_iff check_0afc9aad1b2a_8 e, outcome_independent check_0afc9aad1b2a_8 e f⟩
example : tests check_0afc9aad1b2a_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文节选
第七条（节选）　建立完善防城江流域市、区、乡（镇、街道）、村（社区）四级河长体系，分级分段组织实施水资源管理、水域岸线管护、水污染防治、水环境治理、水生态修复、执法监管等水环境保护工作。
地方行动与政策成效分开记录
-/
def check_dd01acd33b9b_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "完善防城江流域市、区、乡（镇、街道）、村（社区）四级河长体系，分级分段组织实施水资源管理、水域岸线管护、水污染防治、水环境治理、水生态修复、执法监管等水环境保护工作"⟩
theorem rule_dd01acd33b9b_7 (e : Evidence) (f : String → Fact) :
    ((review check_dd01acd33b9b_7 e).1 = .recorded ↔
      check_dd01acd33b9b_7.verbs ≠ [] ∧ e.scope check_dd01acd33b9b_7.context = .yes ∧
      e.sameSubject check_dd01acd33b9b_7.subject = .yes ∧
      ∀ v ∈ check_dd01acd33b9b_7.verbs, e.measure v check_dd01acd33b9b_7.subject = .yes) ∧
    review check_dd01acd33b9b_7 {e with outcome := f} = ((review check_dd01acd33b9b_7 e).1, f check_dd01acd33b9b_7.subject) :=
  ⟨recorded_iff check_dd01acd33b9b_7 e, outcome_independent check_dd01acd33b9b_7 e f⟩
example : tests check_dd01acd33b9b_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
