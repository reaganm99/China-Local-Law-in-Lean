import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第三十条（节选）　常务委员会会议第一次审议法规案，先由全体会议听取提案人的说明，听取有关的专门委员会关于法规草案审议意见的报告，可以由全体会议或分组会议进行初步审议。
可选行为记录
-/
def check_d308f6e77b95_30 : Rule :=
  ⟨"常务委员会会议第一次审议法规案，先由全体会议听取提案人的说明，听取有关的专门委员会关于法规草案审议意见的报告，", "由全体会议或分组会议进行初步审议", .ordinary⟩
theorem rule_d308f6e77b95_30 (e : Evidence) :
    (review check_d308f6e77b95_30 e = success check_d308f6e77b95_30.mode ↔
      e.scope check_d308f6e77b95_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d308f6e77b95_30 e = .yes ∧ e.actionRecord check_d308f6e77b95_30.action = .yes) ∧
    (review check_d308f6e77b95_30 e = .unused ↔
      e.scope check_d308f6e77b95_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d308f6e77b95_30 e, unused_iff check_d308f6e77b95_30 e⟩
example : tests check_d308f6e77b95_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第三十六条（节选）　报刊、广播、电视、网站等媒体可以通过设立媒体曝光栏、开展主题宣传报道等形式，对爱国卫生工作进行舆论监督。
可选行为记录
-/
def check_a3af22f897c6_36 : Rule :=
  ⟨"报刊、广播、电视、网站等媒体", "通过设立媒体曝光栏、开展主题宣传报道等形式，对爱国卫生工作进行舆论监督", .ordinary⟩
theorem rule_a3af22f897c6_36 (e : Evidence) :
    (review check_a3af22f897c6_36 e = success check_a3af22f897c6_36.mode ↔
      e.scope check_a3af22f897c6_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a3af22f897c6_36 e = .yes ∧ e.actionRecord check_a3af22f897c6_36.action = .yes) ∧
    (review check_a3af22f897c6_36 e = .unused ↔
      e.scope check_a3af22f897c6_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a3af22f897c6_36 e, unused_iff check_a3af22f897c6_36 e⟩
example : tests check_a3af22f897c6_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
