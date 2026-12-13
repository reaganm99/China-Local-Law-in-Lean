import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第十三条（节选）　自治区人民代表大会常务委员会主任会议根据各代表团的意见，可以对会议议程草案、主席团和秘书长名单草案、大会需要设立的委员会人员名单草案以及会议的其他准备事项提出调整意见，提请预备会议审议。
可选行为记录
-/
def check_b0c84ee8f95e_13 : Rule :=
  ⟨"自治区人民代表大会常务委员会主任会议根据各代表团的意见，", "对会议议程草案、主席团和秘书长名单草案、大会需要设立的委员会人员名单草案以及会议的其他准备事项提出调整意见，提请预备会议审议", .ordinary⟩
theorem rule_b0c84ee8f95e_13 (e : Evidence) :
    (review check_b0c84ee8f95e_13 e = success check_b0c84ee8f95e_13.mode ↔
      e.scope check_b0c84ee8f95e_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b0c84ee8f95e_13 e = .yes ∧ e.actionRecord check_b0c84ee8f95e_13.action = .yes) ∧
    (review check_b0c84ee8f95e_13 e = .unused ↔
      e.scope check_b0c84ee8f95e_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b0c84ee8f95e_13 e, unused_iff check_b0c84ee8f95e_13 e⟩
example : tests check_b0c84ee8f95e_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第五十八条（节选）　自治区人民代表大会认为必要的时候，可以组织关于特定问题的调查委员会。
可选行为记录
-/
def check_b0c84ee8f95e_58 : Rule :=
  ⟨"自治区人民代表大会认为必要的时候，", "组织关于特定问题的调查委员会", .ordinary⟩
theorem rule_b0c84ee8f95e_58 (e : Evidence) :
    (review check_b0c84ee8f95e_58 e = success check_b0c84ee8f95e_58.mode ↔
      e.scope check_b0c84ee8f95e_58.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b0c84ee8f95e_58 e = .yes ∧ e.actionRecord check_b0c84ee8f95e_58.action = .yes) ∧
    (review check_b0c84ee8f95e_58 e = .unused ↔
      e.scope check_b0c84ee8f95e_58.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b0c84ee8f95e_58 e, unused_iff check_b0c84ee8f95e_58 e⟩
example : tests check_b0c84ee8f95e_58 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第四十五条（节选）　法规案经三次常务委员会会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经常务委员会全体会议同意，可以暂不付表决，交法制委员会进一步审议。
暂缓表决记录
-/
def check_0c4bde179be1_45 : Rule :=
  ⟨"法规案经三次常务委员会会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经常务委员会全体会议同意，", "暂不付表决，交法制委员会进一步审议", .deferVote⟩
theorem rule_0c4bde179be1_45 (e : Evidence) :
    (review check_0c4bde179be1_45 e = success check_0c4bde179be1_45.mode ↔
      e.scope check_0c4bde179be1_45.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0c4bde179be1_45 e = .yes ∧ e.actionRecord check_0c4bde179be1_45.action = .yes) ∧
    (review check_0c4bde179be1_45 e = .unused ↔
      e.scope check_0c4bde179be1_45.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0c4bde179be1_45 e, unused_iff check_0c4bde179be1_45 e⟩
example : tests check_0c4bde179be1_45 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

end LocalLaw.Supplement
