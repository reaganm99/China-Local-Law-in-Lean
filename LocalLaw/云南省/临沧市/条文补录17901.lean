import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文节选
第十条（节选）　古茶树保护实行园区界定保护、单株挂牌保护和分类分级保护。
制度和政策行动的记录与成效分核
-/
def check_b9e8f28ef4ae_10 : Rule :=
  ⟨"古茶树保护", ["实行"], "园区界定保护、单株挂牌保护和分类分级保护"⟩
theorem rule_b9e8f28ef4ae_10 (e : Evidence) (f : String → Fact) :
    ((review check_b9e8f28ef4ae_10 e).1 = .recorded ↔
      check_b9e8f28ef4ae_10.verbs ≠ [] ∧ e.scope check_b9e8f28ef4ae_10.context = .yes ∧
      e.sameSubject check_b9e8f28ef4ae_10.subject = .yes ∧
      ∀ v ∈ check_b9e8f28ef4ae_10.verbs, e.measure v check_b9e8f28ef4ae_10.subject = .yes) ∧
    review check_b9e8f28ef4ae_10 {e with outcome := f} = ((review check_b9e8f28ef4ae_10 e).1, f check_b9e8f28ef4ae_10.subject) :=
  ⟨recorded_iff check_b9e8f28ef4ae_10 e, outcome_independent check_b9e8f28ef4ae_10 e f⟩
example : tests check_b9e8f28ef4ae_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
