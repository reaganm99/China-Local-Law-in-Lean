import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第三条（节选）　大气污染防治坚持预防为主、防治结合，政府主导、社会参与，系统治理、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_27cc98f88101_3 : Rule :=
  ⟨"大气污染防治", ["坚持"], "预防为主、防治结合，政府主导、社会参与，系统治理、损害担责的原则"⟩
theorem rule_27cc98f88101_3 (e : Evidence) (f : String → Fact) :
    ((review check_27cc98f88101_3 e).1 = .recorded ↔
      check_27cc98f88101_3.verbs ≠ [] ∧ e.scope check_27cc98f88101_3.context = .yes ∧
      e.sameSubject check_27cc98f88101_3.subject = .yes ∧
      ∀ v ∈ check_27cc98f88101_3.verbs, e.measure v check_27cc98f88101_3.subject = .yes) ∧
    review check_27cc98f88101_3 {e with outcome := f} = ((review check_27cc98f88101_3 e).1, f check_27cc98f88101_3.subject) :=
  ⟨recorded_iff check_27cc98f88101_3 e, outcome_independent check_27cc98f88101_3 e f⟩
example : tests check_27cc98f88101_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第二十二条（节选）　鼓励水产养殖企业和个人使用无污染的渔用饲料、渔药，减少化学药品的使用，推广生态养殖和生物防治方法，防止污染水环境。
制度和政策行动的记录与成效分核
-/
def check_0556c9396557_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "水产养殖企业和个人使用无污染的渔用饲料、渔药，减少化学药品的使用，推广生态养殖和生物防治方法，防止污染水环境"⟩
theorem rule_0556c9396557_22 (e : Evidence) (f : String → Fact) :
    ((review check_0556c9396557_22 e).1 = .recorded ↔
      check_0556c9396557_22.verbs ≠ [] ∧ e.scope check_0556c9396557_22.context = .yes ∧
      e.sameSubject check_0556c9396557_22.subject = .yes ∧
      ∀ v ∈ check_0556c9396557_22.verbs, e.measure v check_0556c9396557_22.subject = .yes) ∧
    review check_0556c9396557_22 {e with outcome := f} = ((review check_0556c9396557_22 e).1, f check_0556c9396557_22.subject) :=
  ⟨recorded_iff check_0556c9396557_22 e, outcome_independent check_0556c9396557_22 e f⟩
example : tests check_0556c9396557_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
