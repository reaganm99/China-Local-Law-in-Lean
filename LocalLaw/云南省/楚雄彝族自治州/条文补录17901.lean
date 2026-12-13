import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《楚雄彝族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756d8cd00a3dc4
原文节选
第三条（节选）　乡村清洁工作遵循政府主导、基层自治、全民参与、多元投入、因地制宜、统筹推进的原则。
制度和政策行动的记录与成效分核
-/
def check_d0d36481cb91_3 : Rule :=
  ⟨"乡村清洁工作", ["遵循"], "政府主导、基层自治、全民参与、多元投入、因地制宜、统筹推进的原则"⟩
theorem rule_d0d36481cb91_3 (e : Evidence) (f : String → Fact) :
    ((review check_d0d36481cb91_3 e).1 = .recorded ↔
      check_d0d36481cb91_3.verbs ≠ [] ∧ e.scope check_d0d36481cb91_3.context = .yes ∧
      e.sameSubject check_d0d36481cb91_3.subject = .yes ∧
      ∀ v ∈ check_d0d36481cb91_3.verbs, e.measure v check_d0d36481cb91_3.subject = .yes) ∧
    review check_d0d36481cb91_3 {e with outcome := f} = ((review check_d0d36481cb91_3 e).1, f check_d0d36481cb91_3.subject) :=
  ⟨recorded_iff check_d0d36481cb91_3 e, outcome_independent check_d0d36481cb91_3 e f⟩
example : tests check_d0d36481cb91_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
