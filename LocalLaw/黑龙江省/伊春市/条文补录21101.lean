import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《伊春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f
原文节选
第八条（节选）　3.尊师重教，立德树人，培育优良校风、教风、学风；
地方治理明确措施的记录
-/
def check_4fdea2e1b9e2_8 : Rule :=
  ⟨"3.尊师重教，立德树人，", ["培育"], "优良校风、教风、学风"⟩
theorem rule_4fdea2e1b9e2_8 (e : Evidence) (f : String → Fact) :
    ((review check_4fdea2e1b9e2_8 e).1 = .recorded ↔
      check_4fdea2e1b9e2_8.verbs ≠ [] ∧ e.scope check_4fdea2e1b9e2_8.context = .yes ∧
      e.sameSubject check_4fdea2e1b9e2_8.subject = .yes ∧
      ∀ v ∈ check_4fdea2e1b9e2_8.verbs, e.measure v check_4fdea2e1b9e2_8.subject = .yes) ∧
    review check_4fdea2e1b9e2_8 {e with outcome := f} = ((review check_4fdea2e1b9e2_8 e).1, f check_4fdea2e1b9e2_8.subject) :=
  ⟨recorded_iff check_4fdea2e1b9e2_8 e, outcome_independent check_4fdea2e1b9e2_8 e f⟩
example : tests check_4fdea2e1b9e2_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
