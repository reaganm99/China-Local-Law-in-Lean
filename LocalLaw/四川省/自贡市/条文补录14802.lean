import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第十九条（节选）　鼓励、支持公民、法人和其他组织参与扶贫帮困、慈善捐助、支教助学、义演义诊、植绿护绿、扶残助残等公益活动，依法保护慈善组织和从事慈善活动人员的合法权益。
两项措施逐项核对
-/
def check_268e43b731d9_19 : Rule :=
  ⟨"", ["鼓励", "支持"], "公民、法人和其他组织参与扶贫帮困、慈善捐助、支教助学、义演义诊、植绿护绿、扶残助残等公益活动，依法保护慈善组织和从事慈善活动人员的合法权益"⟩
theorem rule_268e43b731d9_19 (e : Evidence) (f : String → Fact) :
    ((review check_268e43b731d9_19 e).1 = .recorded ↔
      check_268e43b731d9_19.verbs ≠ [] ∧ e.scope check_268e43b731d9_19.context = .yes ∧
      e.sameSubject check_268e43b731d9_19.subject = .yes ∧
      ∀ v ∈ check_268e43b731d9_19.verbs, e.measure v check_268e43b731d9_19.subject = .yes) ∧
    review check_268e43b731d9_19 {e with outcome := f} = ((review check_268e43b731d9_19 e).1, f check_268e43b731d9_19.subject) :=
  ⟨recorded_iff check_268e43b731d9_19 e, outcome_independent check_268e43b731d9_19 e f⟩
example : tests check_268e43b731d9_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
