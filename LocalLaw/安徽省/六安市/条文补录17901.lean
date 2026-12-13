import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文节选
第二十四条（节选）　城市管理执法人员依法开展执法活动，协管人员依法从事执法辅助事务，依法受保护。
制度和政策行动的记录与成效分核
-/
def check_dd412df72c76_24 : Rule :=
  ⟨"城市管理执法人员依法", ["开展"], "执法活动，协管人员依法从事执法辅助事务，依法受保护"⟩
theorem rule_dd412df72c76_24 (e : Evidence) (f : String → Fact) :
    ((review check_dd412df72c76_24 e).1 = .recorded ↔
      check_dd412df72c76_24.verbs ≠ [] ∧ e.scope check_dd412df72c76_24.context = .yes ∧
      e.sameSubject check_dd412df72c76_24.subject = .yes ∧
      ∀ v ∈ check_dd412df72c76_24.verbs, e.measure v check_dd412df72c76_24.subject = .yes) ∧
    review check_dd412df72c76_24 {e with outcome := f} = ((review check_dd412df72c76_24 e).1, f check_dd412df72c76_24.subject) :=
  ⟨recorded_iff check_dd412df72c76_24 e, outcome_independent check_dd412df72c76_24 e f⟩
example : tests check_dd412df72c76_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文节选
第三条（节选）　文明行为促进工作坚持党委统一领导、政府组织推进、部门各负其责、社会共同参与的原则，加强系统治理、依法治理、综合治理、源头治理，形成共建共治共享的长效机制。
制度和政策行动的记录与成效分核
-/
def check_31e7b31fb763_3 : Rule :=
  ⟨"文明行为促进工作", ["坚持"], "党委统一领导、政府组织推进、部门各负其责、社会共同参与的原则，加强系统治理、依法治理、综合治理、源头治理，形成共建共治共享的长效机制"⟩
theorem rule_31e7b31fb763_3 (e : Evidence) (f : String → Fact) :
    ((review check_31e7b31fb763_3 e).1 = .recorded ↔
      check_31e7b31fb763_3.verbs ≠ [] ∧ e.scope check_31e7b31fb763_3.context = .yes ∧
      e.sameSubject check_31e7b31fb763_3.subject = .yes ∧
      ∀ v ∈ check_31e7b31fb763_3.verbs, e.measure v check_31e7b31fb763_3.subject = .yes) ∧
    review check_31e7b31fb763_3 {e with outcome := f} = ((review check_31e7b31fb763_3 e).1, f check_31e7b31fb763_3.subject) :=
  ⟨recorded_iff check_31e7b31fb763_3 e, outcome_independent check_31e7b31fb763_3 e f⟩
example : tests check_31e7b31fb763_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
