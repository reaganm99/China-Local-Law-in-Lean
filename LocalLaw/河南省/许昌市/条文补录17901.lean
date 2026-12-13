import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第四条（节选）　水系保护实行河湖长制。
制度和政策行动的记录与成效分核
-/
def check_27ec65d568d8_4 : Rule :=
  ⟨"水系保护", ["实行"], "河湖长制"⟩
theorem rule_27ec65d568d8_4 (e : Evidence) (f : String → Fact) :
    ((review check_27ec65d568d8_4 e).1 = .recorded ↔
      check_27ec65d568d8_4.verbs ≠ [] ∧ e.scope check_27ec65d568d8_4.context = .yes ∧
      e.sameSubject check_27ec65d568d8_4.subject = .yes ∧
      ∀ v ∈ check_27ec65d568d8_4.verbs, e.measure v check_27ec65d568d8_4.subject = .yes) ∧
    review check_27ec65d568d8_4 {e with outcome := f} = ((review check_27ec65d568d8_4 e).1, f check_27ec65d568d8_4.subject) :=
  ⟨recorded_iff check_27ec65d568d8_4 e, outcome_independent check_27ec65d568d8_4 e f⟩
example : tests check_27ec65d568d8_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《许昌市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8
原文节选
第四条（节选）　机动车和非道路移动机械排气污染防治坚持政府主导、部门协同、公众参与、预防为主、防治结合、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_52e7d72d2274_4 : Rule :=
  ⟨"机动车和非道路移动机械排气污染防治", ["坚持"], "政府主导、部门协同、公众参与、预防为主、防治结合、损害担责的原则"⟩
theorem rule_52e7d72d2274_4 (e : Evidence) (f : String → Fact) :
    ((review check_52e7d72d2274_4 e).1 = .recorded ↔
      check_52e7d72d2274_4.verbs ≠ [] ∧ e.scope check_52e7d72d2274_4.context = .yes ∧
      e.sameSubject check_52e7d72d2274_4.subject = .yes ∧
      ∀ v ∈ check_52e7d72d2274_4.verbs, e.measure v check_52e7d72d2274_4.subject = .yes) ∧
    review check_52e7d72d2274_4 {e with outcome := f} = ((review check_52e7d72d2274_4 e).1, f check_52e7d72d2274_4.subject) :=
  ⟨recorded_iff check_52e7d72d2274_4 e, outcome_independent check_52e7d72d2274_4 e f⟩
example : tests check_52e7d72d2274_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
