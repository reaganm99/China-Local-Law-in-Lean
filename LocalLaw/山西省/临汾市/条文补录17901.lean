import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《临汾市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
原文节选
第三条（节选）　养犬管理实行政府部门监管、养犬人自律、基层组织参与、社会公众监督相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_35e55a0b33be_3 : Rule :=
  ⟨"养犬管理", ["实行"], "政府部门监管、养犬人自律、基层组织参与、社会公众监督相结合的原则"⟩
theorem rule_35e55a0b33be_3 (e : Evidence) (f : String → Fact) :
    ((review check_35e55a0b33be_3 e).1 = .recorded ↔
      check_35e55a0b33be_3.verbs ≠ [] ∧ e.scope check_35e55a0b33be_3.context = .yes ∧
      e.sameSubject check_35e55a0b33be_3.subject = .yes ∧
      ∀ v ∈ check_35e55a0b33be_3.verbs, e.measure v check_35e55a0b33be_3.subject = .yes) ∧
    review check_35e55a0b33be_3 {e with outcome := f} = ((review check_35e55a0b33be_3 e).1, f check_35e55a0b33be_3.subject) :=
  ⟨recorded_iff check_35e55a0b33be_3 e, outcome_independent check_35e55a0b33be_3 e f⟩
example : tests check_35e55a0b33be_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第十一条（节选）　晋西太德塬生态保护和修复实行自然恢复为主、自然恢复与人工修复相结合的系统治理。
制度和政策行动的记录与成效分核
-/
def check_0653bb47e2a6_11 : Rule :=
  ⟨"晋西太德塬生态保护和修复", ["实行"], "自然恢复为主、自然恢复与人工修复相结合的系统治理"⟩
theorem rule_0653bb47e2a6_11 (e : Evidence) (f : String → Fact) :
    ((review check_0653bb47e2a6_11 e).1 = .recorded ↔
      check_0653bb47e2a6_11.verbs ≠ [] ∧ e.scope check_0653bb47e2a6_11.context = .yes ∧
      e.sameSubject check_0653bb47e2a6_11.subject = .yes ∧
      ∀ v ∈ check_0653bb47e2a6_11.verbs, e.measure v check_0653bb47e2a6_11.subject = .yes) ∧
    review check_0653bb47e2a6_11 {e with outcome := f} = ((review check_0653bb47e2a6_11 e).1, f check_0653bb47e2a6_11.subject) :=
  ⟨recorded_iff check_0653bb47e2a6_11 e, outcome_independent check_0653bb47e2a6_11 e f⟩
example : tests check_0653bb47e2a6_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文节选
第三条（节选）　燃煤污染防治坚持政府主导、社会参与、预防为主、综合管控、保障民生的原则。
制度和政策行动的记录与成效分核
-/
def check_80641606b31d_3 : Rule :=
  ⟨"燃煤污染防治", ["坚持"], "政府主导、社会参与、预防为主、综合管控、保障民生的原则"⟩
theorem rule_80641606b31d_3 (e : Evidence) (f : String → Fact) :
    ((review check_80641606b31d_3 e).1 = .recorded ↔
      check_80641606b31d_3.verbs ≠ [] ∧ e.scope check_80641606b31d_3.context = .yes ∧
      e.sameSubject check_80641606b31d_3.subject = .yes ∧
      ∀ v ∈ check_80641606b31d_3.verbs, e.measure v check_80641606b31d_3.subject = .yes) ∧
    review check_80641606b31d_3 {e with outcome := f} = ((review check_80641606b31d_3 e).1, f check_80641606b31d_3.subject) :=
  ⟨recorded_iff check_80641606b31d_3 e, outcome_independent check_80641606b31d_3 e f⟩
example : tests check_80641606b31d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
