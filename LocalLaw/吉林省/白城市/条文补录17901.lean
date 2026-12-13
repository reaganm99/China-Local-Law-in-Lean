import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《白城市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1c753721ed
原文节选
第四条（节选）　城市公园管理坚持政府主导、科学规划、规范管理、公众参与的原则。
制度和政策行动的记录与成效分核
-/
def check_44e3bef40776_4 : Rule :=
  ⟨"城市公园管理", ["坚持"], "政府主导、科学规划、规范管理、公众参与的原则"⟩
theorem rule_44e3bef40776_4 (e : Evidence) (f : String → Fact) :
    ((review check_44e3bef40776_4 e).1 = .recorded ↔
      check_44e3bef40776_4.verbs ≠ [] ∧ e.scope check_44e3bef40776_4.context = .yes ∧
      e.sameSubject check_44e3bef40776_4.subject = .yes ∧
      ∀ v ∈ check_44e3bef40776_4.verbs, e.measure v check_44e3bef40776_4.subject = .yes) ∧
    review check_44e3bef40776_4 {e with outcome := f} = ((review check_44e3bef40776_4 e).1, f check_44e3bef40776_4.subject) :=
  ⟨recorded_iff check_44e3bef40776_4 e, outcome_independent check_44e3bef40776_4 e f⟩
example : tests check_44e3bef40776_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《白城市门前责任区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd4105c3bce
原文节选
第四条（节选）　门前责任区管理坚持上下联动、属地管理、全民参与、奖惩结合的原则，旨在建立社会公众参与城市管理相关机制，深化城市共建共治共享。
制度和政策行动的记录与成效分核
-/
def check_6a85c3729ed7_4 : Rule :=
  ⟨"门前责任区管理", ["坚持"], "上下联动、属地管理、全民参与、奖惩结合的原则，旨在建立社会公众参与城市管理相关机制，深化城市共建共治共享"⟩
theorem rule_6a85c3729ed7_4 (e : Evidence) (f : String → Fact) :
    ((review check_6a85c3729ed7_4 e).1 = .recorded ↔
      check_6a85c3729ed7_4.verbs ≠ [] ∧ e.scope check_6a85c3729ed7_4.context = .yes ∧
      e.sameSubject check_6a85c3729ed7_4.subject = .yes ∧
      ∀ v ∈ check_6a85c3729ed7_4.verbs, e.measure v check_6a85c3729ed7_4.subject = .yes) ∧
    review check_6a85c3729ed7_4 {e with outcome := f} = ((review check_6a85c3729ed7_4 e).1, f check_6a85c3729ed7_4.subject) :=
  ⟨recorded_iff check_6a85c3729ed7_4 e, outcome_independent check_6a85c3729ed7_4 e f⟩
example : tests check_6a85c3729ed7_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
