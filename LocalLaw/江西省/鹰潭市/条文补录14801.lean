import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第二十六条（节选）　鼓励、支持科研机构、高等院校等为制造业数字化提供第三方服务，加强对制造业数字化的技术支撑。
两项措施逐项核对
-/
def check_bc6261e59dc5_26 : Rule :=
  ⟨"", ["鼓励", "支持"], "科研机构、高等院校等为制造业数字化提供第三方服务，加强对制造业数字化的技术支撑"⟩
theorem rule_bc6261e59dc5_26 (e : Evidence) (f : String → Fact) :
    ((review check_bc6261e59dc5_26 e).1 = .recorded ↔
      check_bc6261e59dc5_26.verbs ≠ [] ∧ e.scope check_bc6261e59dc5_26.context = .yes ∧
      e.sameSubject check_bc6261e59dc5_26.subject = .yes ∧
      ∀ v ∈ check_bc6261e59dc5_26.verbs, e.measure v check_bc6261e59dc5_26.subject = .yes) ∧
    review check_bc6261e59dc5_26 {e with outcome := f} = ((review check_bc6261e59dc5_26 e).1, f check_bc6261e59dc5_26.subject) :=
  ⟨recorded_iff check_bc6261e59dc5_26 e, outcome_independent check_bc6261e59dc5_26 e f⟩
example : tests check_bc6261e59dc5_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
