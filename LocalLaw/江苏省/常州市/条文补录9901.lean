import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第六十条（节选）　已先行交存住宅专项维修资金的建设单位，可以在物业售出或者交付时向业主收取住宅专项维修资金，并出具住宅专项维修资金专用票据。
可选行为记录
-/
def check_b8e68550ffb2_60 : Rule :=
  ⟨"已先行交存住宅专项维修资金的建设单位，", "在物业售出或者交付时向业主收取住宅专项维修资金，并出具住宅专项维修资金专用票据", .ordinary⟩
theorem rule_b8e68550ffb2_60 (e : Evidence) :
    (review check_b8e68550ffb2_60 e = success check_b8e68550ffb2_60.mode ↔
      e.scope check_b8e68550ffb2_60.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b8e68550ffb2_60 e = .yes ∧ e.actionRecord check_b8e68550ffb2_60.action = .yes) ∧
    (review check_b8e68550ffb2_60 e = .unused ↔
      e.scope check_b8e68550ffb2_60.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b8e68550ffb2_60 e, unused_iff check_b8e68550ffb2_60 e⟩
example : tests check_b8e68550ffb2_60 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第五十六条（节选）　列入常务委员会会议审议的地方性法规案，在交付表决前，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，可以暂不付表决，交由法制委员会进一步审议。
暂缓表决记录
-/
def check_35f278c2ae71_56 : Rule :=
  ⟨"列入常务委员会会议审议的地方性法规案，在交付表决前，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，", "暂不付表决，交由法制委员会进一步审议", .deferVote⟩
theorem rule_35f278c2ae71_56 (e : Evidence) :
    (review check_35f278c2ae71_56 e = success check_35f278c2ae71_56.mode ↔
      e.scope check_35f278c2ae71_56.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_35f278c2ae71_56 e = .yes ∧ e.actionRecord check_35f278c2ae71_56.action = .yes) ∧
    (review check_35f278c2ae71_56 e = .unused ↔
      e.scope check_35f278c2ae71_56.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_35f278c2ae71_56 e, unused_iff check_35f278c2ae71_56 e⟩
example : tests check_35f278c2ae71_56 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第六十二条（节选）　国家机关、政党、人民团体、企业事业单位、其他组织和公民发现地方性法规的内容与法律、行政法规、省地方性法规相抵触，或者与本市相关地方性法规不协调，与改革发展要求不相符，与现实情况不适应的，可以向市人民代表大会及其常务委员会提出修改或者废止的意见和建议。
可选行为记录
-/
def check_35f278c2ae71_62 : Rule :=
  ⟨"国家机关、政党、人民团体、企业事业单位、其他组织和公民发现地方性法规的内容与法律、行政法规、省地方性法规相抵触，或者与本市相关地方性法规不协调，与改革发展要求不相符，与现实情况不适应的，", "向市人民代表大会及其常务委员会提出修改或者废止的意见和建议", .ordinary⟩
theorem rule_35f278c2ae71_62 (e : Evidence) :
    (review check_35f278c2ae71_62 e = success check_35f278c2ae71_62.mode ↔
      e.scope check_35f278c2ae71_62.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_35f278c2ae71_62 e = .yes ∧ e.actionRecord check_35f278c2ae71_62.action = .yes) ∧
    (review check_35f278c2ae71_62 e = .unused ↔
      e.scope check_35f278c2ae71_62.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_35f278c2ae71_62 e, unused_iff check_35f278c2ae71_62 e⟩
example : tests check_35f278c2ae71_62 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《常州市焦溪古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374
原文节选
第九条（节选）　对重要的历史环境要素，可以通过在原址设立标识等方式保留历史信息。
可选行为记录
-/
def check_26eddc1a7457_9 : Rule :=
  ⟨"对重要的历史环境要素，", "通过在原址设立标识等方式保留历史信息", .ordinary⟩
theorem rule_26eddc1a7457_9 (e : Evidence) :
    (review check_26eddc1a7457_9 e = success check_26eddc1a7457_9.mode ↔
      e.scope check_26eddc1a7457_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_26eddc1a7457_9 e = .yes ∧ e.actionRecord check_26eddc1a7457_9.action = .yes) ∧
    (review check_26eddc1a7457_9 e = .unused ↔
      e.scope check_26eddc1a7457_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_26eddc1a7457_9 e, unused_iff check_26eddc1a7457_9 e⟩
example : tests check_26eddc1a7457_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
