import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第四十条（节选）　交通建设工程施工实行工地临时试验室制度，加强施工过程中的自检工作。
制度实行的事项与前提
-/
def check_847767d81c15_40 : Rule :=
  ⟨"交通建设工程施工", ["实行"], "工地临时试验室制度"⟩
theorem rule_847767d81c15_40 (e : Evidence) (f : String → Fact) :
    ((review check_847767d81c15_40 e).1 = .recorded ↔
      check_847767d81c15_40.verbs ≠ [] ∧ e.scope check_847767d81c15_40.context = .yes ∧
      e.sameSubject check_847767d81c15_40.subject = .yes ∧
      ∀ v ∈ check_847767d81c15_40.verbs, e.measure v check_847767d81c15_40.subject = .yes) ∧
    review check_847767d81c15_40 {e with outcome := f} = ((review check_847767d81c15_40 e).1, f check_847767d81c15_40.subject) :=
  ⟨recorded_iff check_847767d81c15_40 e, outcome_independent check_847767d81c15_40 e f⟩
example : tests check_847767d81c15_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
