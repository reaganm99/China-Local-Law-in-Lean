import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文节选
第二十二条（节选）　发明专利可以作为发明人申报相关专业职称的业绩成果。
可选行为记录
-/
def check_6ee21cddb671_22 : Rule :=
  ⟨"发明专利", "作为发明人申报相关专业职称的业绩成果", .ordinary⟩
theorem rule_6ee21cddb671_22 (e : Evidence) :
    (review check_6ee21cddb671_22 e = success check_6ee21cddb671_22.mode ↔
      e.scope check_6ee21cddb671_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6ee21cddb671_22 e = .yes ∧ e.actionRecord check_6ee21cddb671_22.action = .yes) ∧
    (review check_6ee21cddb671_22 e = .unused ↔
      e.scope check_6ee21cddb671_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6ee21cddb671_22 e, unused_iff check_6ee21cddb671_22 e⟩
example : tests check_6ee21cddb671_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《汕头市人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb
原文节选
第三十条（节选）　陈述人发言和辩论结束后，经主持人同意，旁听人可以就听证事项发言。
可选行为记录
-/
def check_273e78f1c4f8_30 : Rule :=
  ⟨"陈述人发言和辩论结束后，经主持人同意，旁听人", "就听证事项发言", .ordinary⟩
theorem rule_273e78f1c4f8_30 (e : Evidence) :
    (review check_273e78f1c4f8_30 e = success check_273e78f1c4f8_30.mode ↔
      e.scope check_273e78f1c4f8_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_273e78f1c4f8_30 e = .yes ∧ e.actionRecord check_273e78f1c4f8_30.action = .yes) ∧
    (review check_273e78f1c4f8_30 e = .unused ↔
      e.scope check_273e78f1c4f8_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_273e78f1c4f8_30 e, unused_iff check_273e78f1c4f8_30 e⟩
example : tests check_273e78f1c4f8_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《汕头市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171bb78a76e17ca
原文节选
第十一条（节选）　市人大常委会会议闭会期间，对于市人民政府提出重大事项报告需要及时处理的，可以由市人民代表大会有关专门委员会或者市人大常委会有关工作机构审查、提出意见，必要时由主任会议讨论、提出意见，及时反馈市人民政府，并向下次市人大常委会会议报告。
可选行为记录
-/
def check_a3f05af6d4be_11 : Rule :=
  ⟨"市人大常委会会议闭会期间，对于市人民政府提出重大事项报告需要及时处理的，", "由市人民代表大会有关专门委员会或者市人大常委会有关工作机构审查、提出意见，必要时由主任会议讨论、提出意见，及时反馈市人民政府，并向下次市人大常委会会议报告", .ordinary⟩
theorem rule_a3f05af6d4be_11 (e : Evidence) :
    (review check_a3f05af6d4be_11 e = success check_a3f05af6d4be_11.mode ↔
      e.scope check_a3f05af6d4be_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a3f05af6d4be_11 e = .yes ∧ e.actionRecord check_a3f05af6d4be_11.action = .yes) ∧
    (review check_a3f05af6d4be_11 e = .unused ↔
      e.scope check_a3f05af6d4be_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a3f05af6d4be_11 e, unused_iff check_a3f05af6d4be_11 e⟩
example : tests check_a3f05af6d4be_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《汕头市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171bb78a76e17ca
原文节选
第十三条（节选）　必要时，经主任会议决定，可以将有关重大事项决议、决定的执行情况或者审议意见、建议的研究处理情况作为监督议题，列入年度监督工作计划。
可选行为记录
-/
def check_a3f05af6d4be_13 : Rule :=
  ⟨"必要时，经主任会议决定，", "将有关重大事项决议、决定的执行情况或者审议意见、建议的研究处理情况作为监督议题，列入年度监督工作计划", .ordinary⟩
theorem rule_a3f05af6d4be_13 (e : Evidence) :
    (review check_a3f05af6d4be_13 e = success check_a3f05af6d4be_13.mode ↔
      e.scope check_a3f05af6d4be_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a3f05af6d4be_13 e = .yes ∧ e.actionRecord check_a3f05af6d4be_13.action = .yes) ∧
    (review check_a3f05af6d4be_13 e = .unused ↔
      e.scope check_a3f05af6d4be_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a3f05af6d4be_13 e, unused_iff check_a3f05af6d4be_13 e⟩
example : tests check_a3f05af6d4be_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第三十二条（节选）　专项工作报告由市人民政府、市监察委员会、市中级人民法院、市人民检察院的负责人向常务委员会报告，市人民政府也可以委托有关部门负责人向常务委员会报告。
可选委托记录
-/
def check_bc010170df86_32 : Rule :=
  ⟨"专项工作报告由市人民政府、市监察委员会、市中级人民法院、市人民检察院的负责人向常务委员会报告，市人民政府也", "委托有关部门负责人向常务委员会报告", .delegate⟩
theorem rule_bc010170df86_32 (e : Evidence) :
    (review check_bc010170df86_32 e = success check_bc010170df86_32.mode ↔
      e.scope check_bc010170df86_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_bc010170df86_32 e = .yes ∧ e.actionRecord check_bc010170df86_32.action = .yes) ∧
    (review check_bc010170df86_32 e = .unused ↔
      e.scope check_bc010170df86_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_bc010170df86_32 e, unused_iff check_bc010170df86_32 e⟩
example : tests check_bc010170df86_32 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第四十六条（节选）　法规案经常务委员会三次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，可以暂不付表决，交法制委员会进一步审议。
暂缓表决记录
-/
def check_93fd6904b1ab_46 : Rule :=
  ⟨"法规案经常务委员会三次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，", "暂不付表决，交法制委员会进一步审议", .deferVote⟩
theorem rule_93fd6904b1ab_46 (e : Evidence) :
    (review check_93fd6904b1ab_46 e = success check_93fd6904b1ab_46.mode ↔
      e.scope check_93fd6904b1ab_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_93fd6904b1ab_46 e = .yes ∧ e.actionRecord check_93fd6904b1ab_46.action = .yes) ∧
    (review check_93fd6904b1ab_46 e = .unused ↔
      e.scope check_93fd6904b1ab_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_93fd6904b1ab_46 e, unused_iff check_93fd6904b1ab_46 e⟩
example : tests check_93fd6904b1ab_46 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

end LocalLaw.Supplement
