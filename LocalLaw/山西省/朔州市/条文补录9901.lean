import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第十六条（节选）　常务委员会会议审议议案时，如果组成人员意见分歧较大，主任会议可以决定该议案暂不交付表决。
可选行为记录
-/
def check_75b84e53d7f9_16 : Rule :=
  ⟨"常务委员会会议审议议案时，如果组成人员意见分歧较大，主任会议", "决定该议案暂不交付表决", .ordinary⟩
theorem rule_75b84e53d7f9_16 (e : Evidence) :
    (review check_75b84e53d7f9_16 e = success check_75b84e53d7f9_16.mode ↔
      e.scope check_75b84e53d7f9_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_75b84e53d7f9_16 e = .yes ∧ e.actionRecord check_75b84e53d7f9_16.action = .yes) ∧
    (review check_75b84e53d7f9_16 e = .unused ↔
      e.scope check_75b84e53d7f9_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_75b84e53d7f9_16 e, unused_iff check_75b84e53d7f9_16 e⟩
example : tests check_75b84e53d7f9_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第十八条（节选）　专门委员会、工作机构、办事机构受主任会议委托，可以代拟议案草案，并向常务委员会全体会议作说明。
可选行为记录
-/
def check_75b84e53d7f9_18 : Rule :=
  ⟨"专门委员会、工作机构、办事机构受主任会议委托，", "代拟议案草案，并向常务委员会全体会议作说明", .ordinary⟩
theorem rule_75b84e53d7f9_18 (e : Evidence) :
    (review check_75b84e53d7f9_18 e = success check_75b84e53d7f9_18.mode ↔
      e.scope check_75b84e53d7f9_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_75b84e53d7f9_18 e = .yes ∧ e.actionRecord check_75b84e53d7f9_18.action = .yes) ∧
    (review check_75b84e53d7f9_18 e = .unused ↔
      e.scope check_75b84e53d7f9_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_75b84e53d7f9_18 e, unused_iff check_75b84e53d7f9_18 e⟩
example : tests check_75b84e53d7f9_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第二十条（节选）　市人民政府提出的议案，由其主要负责人作说明，也可以委托其他负责人或者有关部门主要负责人作说明。
可选委托记录
-/
def check_75b84e53d7f9_20 : Rule :=
  ⟨"市人民政府提出的议案，由其主要负责人作说明，也", "委托其他负责人或者有关部门主要负责人作说明", .delegate⟩
theorem rule_75b84e53d7f9_20 (e : Evidence) :
    (review check_75b84e53d7f9_20 e = success check_75b84e53d7f9_20.mode ↔
      e.scope check_75b84e53d7f9_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_75b84e53d7f9_20 e = .yes ∧ e.actionRecord check_75b84e53d7f9_20.action = .yes) ∧
    (review check_75b84e53d7f9_20 e = .unused ↔
      e.scope check_75b84e53d7f9_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_75b84e53d7f9_20 e, unused_iff check_75b84e53d7f9_20 e⟩
example : tests check_75b84e53d7f9_20 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第四十一条（节选）　事先提出要求的，经会议主持人同意，发言时间可以适当延长。
可选行为记录
-/
def check_75b84e53d7f9_41 : Rule :=
  ⟨"事先提出要求的，经会议主持人同意，发言时间", "适当延长", .ordinary⟩
theorem rule_75b84e53d7f9_41 (e : Evidence) :
    (review check_75b84e53d7f9_41 e = success check_75b84e53d7f9_41.mode ↔
      e.scope check_75b84e53d7f9_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_75b84e53d7f9_41 e = .yes ∧ e.actionRecord check_75b84e53d7f9_41.action = .yes) ∧
    (review check_75b84e53d7f9_41 e = .unused ↔
      e.scope check_75b84e53d7f9_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_75b84e53d7f9_41 e, unused_iff check_75b84e53d7f9_41 e⟩
example : tests check_75b84e53d7f9_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第十四条（节选）　常务委员会或者主任会议在常务委员会授权的范围内，可以根据各代表团提出的意见，对会议议程草案、主席团和秘书长等各项名单草案以及关于会议的其他准备事项提出调整意见，提请市人民代表大会预备会议审议。
可选行为记录
-/
def check_6dfd6f3d15ff_14 : Rule :=
  ⟨"常务委员会或者主任会议在常务委员会授权的范围内，", "根据各代表团提出的意见，对会议议程草案、主席团和秘书长等各项名单草案以及关于会议的其他准备事项提出调整意见，提请市人民代表大会预备会议审议", .ordinary⟩
theorem rule_6dfd6f3d15ff_14 (e : Evidence) :
    (review check_6dfd6f3d15ff_14 e = success check_6dfd6f3d15ff_14.mode ↔
      e.scope check_6dfd6f3d15ff_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6dfd6f3d15ff_14 e = .yes ∧ e.actionRecord check_6dfd6f3d15ff_14.action = .yes) ∧
    (review check_6dfd6f3d15ff_14 e = .unused ↔
      e.scope check_6dfd6f3d15ff_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6dfd6f3d15ff_14 e, unused_iff check_6dfd6f3d15ff_14 e⟩
example : tests check_6dfd6f3d15ff_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第五十四条（节选）　列入常务委员会会议审议的法规案，在交付表决前，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，可以暂不付表决，交由法制委员会进一步审议。
暂缓表决记录
-/
def check_c616770fb9e7_54 : Rule :=
  ⟨"列入常务委员会会议审议的法规案，在交付表决前，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，", "暂不付表决，交由法制委员会进一步审议", .deferVote⟩
theorem rule_c616770fb9e7_54 (e : Evidence) :
    (review check_c616770fb9e7_54 e = success check_c616770fb9e7_54.mode ↔
      e.scope check_c616770fb9e7_54.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c616770fb9e7_54 e = .yes ∧ e.actionRecord check_c616770fb9e7_54.action = .yes) ∧
    (review check_c616770fb9e7_54 e = .unused ↔
      e.scope check_c616770fb9e7_54.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c616770fb9e7_54 e, unused_iff check_c616770fb9e7_54 e⟩
example : tests check_c616770fb9e7_54 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

end LocalLaw.Supplement
