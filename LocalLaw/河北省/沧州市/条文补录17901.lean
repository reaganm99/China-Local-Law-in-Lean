import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第三条（节选）　城市绿化实行以人为本、生态优先，统一规划、因地制宜，政府组织、全民参与，专业绿化和社会绿化相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_aa8f62a46f6d_3 : Rule :=
  ⟨"城市绿化", ["实行"], "以人为本、生态优先，统一规划、因地制宜，政府组织、全民参与，专业绿化和社会绿化相结合的原则"⟩
theorem rule_aa8f62a46f6d_3 (e : Evidence) (f : String → Fact) :
    ((review check_aa8f62a46f6d_3 e).1 = .recorded ↔
      check_aa8f62a46f6d_3.verbs ≠ [] ∧ e.scope check_aa8f62a46f6d_3.context = .yes ∧
      e.sameSubject check_aa8f62a46f6d_3.subject = .yes ∧
      ∀ v ∈ check_aa8f62a46f6d_3.verbs, e.measure v check_aa8f62a46f6d_3.subject = .yes) ∧
    review check_aa8f62a46f6d_3 {e with outcome := f} = ((review check_aa8f62a46f6d_3 e).1, f check_aa8f62a46f6d_3.subject) :=
  ⟨recorded_iff check_aa8f62a46f6d_3 e, outcome_independent check_aa8f62a46f6d_3 e f⟩
example : tests check_aa8f62a46f6d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
