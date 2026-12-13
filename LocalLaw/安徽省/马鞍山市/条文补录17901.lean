import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第四十五条（节选）　境内外市场主体参与本市养老服务设施建设运营、政府购买养老服务等，实行公平竞争、同等待遇。
制度和政策行动的记录与成效分核
-/
def check_9fdd23174186_45 : Rule :=
  ⟨"境内外市场主体参与本市养老服务设施建设运营、政府购买养老服务等，", ["实行"], "公平竞争、同等待遇"⟩
theorem rule_9fdd23174186_45 (e : Evidence) (f : String → Fact) :
    ((review check_9fdd23174186_45 e).1 = .recorded ↔
      check_9fdd23174186_45.verbs ≠ [] ∧ e.scope check_9fdd23174186_45.context = .yes ∧
      e.sameSubject check_9fdd23174186_45.subject = .yes ∧
      ∀ v ∈ check_9fdd23174186_45.verbs, e.measure v check_9fdd23174186_45.subject = .yes) ∧
    review check_9fdd23174186_45 {e with outcome := f} = ((review check_9fdd23174186_45 e).1, f check_9fdd23174186_45.subject) :=
  ⟨recorded_iff check_9fdd23174186_45 e, outcome_independent check_9fdd23174186_45 e f⟩
example : tests check_9fdd23174186_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
