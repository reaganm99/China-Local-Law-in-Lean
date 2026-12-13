import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第三十八条（节选）　实施重点项目全生命周期管理服务制度和重大项目建设联席会议制度，开展专员帮包，强化要素保障，及时协调解决各类项目建设中存在的困难问题，加快项目开工建设、投产达效。
制度和政策行动的记录与成效分核
-/
def check_41a42e14d482_38 : Rule :=
  ⟨"实施重点项目全生命周期管理服务制度和重大项目建设联席会议制度，", ["开展"], "专员帮包，强化要素保障，及时协调解决各类项目建设中存在的困难问题，加快项目开工建设、投产达效"⟩
theorem rule_41a42e14d482_38 (e : Evidence) (f : String → Fact) :
    ((review check_41a42e14d482_38 e).1 = .recorded ↔
      check_41a42e14d482_38.verbs ≠ [] ∧ e.scope check_41a42e14d482_38.context = .yes ∧
      e.sameSubject check_41a42e14d482_38.subject = .yes ∧
      ∀ v ∈ check_41a42e14d482_38.verbs, e.measure v check_41a42e14d482_38.subject = .yes) ∧
    review check_41a42e14d482_38 {e with outcome := f} = ((review check_41a42e14d482_38 e).1, f check_41a42e14d482_38.subject) :=
  ⟨recorded_iff check_41a42e14d482_38 e, outcome_independent check_41a42e14d482_38 e f⟩
example : tests check_41a42e14d482_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第四十二条（节选）　全面实施信用风险分类管理，建立企业信用状况综合评价体系，对不同信用状况的市场主体，在法定权限内采取差异化管理措施，提高监管的精准性和有效性。
制度和政策行动的记录与成效分核
-/
def check_41a42e14d482_42 : Rule :=
  ⟨"全面实施信用风险分类管理，", ["建立"], "企业信用状况综合评价体系，对不同信用状况的市场主体，在法定权限内采取差异化管理措施，提高监管的精准性和有效性"⟩
theorem rule_41a42e14d482_42 (e : Evidence) (f : String → Fact) :
    ((review check_41a42e14d482_42 e).1 = .recorded ↔
      check_41a42e14d482_42.verbs ≠ [] ∧ e.scope check_41a42e14d482_42.context = .yes ∧
      e.sameSubject check_41a42e14d482_42.subject = .yes ∧
      ∀ v ∈ check_41a42e14d482_42.verbs, e.measure v check_41a42e14d482_42.subject = .yes) ∧
    review check_41a42e14d482_42 {e with outcome := f} = ((review check_41a42e14d482_42 e).1, f check_41a42e14d482_42.subject) :=
  ⟨recorded_iff check_41a42e14d482_42 e, outcome_independent check_41a42e14d482_42 e f⟩
example : tests check_41a42e14d482_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第二十条（节选）　城区内严格控制大面积硬质铺装，推广林荫停车场、林荫广场。
制度和政策行动的记录与成效分核
-/
def check_51c709f4ad2e_20 : Rule :=
  ⟨"城区内严格控制大面积硬质铺装，", ["推广"], "林荫停车场、林荫广场"⟩
theorem rule_51c709f4ad2e_20 (e : Evidence) (f : String → Fact) :
    ((review check_51c709f4ad2e_20 e).1 = .recorded ↔
      check_51c709f4ad2e_20.verbs ≠ [] ∧ e.scope check_51c709f4ad2e_20.context = .yes ∧
      e.sameSubject check_51c709f4ad2e_20.subject = .yes ∧
      ∀ v ∈ check_51c709f4ad2e_20.verbs, e.measure v check_51c709f4ad2e_20.subject = .yes) ∧
    review check_51c709f4ad2e_20 {e with outcome := f} = ((review check_51c709f4ad2e_20 e).1, f check_51c709f4ad2e_20.subject) :=
  ⟨recorded_iff check_51c709f4ad2e_20 e, outcome_independent check_51c709f4ad2e_20 e f⟩
example : tests check_51c709f4ad2e_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第二十二条（节选）　发挥枣庄市储能基地示范引领作用，支持锂电池生产企业提升储能电池研发生产能力，加快发展储能项目。
制度和政策行动的记录与成效分核
-/
def check_b0b9e1d36b95_22 : Rule :=
  ⟨"发挥枣庄市储能基地示范引领作用，", ["支持"], "锂电池生产企业提升储能电池研发生产能力，加快发展储能项目"⟩
theorem rule_b0b9e1d36b95_22 (e : Evidence) (f : String → Fact) :
    ((review check_b0b9e1d36b95_22 e).1 = .recorded ↔
      check_b0b9e1d36b95_22.verbs ≠ [] ∧ e.scope check_b0b9e1d36b95_22.context = .yes ∧
      e.sameSubject check_b0b9e1d36b95_22.subject = .yes ∧
      ∀ v ∈ check_b0b9e1d36b95_22.verbs, e.measure v check_b0b9e1d36b95_22.subject = .yes) ∧
    review check_b0b9e1d36b95_22 {e with outcome := f} = ((review check_b0b9e1d36b95_22 e).1, f check_b0b9e1d36b95_22.subject) :=
  ⟨recorded_iff check_b0b9e1d36b95_22 e, outcome_independent check_b0b9e1d36b95_22 e f⟩
example : tests check_b0b9e1d36b95_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第三十六条（节选）　探索设立锂电法庭，推进涉及锂电产业案件办理集约化、审理专业化、服务精准化，及时高效化解矛盾纠纷。
制度和政策行动的记录与成效分核
-/
def check_b0b9e1d36b95_36 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["探索"], "设立锂电法庭，推进涉及锂电产业案件办理集约化、审理专业化、服务精准化，及时高效化解矛盾纠纷"⟩
theorem rule_b0b9e1d36b95_36 (e : Evidence) (f : String → Fact) :
    ((review check_b0b9e1d36b95_36 e).1 = .recorded ↔
      check_b0b9e1d36b95_36.verbs ≠ [] ∧ e.scope check_b0b9e1d36b95_36.context = .yes ∧
      e.sameSubject check_b0b9e1d36b95_36.subject = .yes ∧
      ∀ v ∈ check_b0b9e1d36b95_36.verbs, e.measure v check_b0b9e1d36b95_36.subject = .yes) ∧
    review check_b0b9e1d36b95_36 {e with outcome := f} = ((review check_b0b9e1d36b95_36 e).1, f check_b0b9e1d36b95_36.subject) :=
  ⟨recorded_iff check_b0b9e1d36b95_36 e, outcome_independent check_b0b9e1d36b95_36 e f⟩
example : tests check_b0b9e1d36b95_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
