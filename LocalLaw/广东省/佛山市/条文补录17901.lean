import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文节选
第五条（节选）　本市实行市、区、镇（街）、村四级河长制，各级河长分级分段组织领导本行政区域内河涌的水资源保护、水安全保障、水污染防治、水环境治理、水生态修复、水域岸线管理等工作，促进水环境质量改善。
制度和政策行动的记录与成效分核
-/
def check_a0cb29cc9591_5 : Rule :=
  ⟨"本市", ["实行"], "市、区、镇（街）、村四级河长制，各级河长分级分段组织领导本行政区域内河涌的水资源保护、水安全保障、水污染防治、水环境治理、水生态修复、水域岸线管理等工作，促进水环境质量改善"⟩
theorem rule_a0cb29cc9591_5 (e : Evidence) (f : String → Fact) :
    ((review check_a0cb29cc9591_5 e).1 = .recorded ↔
      check_a0cb29cc9591_5.verbs ≠ [] ∧ e.scope check_a0cb29cc9591_5.context = .yes ∧
      e.sameSubject check_a0cb29cc9591_5.subject = .yes ∧
      ∀ v ∈ check_a0cb29cc9591_5.verbs, e.measure v check_a0cb29cc9591_5.subject = .yes) ∧
    review check_a0cb29cc9591_5 {e with outcome := f} = ((review check_a0cb29cc9591_5 e).1, f check_a0cb29cc9591_5.subject) :=
  ⟨recorded_iff check_a0cb29cc9591_5 e, outcome_independent check_a0cb29cc9591_5 e f⟩
example : tests check_a0cb29cc9591_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
