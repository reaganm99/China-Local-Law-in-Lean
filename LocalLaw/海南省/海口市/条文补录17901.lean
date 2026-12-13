import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第五十五条（节选）　实行物业管理的住宅区的排水设施的养护维修管理责任，根据国家、行业和地方有关规定执行。
制度和政策行动的记录与成效分核
-/
def check_e7d249ff2f7c_55 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "物业管理的住宅区的排水设施的养护维修管理责任，根据国家、行业和地方有关规定执行"⟩
theorem rule_e7d249ff2f7c_55 (e : Evidence) (f : String → Fact) :
    ((review check_e7d249ff2f7c_55 e).1 = .recorded ↔
      check_e7d249ff2f7c_55.verbs ≠ [] ∧ e.scope check_e7d249ff2f7c_55.context = .yes ∧
      e.sameSubject check_e7d249ff2f7c_55.subject = .yes ∧
      ∀ v ∈ check_e7d249ff2f7c_55.verbs, e.measure v check_e7d249ff2f7c_55.subject = .yes) ∧
    review check_e7d249ff2f7c_55 {e with outcome := f} = ((review check_e7d249ff2f7c_55 e).1, f check_e7d249ff2f7c_55.subject) :=
  ⟨recorded_iff check_e7d249ff2f7c_55 e, outcome_independent check_e7d249ff2f7c_55 e f⟩
example : tests check_e7d249ff2f7c_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第四条（节选）　扬尘污染防治坚持政府主导、部门监管、公众参与、防治结合的原则。
制度和政策行动的记录与成效分核
-/
def check_11e05a88ce23_4 : Rule :=
  ⟨"扬尘污染防治", ["坚持"], "政府主导、部门监管、公众参与、防治结合的原则"⟩
theorem rule_11e05a88ce23_4 (e : Evidence) (f : String → Fact) :
    ((review check_11e05a88ce23_4 e).1 = .recorded ↔
      check_11e05a88ce23_4.verbs ≠ [] ∧ e.scope check_11e05a88ce23_4.context = .yes ∧
      e.sameSubject check_11e05a88ce23_4.subject = .yes ∧
      ∀ v ∈ check_11e05a88ce23_4.verbs, e.measure v check_11e05a88ce23_4.subject = .yes) ∧
    review check_11e05a88ce23_4 {e with outcome := f} = ((review check_11e05a88ce23_4 e).1, f check_11e05a88ce23_4.subject) :=
  ⟨recorded_iff check_11e05a88ce23_4 e, outcome_independent check_11e05a88ce23_4 e f⟩
example : tests check_11e05a88ce23_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第三十条（节选）　国家综合性消防救援队的指挥员、消防员依法开展消防监督检查执法工作。
制度和政策行动的记录与成效分核
-/
def check_bb1b3e249e94_30 : Rule :=
  ⟨"国家综合性消防救援队的指挥员、消防员依法", ["开展"], "消防监督检查执法工作"⟩
theorem rule_bb1b3e249e94_30 (e : Evidence) (f : String → Fact) :
    ((review check_bb1b3e249e94_30 e).1 = .recorded ↔
      check_bb1b3e249e94_30.verbs ≠ [] ∧ e.scope check_bb1b3e249e94_30.context = .yes ∧
      e.sameSubject check_bb1b3e249e94_30.subject = .yes ∧
      ∀ v ∈ check_bb1b3e249e94_30.verbs, e.measure v check_bb1b3e249e94_30.subject = .yes) ∧
    review check_bb1b3e249e94_30 {e with outcome := f} = ((review check_bb1b3e249e94_30 e).1, f check_bb1b3e249e94_30.subject) :=
  ⟨recorded_iff check_bb1b3e249e94_30 e, outcome_independent check_bb1b3e249e94_30 e f⟩
example : tests check_bb1b3e249e94_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第三十一条（节选）　鼓励大型商业综合体、高层公共建筑和生产、经营、储存易燃易爆危险品场所集中的区域，建立区域联防互助组织，共同开展火灾隐患检查、消除、扑救初起火灾、组织人员疏散逃生和消防宣传教育培训工作。
制度和政策行动的记录与成效分核
-/
def check_bb1b3e249e94_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "大型商业综合体、高层公共建筑和生产、经营、储存易燃易爆危险品场所集中的区域，建立区域联防互助组织，共同开展火灾隐患检查、消除、扑救初起火灾、组织人员疏散逃生和消防宣传教育培训工作"⟩
theorem rule_bb1b3e249e94_31 (e : Evidence) (f : String → Fact) :
    ((review check_bb1b3e249e94_31 e).1 = .recorded ↔
      check_bb1b3e249e94_31.verbs ≠ [] ∧ e.scope check_bb1b3e249e94_31.context = .yes ∧
      e.sameSubject check_bb1b3e249e94_31.subject = .yes ∧
      ∀ v ∈ check_bb1b3e249e94_31.verbs, e.measure v check_bb1b3e249e94_31.subject = .yes) ∧
    review check_bb1b3e249e94_31 {e with outcome := f} = ((review check_bb1b3e249e94_31 e).1, f check_bb1b3e249e94_31.subject) :=
  ⟨recorded_iff check_bb1b3e249e94_31 e, outcome_independent check_bb1b3e249e94_31 e f⟩
example : tests check_bb1b3e249e94_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第三条（节选）　本市生活垃圾分类管理遵循政府推动、全民参与、城乡统筹、因地制宜的原则。
制度和政策行动的记录与成效分核
-/
def check_3275fa3ccb9d_3 : Rule :=
  ⟨"本市生活垃圾分类管理", ["遵循"], "政府推动、全民参与、城乡统筹、因地制宜的原则"⟩
theorem rule_3275fa3ccb9d_3 (e : Evidence) (f : String → Fact) :
    ((review check_3275fa3ccb9d_3 e).1 = .recorded ↔
      check_3275fa3ccb9d_3.verbs ≠ [] ∧ e.scope check_3275fa3ccb9d_3.context = .yes ∧
      e.sameSubject check_3275fa3ccb9d_3.subject = .yes ∧
      ∀ v ∈ check_3275fa3ccb9d_3.verbs, e.measure v check_3275fa3ccb9d_3.subject = .yes) ∧
    review check_3275fa3ccb9d_3 {e with outcome := f} = ((review check_3275fa3ccb9d_3 e).1, f check_3275fa3ccb9d_3.subject) :=
  ⟨recorded_iff check_3275fa3ccb9d_3 e, outcome_independent check_3275fa3ccb9d_3 e f⟩
example : tests check_3275fa3ccb9d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
