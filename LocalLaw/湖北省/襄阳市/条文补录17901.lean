import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第三条（节选）　文明行为促进工作坚持党委统一领导、政府组织实施、部门各负其责、社会共同参与的原则，形成共建共治共享的文明建设长效机制。
制度和政策行动的记录与成效分核
-/
def check_67eb48eeb82e_3 : Rule :=
  ⟨"文明行为促进工作", ["坚持"], "党委统一领导、政府组织实施、部门各负其责、社会共同参与的原则，形成共建共治共享的文明建设长效机制"⟩
theorem rule_67eb48eeb82e_3 (e : Evidence) (f : String → Fact) :
    ((review check_67eb48eeb82e_3 e).1 = .recorded ↔
      check_67eb48eeb82e_3.verbs ≠ [] ∧ e.scope check_67eb48eeb82e_3.context = .yes ∧
      e.sameSubject check_67eb48eeb82e_3.subject = .yes ∧
      ∀ v ∈ check_67eb48eeb82e_3.verbs, e.measure v check_67eb48eeb82e_3.subject = .yes) ∧
    review check_67eb48eeb82e_3 {e with outcome := f} = ((review check_67eb48eeb82e_3 e).1, f check_67eb48eeb82e_3.subject) :=
  ⟨recorded_iff check_67eb48eeb82e_3 e, outcome_independent check_67eb48eeb82e_3 e f⟩
example : tests check_67eb48eeb82e_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第三条（节选）　汉江流域水污染防治和水生态保护坚持保护优先、预防为主、社会参与、综合治理、污染者担责的原则。
制度和政策行动的记录与成效分核
-/
def check_2abe3c5e78cf_3 : Rule :=
  ⟨"汉江流域水污染防治和水生态保护", ["坚持"], "保护优先、预防为主、社会参与、综合治理、污染者担责的原则"⟩
theorem rule_2abe3c5e78cf_3 (e : Evidence) (f : String → Fact) :
    ((review check_2abe3c5e78cf_3 e).1 = .recorded ↔
      check_2abe3c5e78cf_3.verbs ≠ [] ∧ e.scope check_2abe3c5e78cf_3.context = .yes ∧
      e.sameSubject check_2abe3c5e78cf_3.subject = .yes ∧
      ∀ v ∈ check_2abe3c5e78cf_3.verbs, e.measure v check_2abe3c5e78cf_3.subject = .yes) ∧
    review check_2abe3c5e78cf_3 {e with outcome := f} = ((review check_2abe3c5e78cf_3 e).1, f check_2abe3c5e78cf_3.subject) :=
  ⟨recorded_iff check_2abe3c5e78cf_3 e, outcome_independent check_2abe3c5e78cf_3 e f⟩
example : tests check_2abe3c5e78cf_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
