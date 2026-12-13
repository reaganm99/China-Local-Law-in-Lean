import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《包头市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475
原文节选
第十三条（节选）　爱国卫生活动月期间，集中开展爱国卫生知识普及宣传，整治环境卫生等爱国卫生活动。
地方治理明确措施的记录
-/
def check_a9f5e7c9cad1_13 : Rule :=
  ⟨"爱国卫生活动月期间，集中", ["开展"], "爱国卫生知识普及宣传"⟩
theorem rule_a9f5e7c9cad1_13 (e : Evidence) (f : String → Fact) :
    ((review check_a9f5e7c9cad1_13 e).1 = .recorded ↔
      check_a9f5e7c9cad1_13.verbs ≠ [] ∧ e.scope check_a9f5e7c9cad1_13.context = .yes ∧
      e.sameSubject check_a9f5e7c9cad1_13.subject = .yes ∧
      ∀ v ∈ check_a9f5e7c9cad1_13.verbs, e.measure v check_a9f5e7c9cad1_13.subject = .yes) ∧
    review check_a9f5e7c9cad1_13 {e with outcome := f} = ((review check_a9f5e7c9cad1_13 e).1, f check_a9f5e7c9cad1_13.subject) :=
  ⟨recorded_iff check_a9f5e7c9cad1_13 e, outcome_independent check_a9f5e7c9cad1_13 e f⟩
example : tests check_a9f5e7c9cad1_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《包头市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61
原文节选
第八条（节选）　各级科学技术协会是科普工作的主要社会力量，负责组织开展群众性、社会性、经常性的科普活动，支持有关社会组织和企事业单位开展科普工作，协助政府科学技术行政部门制定科普工作规划，提供决策建议。
地方治理明确措施的记录
-/
def check_db1eac3e8e24_8 : Rule :=
  ⟨"各级科学技术协会是科普工作的主要社会力量，负责", ["组织开展"], "群众性、社会性、经常性的科普活动"⟩
theorem rule_db1eac3e8e24_8 (e : Evidence) (f : String → Fact) :
    ((review check_db1eac3e8e24_8 e).1 = .recorded ↔
      check_db1eac3e8e24_8.verbs ≠ [] ∧ e.scope check_db1eac3e8e24_8.context = .yes ∧
      e.sameSubject check_db1eac3e8e24_8.subject = .yes ∧
      ∀ v ∈ check_db1eac3e8e24_8.verbs, e.measure v check_db1eac3e8e24_8.subject = .yes) ∧
    review check_db1eac3e8e24_8 {e with outcome := f} = ((review check_db1eac3e8e24_8 e).1, f check_db1eac3e8e24_8.subject) :=
  ⟨recorded_iff check_db1eac3e8e24_8 e, outcome_independent check_db1eac3e8e24_8 e f⟩
example : tests check_db1eac3e8e24_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《包头市稀土高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a
原文节选
第七条（节选）　开发区通过建立完善的技术市场、知识产权服务机构，促进技术贸易，促进科技成果的商品化、产业化。
地方治理明确措施的记录
-/
def check_5fef78e1f209_7 : Rule :=
  ⟨"开发区通过建立完善的技术市场、知识产权服务机构，", ["促进"], "技术贸易"⟩
theorem rule_5fef78e1f209_7 (e : Evidence) (f : String → Fact) :
    ((review check_5fef78e1f209_7 e).1 = .recorded ↔
      check_5fef78e1f209_7.verbs ≠ [] ∧ e.scope check_5fef78e1f209_7.context = .yes ∧
      e.sameSubject check_5fef78e1f209_7.subject = .yes ∧
      ∀ v ∈ check_5fef78e1f209_7.verbs, e.measure v check_5fef78e1f209_7.subject = .yes) ∧
    review check_5fef78e1f209_7 {e with outcome := f} = ((review check_5fef78e1f209_7 e).1, f check_5fef78e1f209_7.subject) :=
  ⟨recorded_iff check_5fef78e1f209_7 e, outcome_independent check_5fef78e1f209_7 e f⟩
example : tests check_5fef78e1f209_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
