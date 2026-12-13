import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第五十条（节选）　常务委员会会议审议法规案，根据需要允许公民旁听。
专门事项的工作原则与地方行动
-/
def check_b2cfa1cf6481_50 : Rule :=
  ⟨"常务委员会会议", ["审议"], "法规案，根据需要允许公民旁听"⟩
theorem rule_b2cfa1cf6481_50 (e : Evidence) (f : String → Fact) :
    ((review check_b2cfa1cf6481_50 e).1 = .recorded ↔
      check_b2cfa1cf6481_50.verbs ≠ [] ∧ e.scope check_b2cfa1cf6481_50.context = .yes ∧
      e.sameSubject check_b2cfa1cf6481_50.subject = .yes ∧
      ∀ v ∈ check_b2cfa1cf6481_50.verbs, e.measure v check_b2cfa1cf6481_50.subject = .yes) ∧
    review check_b2cfa1cf6481_50 {e with outcome := f} = ((review check_b2cfa1cf6481_50 e).1, f check_b2cfa1cf6481_50.subject) :=
  ⟨recorded_iff check_b2cfa1cf6481_50 e, outcome_independent check_b2cfa1cf6481_50 e f⟩
example : tests check_b2cfa1cf6481_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
