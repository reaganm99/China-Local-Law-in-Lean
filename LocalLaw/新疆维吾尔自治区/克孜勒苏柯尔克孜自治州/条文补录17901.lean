import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd7d03c602904
原文节选
第五条（节选）　阿图什无花果实行产地保护，保障种植面积，推行产地标记管理，建立无花果果园登记制度。
制度和政策行动的记录与成效分核
-/
def check_db9752601df9_5 : Rule :=
  ⟨"阿图什无花果", ["实行"], "产地保护，保障种植面积，推行产地标记管理，建立无花果果园登记制度"⟩
theorem rule_db9752601df9_5 (e : Evidence) (f : String → Fact) :
    ((review check_db9752601df9_5 e).1 = .recorded ↔
      check_db9752601df9_5.verbs ≠ [] ∧ e.scope check_db9752601df9_5.context = .yes ∧
      e.sameSubject check_db9752601df9_5.subject = .yes ∧
      ∀ v ∈ check_db9752601df9_5.verbs, e.measure v check_db9752601df9_5.subject = .yes) ∧
    review check_db9752601df9_5 {e with outcome := f} = ((review check_db9752601df9_5 e).1, f check_db9752601df9_5.subject) :=
  ⟨recorded_iff check_db9752601df9_5 e, outcome_independent check_db9752601df9_5 e f⟩
example : tests check_db9752601df9_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
