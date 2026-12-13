import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第三条（节选）　酉水河保护坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_7d43e321c21c_3 : Rule :=
  ⟨"酉水河保护", ["坚持"], "预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则"⟩
theorem rule_7d43e321c21c_3 (e : Evidence) (f : String → Fact) :
    ((review check_7d43e321c21c_3 e).1 = .recorded ↔
      check_7d43e321c21c_3.verbs ≠ [] ∧ e.scope check_7d43e321c21c_3.context = .yes ∧
      e.sameSubject check_7d43e321c21c_3.subject = .yes ∧
      ∀ v ∈ check_7d43e321c21c_3.verbs, e.measure v check_7d43e321c21c_3.subject = .yes) ∧
    review check_7d43e321c21c_3 {e with outcome := f} = ((review check_7d43e321c21c_3 e).1, f check_7d43e321c21c_3.subject) :=
  ⟨recorded_iff check_7d43e321c21c_3 e, outcome_independent check_7d43e321c21c_3 e f⟩
example : tests check_7d43e321c21c_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
