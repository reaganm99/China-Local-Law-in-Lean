import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第三条（节选）　养老服务坚持以人民为中心的发展思想，坚持党委领导、政府主导、社会协同、市场参与、统筹发展、共建共享的原则，坚持与本市经济社会发展水平相适应。
制度和政策行动的记录与成效分核
-/
def check_7ba8c41acfe3_3 : Rule :=
  ⟨"养老服务", ["坚持"], "以人民为中心的发展思想，坚持党委领导、政府主导、社会协同、市场参与、统筹发展、共建共享的原则，坚持与本市经济社会发展水平相适应"⟩
theorem rule_7ba8c41acfe3_3 (e : Evidence) (f : String → Fact) :
    ((review check_7ba8c41acfe3_3 e).1 = .recorded ↔
      check_7ba8c41acfe3_3.verbs ≠ [] ∧ e.scope check_7ba8c41acfe3_3.context = .yes ∧
      e.sameSubject check_7ba8c41acfe3_3.subject = .yes ∧
      ∀ v ∈ check_7ba8c41acfe3_3.verbs, e.measure v check_7ba8c41acfe3_3.subject = .yes) ∧
    review check_7ba8c41acfe3_3 {e with outcome := f} = ((review check_7ba8c41acfe3_3 e).1, f check_7ba8c41acfe3_3.subject) :=
  ⟨recorded_iff check_7ba8c41acfe3_3 e, outcome_independent check_7ba8c41acfe3_3 e f⟩
example : tests check_7ba8c41acfe3_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第四条（节选）　河长制工作坚持生态优先、绿色发展，河长领导、部门联动，依法治理、公众参与的原则。
制度和政策行动的记录与成效分核
-/
def check_4aee7ae41467_4 : Rule :=
  ⟨"河长制工作", ["坚持"], "生态优先、绿色发展，河长领导、部门联动，依法治理、公众参与的原则"⟩
theorem rule_4aee7ae41467_4 (e : Evidence) (f : String → Fact) :
    ((review check_4aee7ae41467_4 e).1 = .recorded ↔
      check_4aee7ae41467_4.verbs ≠ [] ∧ e.scope check_4aee7ae41467_4.context = .yes ∧
      e.sameSubject check_4aee7ae41467_4.subject = .yes ∧
      ∀ v ∈ check_4aee7ae41467_4.verbs, e.measure v check_4aee7ae41467_4.subject = .yes) ∧
    review check_4aee7ae41467_4 {e with outcome := f} = ((review check_4aee7ae41467_4 e).1, f check_4aee7ae41467_4.subject) :=
  ⟨recorded_iff check_4aee7ae41467_4 e, outcome_independent check_4aee7ae41467_4 e f⟩
example : tests check_4aee7ae41467_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第十三条（节选）　审定并组织实施责任河湖治理管护方案，组织开展责任河湖问题专项治理工作；
制度和政策行动的记录与成效分核
-/
def check_4aee7ae41467_13 : Rule :=
  ⟨"审定并组织实施责任河湖治理管护方案，", ["组织开展"], "责任河湖问题专项治理工作"⟩
theorem rule_4aee7ae41467_13 (e : Evidence) (f : String → Fact) :
    ((review check_4aee7ae41467_13 e).1 = .recorded ↔
      check_4aee7ae41467_13.verbs ≠ [] ∧ e.scope check_4aee7ae41467_13.context = .yes ∧
      e.sameSubject check_4aee7ae41467_13.subject = .yes ∧
      ∀ v ∈ check_4aee7ae41467_13.verbs, e.measure v check_4aee7ae41467_13.subject = .yes) ∧
    review check_4aee7ae41467_13 {e with outcome := f} = ((review check_4aee7ae41467_13 e).1, f check_4aee7ae41467_13.subject) :=
  ⟨recorded_iff check_4aee7ae41467_13 e, outcome_independent check_4aee7ae41467_13 e f⟩
example : tests check_4aee7ae41467_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第十四条（节选）　组织开展责任河湖漂浮物清理等日常保洁工作，配合开展责任河湖问题专项治理和执法监管；
制度和政策行动的记录与成效分核
-/
def check_4aee7ae41467_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["组织开展"], "责任河湖漂浮物清理等日常保洁工作，配合开展责任河湖问题专项治理和执法监管"⟩
theorem rule_4aee7ae41467_14 (e : Evidence) (f : String → Fact) :
    ((review check_4aee7ae41467_14 e).1 = .recorded ↔
      check_4aee7ae41467_14.verbs ≠ [] ∧ e.scope check_4aee7ae41467_14.context = .yes ∧
      e.sameSubject check_4aee7ae41467_14.subject = .yes ∧
      ∀ v ∈ check_4aee7ae41467_14.verbs, e.measure v check_4aee7ae41467_14.subject = .yes) ∧
    review check_4aee7ae41467_14 {e with outcome := f} = ((review check_4aee7ae41467_14 e).1, f check_4aee7ae41467_14.subject) :=
  ⟨recorded_iff check_4aee7ae41467_14 e, outcome_independent check_4aee7ae41467_14 e f⟩
example : tests check_4aee7ae41467_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第十六条（节选）　统筹编制河湖治理管护方案，会同河长制工作责任单位梳理河湖治理问题清单，并实行问题清单销号管理；
制度和政策行动的记录与成效分核
-/
def check_4aee7ae41467_16 : Rule :=
  ⟨"统筹", ["编制"], "河湖治理管护方案，会同河长制工作责任单位梳理河湖治理问题清单，并实行问题清单销号管理"⟩
theorem rule_4aee7ae41467_16 (e : Evidence) (f : String → Fact) :
    ((review check_4aee7ae41467_16 e).1 = .recorded ↔
      check_4aee7ae41467_16.verbs ≠ [] ∧ e.scope check_4aee7ae41467_16.context = .yes ∧
      e.sameSubject check_4aee7ae41467_16.subject = .yes ∧
      ∀ v ∈ check_4aee7ae41467_16.verbs, e.measure v check_4aee7ae41467_16.subject = .yes) ∧
    review check_4aee7ae41467_16 {e with outcome := f} = ((review check_4aee7ae41467_16 e).1, f check_4aee7ae41467_16.subject) :=
  ⟨recorded_iff check_4aee7ae41467_16 e, outcome_independent check_4aee7ae41467_16 e f⟩
example : tests check_4aee7ae41467_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
