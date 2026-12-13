import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第六条（节选）　大沙河保护管理实行河长制，逐级分段落实大沙河保护管理责任。
制度和政策行动的记录与成效分核
-/
def check_dbc64dfbe1ad_6 : Rule :=
  ⟨"大沙河保护管理", ["实行"], "河长制，逐级分段落实大沙河保护管理责任"⟩
theorem rule_dbc64dfbe1ad_6 (e : Evidence) (f : String → Fact) :
    ((review check_dbc64dfbe1ad_6 e).1 = .recorded ↔
      check_dbc64dfbe1ad_6.verbs ≠ [] ∧ e.scope check_dbc64dfbe1ad_6.context = .yes ∧
      e.sameSubject check_dbc64dfbe1ad_6.subject = .yes ∧
      ∀ v ∈ check_dbc64dfbe1ad_6.verbs, e.measure v check_dbc64dfbe1ad_6.subject = .yes) ∧
    review check_dbc64dfbe1ad_6 {e with outcome := f} = ((review check_dbc64dfbe1ad_6 e).1, f check_dbc64dfbe1ad_6.subject) :=
  ⟨recorded_iff check_dbc64dfbe1ad_6 e, outcome_independent check_dbc64dfbe1ad_6 e f⟩
example : tests check_dbc64dfbe1ad_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《焦作市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623
原文节选
第三条（节选）　文明行为促进工作在习近平新时代中国特色社会主义思想指导下，坚持党委领导、政府推进、社会共建、全民参与的原则。
制度和政策行动的记录与成效分核
-/
def check_9d349b93e0eb_3 : Rule :=
  ⟨"文明行为促进工作在习近平新时代中国特色社会主义思想指导下，", ["坚持"], "党委领导、政府推进、社会共建、全民参与的原则"⟩
theorem rule_9d349b93e0eb_3 (e : Evidence) (f : String → Fact) :
    ((review check_9d349b93e0eb_3 e).1 = .recorded ↔
      check_9d349b93e0eb_3.verbs ≠ [] ∧ e.scope check_9d349b93e0eb_3.context = .yes ∧
      e.sameSubject check_9d349b93e0eb_3.subject = .yes ∧
      ∀ v ∈ check_9d349b93e0eb_3.verbs, e.measure v check_9d349b93e0eb_3.subject = .yes) ∧
    review check_9d349b93e0eb_3 {e with outcome := f} = ((review check_9d349b93e0eb_3 e).1, f check_9d349b93e0eb_3.subject) :=
  ⟨recorded_iff check_9d349b93e0eb_3 e, outcome_independent check_9d349b93e0eb_3 e f⟩
example : tests check_9d349b93e0eb_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
