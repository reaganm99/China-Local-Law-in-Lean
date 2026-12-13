import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第四十六条（节选）　鼓励和支持民宿经营者提升创意设计水平，打造民宿旅游品牌。
两项措施逐项核对
-/
def check_0c77b42616b3_46 : Rule :=
  ⟨"", ["鼓励", "支持"], "民宿经营者提升创意设计水平，打造民宿旅游品牌"⟩
theorem rule_0c77b42616b3_46 (e : Evidence) (f : String → Fact) :
    ((review check_0c77b42616b3_46 e).1 = .recorded ↔
      check_0c77b42616b3_46.verbs ≠ [] ∧ e.scope check_0c77b42616b3_46.context = .yes ∧
      e.sameSubject check_0c77b42616b3_46.subject = .yes ∧
      ∀ v ∈ check_0c77b42616b3_46.verbs, e.measure v check_0c77b42616b3_46.subject = .yes) ∧
    review check_0c77b42616b3_46 {e with outcome := f} = ((review check_0c77b42616b3_46 e).1, f check_0c77b42616b3_46.subject) :=
  ⟨recorded_iff check_0c77b42616b3_46 e, outcome_independent check_0c77b42616b3_46 e f⟩
example : tests check_0c77b42616b3_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
