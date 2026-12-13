import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《文山壮族苗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90c4c78830d8
原文节选
第三条（节选）　乡村清洁工作坚持政府主导、基层自治、全民参与、多元投入、统筹推进、因地制宜的原则。
制度和政策行动的记录与成效分核
-/
def check_f9aa647760df_3 : Rule :=
  ⟨"乡村清洁工作", ["坚持"], "政府主导、基层自治、全民参与、多元投入、统筹推进、因地制宜的原则"⟩
theorem rule_f9aa647760df_3 (e : Evidence) (f : String → Fact) :
    ((review check_f9aa647760df_3 e).1 = .recorded ↔
      check_f9aa647760df_3.verbs ≠ [] ∧ e.scope check_f9aa647760df_3.context = .yes ∧
      e.sameSubject check_f9aa647760df_3.subject = .yes ∧
      ∀ v ∈ check_f9aa647760df_3.verbs, e.measure v check_f9aa647760df_3.subject = .yes) ∧
    review check_f9aa647760df_3 {e with outcome := f} = ((review check_f9aa647760df_3 e).1, f check_f9aa647760df_3.subject) :=
  ⟨recorded_iff check_f9aa647760df_3 e, outcome_independent check_f9aa647760df_3 e f⟩
example : tests check_f9aa647760df_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第四条（节选）　文明行为促进工作坚持以人民为中心，遵循党委领导、政府推进、社会共建、全民参与的原则，坚持法治与德治结合、倡导与治理并举、自律与他律统一，发挥公民主体作用，形成共建、共治、共享的社会治理格局。
制度和政策行动的记录与成效分核
-/
def check_118e54c98881_4 : Rule :=
  ⟨"文明行为促进工作", ["坚持"], "以人民为中心，遵循党委领导、政府推进、社会共建、全民参与的原则，坚持法治与德治结合、倡导与治理并举、自律与他律统一，发挥公民主体作用，形成共建、共治、共享的社会治理格局"⟩
theorem rule_118e54c98881_4 (e : Evidence) (f : String → Fact) :
    ((review check_118e54c98881_4 e).1 = .recorded ↔
      check_118e54c98881_4.verbs ≠ [] ∧ e.scope check_118e54c98881_4.context = .yes ∧
      e.sameSubject check_118e54c98881_4.subject = .yes ∧
      ∀ v ∈ check_118e54c98881_4.verbs, e.measure v check_118e54c98881_4.subject = .yes) ∧
    review check_118e54c98881_4 {e with outcome := f} = ((review check_118e54c98881_4 e).1, f check_118e54c98881_4.subject) :=
  ⟨recorded_iff check_118e54c98881_4 e, outcome_independent check_118e54c98881_4 e f⟩
example : tests check_118e54c98881_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
