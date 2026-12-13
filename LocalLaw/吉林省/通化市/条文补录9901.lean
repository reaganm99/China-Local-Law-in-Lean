import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第二十条（节选）　引进具有前沿科学技术的创新创业团队，可以在引进程序和支持政策等方面一事一议。
可选行为记录
-/
def check_34d62b761880_20 : Rule :=
  ⟨"引进具有前沿科学技术的创新创业团队，", "在引进程序和支持政策等方面一事一议", .ordinary⟩
theorem rule_34d62b761880_20 (e : Evidence) :
    (review check_34d62b761880_20 e = success check_34d62b761880_20.mode ↔
      e.scope check_34d62b761880_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_34d62b761880_20 e = .yes ∧ e.actionRecord check_34d62b761880_20.action = .yes) ∧
    (review check_34d62b761880_20 e = .unused ↔
      e.scope check_34d62b761880_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_34d62b761880_20 e, unused_iff check_34d62b761880_20 e⟩
example : tests check_34d62b761880_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第三十二条（节选）　利用财政性资金设立的科研项目，承担科研项目人员的人力资源成本费用，可以从项目经费中支出。
可选行为记录
-/
def check_34d62b761880_32 : Rule :=
  ⟨"利用财政性资金设立的科研项目，承担科研项目人员的人力资源成本费用，", "从项目经费中支出", .ordinary⟩
theorem rule_34d62b761880_32 (e : Evidence) :
    (review check_34d62b761880_32 e = success check_34d62b761880_32.mode ↔
      e.scope check_34d62b761880_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_34d62b761880_32 e = .yes ∧ e.actionRecord check_34d62b761880_32.action = .yes) ∧
    (review check_34d62b761880_32 e = .unused ↔
      e.scope check_34d62b761880_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_34d62b761880_32 e, unused_iff check_34d62b761880_32 e⟩
example : tests check_34d62b761880_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第二十三条（节选）　提议案的机关的负责人，可以在常务委员会全体会议、联组会议上对议案作补充说明。
可选行为记录
-/
def check_f389d2a4726d_23 : Rule :=
  ⟨"提议案的机关的负责人，", "在常务委员会全体会议、联组会议上对议案作补充说明", .ordinary⟩
theorem rule_f389d2a4726d_23 (e : Evidence) :
    (review check_f389d2a4726d_23 e = success check_f389d2a4726d_23.mode ↔
      e.scope check_f389d2a4726d_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f389d2a4726d_23 e = .yes ∧ e.actionRecord check_f389d2a4726d_23.action = .yes) ∧
    (review check_f389d2a4726d_23 e = .unused ↔
      e.scope check_f389d2a4726d_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f389d2a4726d_23 e, unused_iff check_f389d2a4726d_23 e⟩
example : tests check_f389d2a4726d_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第二十五条（节选）　拟提请常务委员会全体会议表决的议案，在审议中有重大问题需要进一步研究的，经主任会议决定，可以暂不付表决，交有关的专门委员会进一步审议，提出审议报告。
暂缓表决记录
-/
def check_f389d2a4726d_25 : Rule :=
  ⟨"拟提请常务委员会全体会议表决的议案，在审议中有重大问题需要进一步研究的，经主任会议决定，", "暂不付表决，交有关的专门委员会进一步审议，提出审议报告", .deferVote⟩
theorem rule_f389d2a4726d_25 (e : Evidence) :
    (review check_f389d2a4726d_25 e = success check_f389d2a4726d_25.mode ↔
      e.scope check_f389d2a4726d_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f389d2a4726d_25 e = .yes ∧ e.actionRecord check_f389d2a4726d_25.action = .yes) ∧
    (review check_f389d2a4726d_25 e = .unused ↔
      e.scope check_f389d2a4726d_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f389d2a4726d_25 e, unused_iff check_f389d2a4726d_25 e⟩
example : tests check_f389d2a4726d_25 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第二十八条（节选）　专项工作报告由市人民政府、市监察委员会、市中级人民法院、市人民检察院的负责人向常务委员会报告，市人民政府也可以委托有关部门主要负责人向常务委员会报告。
可选委托记录
-/
def check_f389d2a4726d_28 : Rule :=
  ⟨"专项工作报告由市人民政府、市监察委员会、市中级人民法院、市人民检察院的负责人向常务委员会报告，市人民政府也", "委托有关部门主要负责人向常务委员会报告", .delegate⟩
theorem rule_f389d2a4726d_28 (e : Evidence) :
    (review check_f389d2a4726d_28 e = success check_f389d2a4726d_28.mode ↔
      e.scope check_f389d2a4726d_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f389d2a4726d_28 e = .yes ∧ e.actionRecord check_f389d2a4726d_28.action = .yes) ∧
    (review check_f389d2a4726d_28 e = .unused ↔
      e.scope check_f389d2a4726d_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f389d2a4726d_28 e, unused_iff check_f389d2a4726d_28 e⟩
example : tests check_f389d2a4726d_28 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第三十二条（节选）　根据常务委员会工作安排或者受主任会议委托，专门委员会可以就有关问题开展调研询问，并提出开展调研询问情况的报告。
可选行为记录
-/
def check_f389d2a4726d_32 : Rule :=
  ⟨"根据常务委员会工作安排或者受主任会议委托，专门委员会", "就有关问题开展调研询问，并提出开展调研询问情况的报告", .ordinary⟩
theorem rule_f389d2a4726d_32 (e : Evidence) :
    (review check_f389d2a4726d_32 e = success check_f389d2a4726d_32.mode ↔
      e.scope check_f389d2a4726d_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f389d2a4726d_32 e = .yes ∧ e.actionRecord check_f389d2a4726d_32.action = .yes) ∧
    (review check_f389d2a4726d_32 e = .unused ↔
      e.scope check_f389d2a4726d_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f389d2a4726d_32 e, unused_iff check_f389d2a4726d_32 e⟩
example : tests check_f389d2a4726d_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第十一条（节选）　市人民代表大会常务委员会主任会议根据各代表团提出的意见，可以对主席团和秘书长名单草案、会议议程草案以及关于会议的其他准备事项提出调整意见，提请预备会议审议。
可选行为记录
-/
def check_cad2e06e1f75_11 : Rule :=
  ⟨"市人民代表大会常务委员会主任会议根据各代表团提出的意见，", "对主席团和秘书长名单草案、会议议程草案以及关于会议的其他准备事项提出调整意见，提请预备会议审议", .ordinary⟩
theorem rule_cad2e06e1f75_11 (e : Evidence) :
    (review check_cad2e06e1f75_11 e = success check_cad2e06e1f75_11.mode ↔
      e.scope check_cad2e06e1f75_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_cad2e06e1f75_11 e = .yes ∧ e.actionRecord check_cad2e06e1f75_11.action = .yes) ∧
    (review check_cad2e06e1f75_11 e = .unused ↔
      e.scope check_cad2e06e1f75_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_cad2e06e1f75_11 e, unused_iff check_cad2e06e1f75_11 e⟩
example : tests check_cad2e06e1f75_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第三十六条（节选）　本市出席省人民代表大会的代表候选人，由各政党、各人民团体联合或者单独推荐，也可以由代表十人以上联名推荐。
可选行为记录
-/
def check_cad2e06e1f75_36 : Rule :=
  ⟨"本市出席省人民代表大会的代表候选人，由各政党、各人民团体联合或者单独推荐，也", "由代表十人以上联名推荐", .ordinary⟩
theorem rule_cad2e06e1f75_36 (e : Evidence) :
    (review check_cad2e06e1f75_36 e = success check_cad2e06e1f75_36.mode ↔
      e.scope check_cad2e06e1f75_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_cad2e06e1f75_36 e = .yes ∧ e.actionRecord check_cad2e06e1f75_36.action = .yes) ∧
    (review check_cad2e06e1f75_36 e = .unused ↔
      e.scope check_cad2e06e1f75_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_cad2e06e1f75_36 e, unused_iff check_cad2e06e1f75_36 e⟩
example : tests check_cad2e06e1f75_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第十六条（节选）　综合性、全局性、基础性的重要法规草案，可以由有关的专门委员会或者常务委员会工作机构组织起草。
可选行为记录
-/
def check_1eeca84e8c15_16 : Rule :=
  ⟨"综合性、全局性、基础性的重要法规草案，", "由有关的专门委员会或者常务委员会工作机构组织起草", .ordinary⟩
theorem rule_1eeca84e8c15_16 (e : Evidence) :
    (review check_1eeca84e8c15_16 e = success check_1eeca84e8c15_16.mode ↔
      e.scope check_1eeca84e8c15_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1eeca84e8c15_16 e = .yes ∧ e.actionRecord check_1eeca84e8c15_16.action = .yes) ∧
    (review check_1eeca84e8c15_16 e = .unused ↔
      e.scope check_1eeca84e8c15_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1eeca84e8c15_16 e, unused_iff check_1eeca84e8c15_16 e⟩
example : tests check_1eeca84e8c15_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
