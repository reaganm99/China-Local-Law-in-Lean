import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第十条（节选）　专业性较强的地方性法规草案，可以吸收相关领域的专家参与起草，或者委托有关专家、教学科研单位、社会组织等第三方起草。
可选行为记录
-/
def check_ea03e2b1a720_10 : Rule :=
  ⟨"专业性较强的地方性法规草案，", "吸收相关领域的专家参与起草，或者委托有关专家、教学科研单位、社会组织等第三方起草", .ordinary⟩
theorem rule_ea03e2b1a720_10 (e : Evidence) :
    (review check_ea03e2b1a720_10 e = success check_ea03e2b1a720_10.mode ↔
      e.scope check_ea03e2b1a720_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ea03e2b1a720_10 e = .yes ∧ e.actionRecord check_ea03e2b1a720_10.action = .yes) ∧
    (review check_ea03e2b1a720_10 e = .unused ↔
      e.scope check_ea03e2b1a720_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ea03e2b1a720_10 e, unused_iff check_ea03e2b1a720_10 e⟩
example : tests check_ea03e2b1a720_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第二十二条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，就地方性法规案中的重大问题听取各代表团的审议意见，进行讨论，并将讨论的情况和意见向主席团报告。
可选行为记录
-/
def check_ea03e2b1a720_22 : Rule :=
  ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", "召开各代表团团长会议，就地方性法规案中的重大问题听取各代表团的审议意见，进行讨论，并将讨论的情况和意见向主席团报告", .ordinary⟩
theorem rule_ea03e2b1a720_22 (e : Evidence) :
    (review check_ea03e2b1a720_22 e = success check_ea03e2b1a720_22.mode ↔
      e.scope check_ea03e2b1a720_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ea03e2b1a720_22 e = .yes ∧ e.actionRecord check_ea03e2b1a720_22.action = .yes) ∧
    (review check_ea03e2b1a720_22 e = .unused ↔
      e.scope check_ea03e2b1a720_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ea03e2b1a720_22 e, unused_iff check_ea03e2b1a720_22 e⟩
example : tests check_ea03e2b1a720_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第三十八条（节选）　地方性法规案经市人民代表大会常务委员会会议审议后，仍有重大问题需要进一步研究的，经市人民代表大会常务委员会主任会议决定，可以暂不付表决，交法制委员会进一步审议。
暂缓表决记录
-/
def check_ea03e2b1a720_38 : Rule :=
  ⟨"地方性法规案经市人民代表大会常务委员会会议审议后，仍有重大问题需要进一步研究的，经市人民代表大会常务委员会主任会议决定，", "暂不付表决，交法制委员会进一步审议", .deferVote⟩
theorem rule_ea03e2b1a720_38 (e : Evidence) :
    (review check_ea03e2b1a720_38 e = success check_ea03e2b1a720_38.mode ↔
      e.scope check_ea03e2b1a720_38.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ea03e2b1a720_38 e = .yes ∧ e.actionRecord check_ea03e2b1a720_38.action = .yes) ∧
    (review check_ea03e2b1a720_38 e = .unused ↔
      e.scope check_ea03e2b1a720_38.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ea03e2b1a720_38 e, unused_iff check_ea03e2b1a720_38 e⟩
example : tests check_ea03e2b1a720_38 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

end LocalLaw.Supplement
