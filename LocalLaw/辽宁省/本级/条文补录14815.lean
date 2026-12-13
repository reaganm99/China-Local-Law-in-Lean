import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文节选
第六条（节选）　鼓励、支持社会力量依法建立法律援助基金，接受社会捐助。
两项措施逐项核对
-/
def check_0d78b7c20544_6 : Rule :=
  ⟨"", ["鼓励", "支持"], "社会力量依法建立法律援助基金，接受社会捐助"⟩
theorem rule_0d78b7c20544_6 (e : Evidence) (f : String → Fact) :
    ((review check_0d78b7c20544_6 e).1 = .recorded ↔
      check_0d78b7c20544_6.verbs ≠ [] ∧ e.scope check_0d78b7c20544_6.context = .yes ∧
      e.sameSubject check_0d78b7c20544_6.subject = .yes ∧
      ∀ v ∈ check_0d78b7c20544_6.verbs, e.measure v check_0d78b7c20544_6.subject = .yes) ∧
    review check_0d78b7c20544_6 {e with outcome := f} = ((review check_0d78b7c20544_6 e).1, f check_0d78b7c20544_6.subject) :=
  ⟨recorded_iff check_0d78b7c20544_6 e, outcome_independent check_0d78b7c20544_6 e f⟩
example : tests check_0d78b7c20544_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
