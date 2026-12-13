import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第三条（节选）　【防御原则】气象灾害防御工作坚持以人为本、科学防御、政府主导、部门联动、社会参与的原则。
方针原则的适用记录
-/
def check_3245bf218c37_3 : Rule :=
  ⟨"【防御原则】气象灾害防御工作", ["坚持"], "以人为本、科学防御、政府主导、部门联动、社会参与的原则"⟩
theorem rule_3245bf218c37_3 (e : Evidence) (f : String → Fact) :
    ((review check_3245bf218c37_3 e).1 = .recorded ↔
      check_3245bf218c37_3.verbs ≠ [] ∧ e.scope check_3245bf218c37_3.context = .yes ∧
      e.sameSubject check_3245bf218c37_3.subject = .yes ∧
      ∀ v ∈ check_3245bf218c37_3.verbs, e.measure v check_3245bf218c37_3.subject = .yes) ∧
    review check_3245bf218c37_3 {e with outcome := f} = ((review check_3245bf218c37_3 e).1, f check_3245bf218c37_3.subject) :=
  ⟨recorded_iff check_3245bf218c37_3 e, outcome_independent check_3245bf218c37_3 e f⟩
example : tests check_3245bf218c37_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第三十条（节选）　【科普宣传】鼓励广播、电视、报刊、网络等媒体刊播气象防灾减灾公益广告，宣传气象灾害防御法律、法规和科学知识。
地方治理明确措施的记录
-/
def check_3245bf218c37_30 : Rule :=
  ⟨"【科普宣传】鼓励广播、电视、报刊、网络等媒体刊播气象防灾减灾公益广告，", ["宣传"], "气象灾害防御法律、法规和科学知识"⟩
theorem rule_3245bf218c37_30 (e : Evidence) (f : String → Fact) :
    ((review check_3245bf218c37_30 e).1 = .recorded ↔
      check_3245bf218c37_30.verbs ≠ [] ∧ e.scope check_3245bf218c37_30.context = .yes ∧
      e.sameSubject check_3245bf218c37_30.subject = .yes ∧
      ∀ v ∈ check_3245bf218c37_30.verbs, e.measure v check_3245bf218c37_30.subject = .yes) ∧
    review check_3245bf218c37_30 {e with outcome := f} = ((review check_3245bf218c37_30 e).1, f check_3245bf218c37_30.subject) :=
  ⟨recorded_iff check_3245bf218c37_30 e, outcome_independent check_3245bf218c37_30 e f⟩
example : tests check_3245bf218c37_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
