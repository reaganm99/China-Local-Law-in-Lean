import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文节选
第二十三条（节选）　企业、事业单位、社会组织发生停工、怠工事件，工会应当代表职工同企业、事业单位、社会组织或者有关方面协商，反映职工意见，并且同有关方面协商解决职工提出的合理要求，企业、事业单位、社会组织应当予以解决，尽快恢复正常的生产和工作秩序。
并列分句核对义务与义务
-/
def check_267bdf562330_23 : Rule :=
  ⟨⟨"企业、事业单位、社会组织发生停工、怠工事件，工会", .duty, "代表职工同企业、事业单位、社会组织或者有关方面协商，反映职工意见，并且同有关方面协商解决职工提出的合理要求"⟩, ⟨"企业、事业单位、社会组织", .duty, "予以解决，尽快恢复正常的生产和工作秩序"⟩⟩
theorem rule_267bdf562330_23 (a b : Evidence) :
    review check_267bdf562330_23 a b =
      (interpret check_267bdf562330_23.first.mode .yes, interpret check_267bdf562330_23.second.mode .yes) ↔
      (a.applies check_267bdf562330_23.first = .yes ∧ a.occurrence check_267bdf562330_23.first = .yes) ∧
      (b.applies check_267bdf562330_23.second = .yes ∧ b.occurrence check_267bdf562330_23.second = .yes) :=
  review_iff check_267bdf562330_23 a b
example : tests check_267bdf562330_23 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第二十八条（节选）　村（居）民委员会应当积极履职，业主委员会、物业服务人应当积极发挥作用，及时了解、反映村(居)民需求，组织村(居)民主动参与社区治理。
并列分句核对义务与义务
-/
def check_31938b23826a_28 : Rule :=
  ⟨⟨"村（居）民委员会", .duty, "积极履职"⟩, ⟨"业主委员会、物业服务人", .duty, "积极发挥作用，及时了解、反映村(居)民需求，组织村(居)民主动参与社区治理"⟩⟩
theorem rule_31938b23826a_28 (a b : Evidence) :
    review check_31938b23826a_28 a b =
      (interpret check_31938b23826a_28.first.mode .yes, interpret check_31938b23826a_28.second.mode .yes) ↔
      (a.applies check_31938b23826a_28.first = .yes ∧ a.occurrence check_31938b23826a_28.first = .yes) ∧
      (b.applies check_31938b23826a_28.second = .yes ∧ b.occurrence check_31938b23826a_28.second = .yes) :=
  review_iff check_31938b23826a_28 a b
example : tests check_31938b23826a_28 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
