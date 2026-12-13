import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《西宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6266e2ec70d4
原文节选
第五条（节选）　应急管理、市场监管、交通运输、商务管理等部门监督管理醇基等新型燃料的生产、储存、销售、运输和使用单位落实消防安全责任。
制度和政策行动的记录与成效分核
-/
def check_628a85878e3b_5 : Rule :=
  ⟨"应急管理、市场监管、交通运输、商务管理等部门监督管理醇基等新型燃料的生产、储存、销售、运输和使用单位", ["落实"], "消防安全责任"⟩
theorem rule_628a85878e3b_5 (e : Evidence) (f : String → Fact) :
    ((review check_628a85878e3b_5 e).1 = .recorded ↔
      check_628a85878e3b_5.verbs ≠ [] ∧ e.scope check_628a85878e3b_5.context = .yes ∧
      e.sameSubject check_628a85878e3b_5.subject = .yes ∧
      ∀ v ∈ check_628a85878e3b_5.verbs, e.measure v check_628a85878e3b_5.subject = .yes) ∧
    review check_628a85878e3b_5 {e with outcome := f} = ((review check_628a85878e3b_5 e).1, f check_628a85878e3b_5.subject) :=
  ⟨recorded_iff check_628a85878e3b_5 e, outcome_independent check_628a85878e3b_5 e f⟩
example : tests check_628a85878e3b_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文节选
第三条（节选）　湟水流域水生态环境保护坚持生态优先、合理利用、分类施策、统筹协调、公众参与、协同共治的原则。
制度和政策行动的记录与成效分核
-/
def check_6ace1ba4279a_3 : Rule :=
  ⟨"湟水流域水生态环境保护", ["坚持"], "生态优先、合理利用、分类施策、统筹协调、公众参与、协同共治的原则"⟩
theorem rule_6ace1ba4279a_3 (e : Evidence) (f : String → Fact) :
    ((review check_6ace1ba4279a_3 e).1 = .recorded ↔
      check_6ace1ba4279a_3.verbs ≠ [] ∧ e.scope check_6ace1ba4279a_3.context = .yes ∧
      e.sameSubject check_6ace1ba4279a_3.subject = .yes ∧
      ∀ v ∈ check_6ace1ba4279a_3.verbs, e.measure v check_6ace1ba4279a_3.subject = .yes) ∧
    review check_6ace1ba4279a_3 {e with outcome := f} = ((review check_6ace1ba4279a_3 e).1, f check_6ace1ba4279a_3.subject) :=
  ⟨recorded_iff check_6ace1ba4279a_3 e, outcome_independent check_6ace1ba4279a_3 e f⟩
example : tests check_6ace1ba4279a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文节选
第九条（节选）　市、县（区）人民政府结合本区域水资源分布情况、开发利用现状、水环境容量等实际，实行水资源刚性约束制度，控制用水总量，加强枯水期生态流量保障，统筹分配水资源，合理调控高耗水行业节约用水、错峰用水，建设节水型社会，推动经济社会发展与水资源、水环境承载能力相协调。
制度和政策行动的记录与成效分核
-/
def check_6ace1ba4279a_9 : Rule :=
  ⟨"市、县（区）人民政府结合本区域水资源分布情况、开发利用现状、水环境容量等实际，", ["实行"], "水资源刚性约束制度，控制用水总量，加强枯水期生态流量保障，统筹分配水资源，合理调控高耗水行业节约用水、错峰用水，建设节水型社会，推动经济社会发展与水资源、水环境承载能力相协调"⟩
theorem rule_6ace1ba4279a_9 (e : Evidence) (f : String → Fact) :
    ((review check_6ace1ba4279a_9 e).1 = .recorded ↔
      check_6ace1ba4279a_9.verbs ≠ [] ∧ e.scope check_6ace1ba4279a_9.context = .yes ∧
      e.sameSubject check_6ace1ba4279a_9.subject = .yes ∧
      ∀ v ∈ check_6ace1ba4279a_9.verbs, e.measure v check_6ace1ba4279a_9.subject = .yes) ∧
    review check_6ace1ba4279a_9 {e with outcome := f} = ((review check_6ace1ba4279a_9 e).1, f check_6ace1ba4279a_9.subject) :=
  ⟨recorded_iff check_6ace1ba4279a_9 e, outcome_independent check_6ace1ba4279a_9 e f⟩
example : tests check_6ace1ba4279a_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第三十条（节选）　防治污染和其他公害坚持全民共治、源头防控，加强水、气、声、光等环境要素的污染综合治理，实施大气、水、土壤、固体废物等污染系统防治，切实保障生态环境安全。
制度和政策行动的记录与成效分核
-/
def check_666ea80f18bf_30 : Rule :=
  ⟨"防治污染和其他公害", ["坚持"], "全民共治、源头防控，加强水、气、声、光等环境要素的污染综合治理，实施大气、水、土壤、固体废物等污染系统防治，切实保障生态环境安全"⟩
theorem rule_666ea80f18bf_30 (e : Evidence) (f : String → Fact) :
    ((review check_666ea80f18bf_30 e).1 = .recorded ↔
      check_666ea80f18bf_30.verbs ≠ [] ∧ e.scope check_666ea80f18bf_30.context = .yes ∧
      e.sameSubject check_666ea80f18bf_30.subject = .yes ∧
      ∀ v ∈ check_666ea80f18bf_30.verbs, e.measure v check_666ea80f18bf_30.subject = .yes) ∧
    review check_666ea80f18bf_30 {e with outcome := f} = ((review check_666ea80f18bf_30 e).1, f check_666ea80f18bf_30.subject) :=
  ⟨recorded_iff check_666ea80f18bf_30 e, outcome_independent check_666ea80f18bf_30 e f⟩
example : tests check_666ea80f18bf_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第四十二条（节选）　农村地区的生活垃圾实行户分类投放、村分类收集、乡（镇）分类转运、县（区）分类处理的方式，统筹纳入城镇生活垃圾管理系统。
制度和政策行动的记录与成效分核
-/
def check_31c67b253720_42 : Rule :=
  ⟨"农村地区的生活垃圾", ["实行"], "户分类投放、村分类收集、乡（镇）分类转运、县（区）分类处理的方式，统筹纳入城镇生活垃圾管理系统"⟩
theorem rule_31c67b253720_42 (e : Evidence) (f : String → Fact) :
    ((review check_31c67b253720_42 e).1 = .recorded ↔
      check_31c67b253720_42.verbs ≠ [] ∧ e.scope check_31c67b253720_42.context = .yes ∧
      e.sameSubject check_31c67b253720_42.subject = .yes ∧
      ∀ v ∈ check_31c67b253720_42.verbs, e.measure v check_31c67b253720_42.subject = .yes) ∧
    review check_31c67b253720_42 {e with outcome := f} = ((review check_31c67b253720_42 e).1, f check_31c67b253720_42.subject) :=
  ⟨recorded_iff check_31c67b253720_42 e, outcome_independent check_31c67b253720_42 e f⟩
example : tests check_31c67b253720_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
