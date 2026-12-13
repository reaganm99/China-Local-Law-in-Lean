import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第四条（节选）　居家养老服务坚持政府主导、家庭尽责、社会参与、市场运作和保障基本、适度普惠、就近便利、科技支撑的原则。
制度和政策行动的记录与成效分核
-/
def check_85b183fcd6e9_4 : Rule :=
  ⟨"居家养老服务", ["坚持"], "政府主导、家庭尽责、社会参与、市场运作和保障基本、适度普惠、就近便利、科技支撑的原则"⟩
theorem rule_85b183fcd6e9_4 (e : Evidence) (f : String → Fact) :
    ((review check_85b183fcd6e9_4 e).1 = .recorded ↔
      check_85b183fcd6e9_4.verbs ≠ [] ∧ e.scope check_85b183fcd6e9_4.context = .yes ∧
      e.sameSubject check_85b183fcd6e9_4.subject = .yes ∧
      ∀ v ∈ check_85b183fcd6e9_4.verbs, e.measure v check_85b183fcd6e9_4.subject = .yes) ∧
    review check_85b183fcd6e9_4 {e with outcome := f} = ((review check_85b183fcd6e9_4 e).1, f check_85b183fcd6e9_4.subject) :=
  ⟨recorded_iff check_85b183fcd6e9_4 e, outcome_independent check_85b183fcd6e9_4 e f⟩
example : tests check_85b183fcd6e9_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
