import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第三条（节选）　防洪工作按照流域或者区域实行统一规划、分级实施和流域管理与行政区域管理相结合的制度。
制度实行的事项与前提
-/
def check_0f110ce352aa_3 : Rule :=
  ⟨"防洪工作按照流域或者区域", ["实行"], "统一规划、分级实施和流域管理与行政区域管理相结合的制度"⟩
theorem rule_0f110ce352aa_3 (e : Evidence) (f : String → Fact) :
    ((review check_0f110ce352aa_3 e).1 = .recorded ↔
      check_0f110ce352aa_3.verbs ≠ [] ∧ e.scope check_0f110ce352aa_3.context = .yes ∧
      e.sameSubject check_0f110ce352aa_3.subject = .yes ∧
      ∀ v ∈ check_0f110ce352aa_3.verbs, e.measure v check_0f110ce352aa_3.subject = .yes) ∧
    review check_0f110ce352aa_3 {e with outcome := f} = ((review check_0f110ce352aa_3 e).1, f check_0f110ce352aa_3.subject) :=
  ⟨recorded_iff check_0f110ce352aa_3 e, outcome_independent check_0f110ce352aa_3 e f⟩
example : tests check_0f110ce352aa_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
