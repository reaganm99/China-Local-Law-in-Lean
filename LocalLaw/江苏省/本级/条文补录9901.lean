import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第四十六条（节选）　试验区可以创新社区治理模式，鼓励社区内居住的台湾地区居民积极参与本社区事务。
可选行为记录
-/
def check_7fc69fc23cde_46 : Rule :=
  ⟨"试验区", "创新社区治理模式，鼓励社区内居住的台湾地区居民积极参与本社区事务", .ordinary⟩
theorem rule_7fc69fc23cde_46 (e : Evidence) :
    (review check_7fc69fc23cde_46 e = success check_7fc69fc23cde_46.mode ↔
      e.scope check_7fc69fc23cde_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7fc69fc23cde_46 e = .yes ∧ e.actionRecord check_7fc69fc23cde_46.action = .yes) ∧
    (review check_7fc69fc23cde_46 e = .unused ↔
      e.scope check_7fc69fc23cde_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7fc69fc23cde_46 e, unused_iff check_7fc69fc23cde_46 e⟩
example : tests check_7fc69fc23cde_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第二十九条（节选）　高等学校、科研机构等事业单位科技人员离岗在本省行政区域内创办中小企业的，经批准可以在规定期限内保留人事关系。
可选行为记录
-/
def check_9d2013bf8d66_29 : Rule :=
  ⟨"高等学校、科研机构等事业单位科技人员离岗在本省行政区域内创办中小企业的，经批准", "在规定期限内保留人事关系", .ordinary⟩
theorem rule_9d2013bf8d66_29 (e : Evidence) :
    (review check_9d2013bf8d66_29 e = success check_9d2013bf8d66_29.mode ↔
      e.scope check_9d2013bf8d66_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9d2013bf8d66_29 e = .yes ∧ e.actionRecord check_9d2013bf8d66_29.action = .yes) ∧
    (review check_9d2013bf8d66_29 e = .unused ↔
      e.scope check_9d2013bf8d66_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9d2013bf8d66_29 e, unused_iff check_9d2013bf8d66_29 e⟩
example : tests check_9d2013bf8d66_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文节选
第十四条（节选）　省产研院可以围绕全省产业发展需求，引进境内外高级研发人才作为项目经理，并按照章程赋予其技术路线决定权、科研团队组建权和经费支配权。
可选行为记录
-/
def check_ac22b8742974_14 : Rule :=
  ⟨"省产研院", "围绕全省产业发展需求，引进境内外高级研发人才作为项目经理，并按照章程赋予其技术路线决定权、科研团队组建权和经费支配权", .ordinary⟩
theorem rule_ac22b8742974_14 (e : Evidence) :
    (review check_ac22b8742974_14 e = success check_ac22b8742974_14.mode ↔
      e.scope check_ac22b8742974_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ac22b8742974_14 e = .yes ∧ e.actionRecord check_ac22b8742974_14.action = .yes) ∧
    (review check_ac22b8742974_14 e = .unused ↔
      e.scope check_ac22b8742974_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ac22b8742974_14 e, unused_iff check_ac22b8742974_14 e⟩
example : tests check_ac22b8742974_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第三十条（节选）　提议案机关的负责人可以在常务委员会全体会议、联组会议上对议案作补充说明。
可选行为记录
-/
def check_4ed353778875_30 : Rule :=
  ⟨"提议案机关的负责人", "在常务委员会全体会议、联组会议上对议案作补充说明", .ordinary⟩
theorem rule_4ed353778875_30 (e : Evidence) :
    (review check_4ed353778875_30 e = success check_4ed353778875_30.mode ↔
      e.scope check_4ed353778875_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4ed353778875_30 e = .yes ∧ e.actionRecord check_4ed353778875_30.action = .yes) ∧
    (review check_4ed353778875_30 e = .unused ↔
      e.scope check_4ed353778875_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4ed353778875_30 e, unused_iff check_4ed353778875_30 e⟩
example : tests check_4ed353778875_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第三十二条（节选）　拟提请常务委员会全体会议表决的议案，在审议中有重大问题需要进一步研究的，经主任或者主任会议提出，联组会议或者全体会议同意，可以暂不付表决，交有关专门委员会或者工作委员会进一步审议、审查，提出报告。
暂缓表决记录
-/
def check_4ed353778875_32 : Rule :=
  ⟨"拟提请常务委员会全体会议表决的议案，在审议中有重大问题需要进一步研究的，经主任或者主任会议提出，联组会议或者全体会议同意，", "暂不付表决，交有关专门委员会或者工作委员会进一步审议、审查，提出报告", .deferVote⟩
theorem rule_4ed353778875_32 (e : Evidence) :
    (review check_4ed353778875_32 e = success check_4ed353778875_32.mode ↔
      e.scope check_4ed353778875_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4ed353778875_32 e = .yes ∧ e.actionRecord check_4ed353778875_32.action = .yes) ∧
    (review check_4ed353778875_32 e = .unused ↔
      e.scope check_4ed353778875_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4ed353778875_32 e, unused_iff check_4ed353778875_32 e⟩
example : tests check_4ed353778875_32 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第三十三条（节选）　常务委员会认为必要时，可以组织关于特定问题的调查委员会，并根据调查委员会的报告，作出相应的决议。
可选行为记录
-/
def check_4ed353778875_33 : Rule :=
  ⟨"常务委员会认为必要时，", "组织关于特定问题的调查委员会，并根据调查委员会的报告，作出相应的决议", .ordinary⟩
theorem rule_4ed353778875_33 (e : Evidence) :
    (review check_4ed353778875_33 e = success check_4ed353778875_33.mode ↔
      e.scope check_4ed353778875_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4ed353778875_33 e = .yes ∧ e.actionRecord check_4ed353778875_33.action = .yes) ∧
    (review check_4ed353778875_33 e = .unused ↔
      e.scope check_4ed353778875_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4ed353778875_33 e, unused_iff check_4ed353778875_33 e⟩
example : tests check_4ed353778875_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第三十六条（节选）　主任会议可以决定将报告交有关专门委员会或者常务委员会有关工作机构审议、审查，提出意见。
可选行为记录
-/
def check_4ed353778875_36 : Rule :=
  ⟨"主任会议", "决定将报告交有关专门委员会或者常务委员会有关工作机构审议、审查，提出意见", .ordinary⟩
theorem rule_4ed353778875_36 (e : Evidence) :
    (review check_4ed353778875_36 e = success check_4ed353778875_36.mode ↔
      e.scope check_4ed353778875_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4ed353778875_36 e = .yes ∧ e.actionRecord check_4ed353778875_36.action = .yes) ∧
    (review check_4ed353778875_36 e = .unused ↔
      e.scope check_4ed353778875_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4ed353778875_36 e, unused_iff check_4ed353778875_36 e⟩
example : tests check_4ed353778875_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第三十七条（节选）　省人民政府向常务委员会作专项工作报告，由其负责人到会报告，也可以委托有关部门或者单位主要负责人到会报告。
可选委托记录
-/
def check_4ed353778875_37 : Rule :=
  ⟨"省人民政府向常务委员会作专项工作报告，由其负责人到会报告，也", "委托有关部门或者单位主要负责人到会报告", .delegate⟩
theorem rule_4ed353778875_37 (e : Evidence) :
    (review check_4ed353778875_37 e = success check_4ed353778875_37.mode ↔
      e.scope check_4ed353778875_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4ed353778875_37 e = .yes ∧ e.actionRecord check_4ed353778875_37.action = .yes) ∧
    (review check_4ed353778875_37 e = .unused ↔
      e.scope check_4ed353778875_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4ed353778875_37 e, unused_iff check_4ed353778875_37 e⟩
example : tests check_4ed353778875_37 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第四十三条（节选）　根据常务委员会工作安排或者受主任会议委托，专门委员会、工作委员会可以就有关问题开展调研询问，并向常务委员会或者主任会议提出报告。
可选行为记录
-/
def check_4ed353778875_43 : Rule :=
  ⟨"根据常务委员会工作安排或者受主任会议委托，专门委员会、工作委员会", "就有关问题开展调研询问，并向常务委员会或者主任会议提出报告", .ordinary⟩
theorem rule_4ed353778875_43 (e : Evidence) :
    (review check_4ed353778875_43 e = success check_4ed353778875_43.mode ↔
      e.scope check_4ed353778875_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4ed353778875_43 e = .yes ∧ e.actionRecord check_4ed353778875_43.action = .yes) ∧
    (review check_4ed353778875_43 e = .unused ↔
      e.scope check_4ed353778875_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4ed353778875_43 e, unused_iff check_4ed353778875_43 e⟩
example : tests check_4ed353778875_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第四十八条（节选）　在常务委员会会议上的发言，由工作人员记录，可以编印会议简报。
可选行为记录
-/
def check_4ed353778875_48 : Rule :=
  ⟨"在常务委员会会议上的发言，由工作人员记录，", "编印会议简报", .ordinary⟩
theorem rule_4ed353778875_48 (e : Evidence) :
    (review check_4ed353778875_48 e = success check_4ed353778875_48.mode ↔
      e.scope check_4ed353778875_48.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4ed353778875_48 e = .yes ∧ e.actionRecord check_4ed353778875_48.action = .yes) ∧
    (review check_4ed353778875_48 e = .unused ↔
      e.scope check_4ed353778875_48.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4ed353778875_48 e, unused_iff check_4ed353778875_48 e⟩
example : tests check_4ed353778875_48 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第五十条（节选）　对地方性法规草案表决稿中个别意见分歧较大的重要条款，可以单独表决。
可选行为记录
-/
def check_4ed353778875_50 : Rule :=
  ⟨"对地方性法规草案表决稿中个别意见分歧较大的重要条款，", "单独表决", .ordinary⟩
theorem rule_4ed353778875_50 (e : Evidence) :
    (review check_4ed353778875_50 e = success check_4ed353778875_50.mode ↔
      e.scope check_4ed353778875_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4ed353778875_50 e = .yes ∧ e.actionRecord check_4ed353778875_50.action = .yes) ∧
    (review check_4ed353778875_50 e = .unused ↔
      e.scope check_4ed353778875_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4ed353778875_50 e, unused_iff check_4ed353778875_50 e⟩
example : tests check_4ed353778875_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第十二条（节选）　省人民代表大会常务委员会主任会议根据各代表团提出的意见，可以对会议议程草案、主席团和秘书长名单草案以及其他准备事项提出调整意见，提请预备会议审议。
可选行为记录
-/
def check_294b2a91c307_12 : Rule :=
  ⟨"省人民代表大会常务委员会主任会议根据各代表团提出的意见，", "对会议议程草案、主席团和秘书长名单草案以及其他准备事项提出调整意见，提请预备会议审议", .ordinary⟩
theorem rule_294b2a91c307_12 (e : Evidence) :
    (review check_294b2a91c307_12 e = success check_294b2a91c307_12.mode ↔
      e.scope check_294b2a91c307_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_294b2a91c307_12 e = .yes ∧ e.actionRecord check_294b2a91c307_12.action = .yes) ∧
    (review check_294b2a91c307_12 e = .unused ↔
      e.scope check_294b2a91c307_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_294b2a91c307_12 e, unused_iff check_294b2a91c307_12 e⟩
example : tests check_294b2a91c307_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第二十一条（节选）　秘书处可以下设若干工作组。
可选行为记录
-/
def check_294b2a91c307_21 : Rule :=
  ⟨"秘书处", "下设若干工作组", .ordinary⟩
theorem rule_294b2a91c307_21 (e : Evidence) :
    (review check_294b2a91c307_21 e = success check_294b2a91c307_21.mode ↔
      e.scope check_294b2a91c307_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_294b2a91c307_21 e = .yes ∧ e.actionRecord check_294b2a91c307_21.action = .yes) ∧
    (review check_294b2a91c307_21 e = .unused ↔
      e.scope check_294b2a91c307_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_294b2a91c307_21 e, unused_iff check_294b2a91c307_21 e⟩
example : tests check_294b2a91c307_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第二十七条（节选）　会议文件、简报等材料可以通过电子阅文系统推送。
可选行为记录
-/
def check_294b2a91c307_27 : Rule :=
  ⟨"会议文件、简报等材料", "通过电子阅文系统推送", .ordinary⟩
theorem rule_294b2a91c307_27 (e : Evidence) :
    (review check_294b2a91c307_27 e = success check_294b2a91c307_27.mode ↔
      e.scope check_294b2a91c307_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_294b2a91c307_27 e = .yes ∧ e.actionRecord check_294b2a91c307_27.action = .yes) ∧
    (review check_294b2a91c307_27 e = .unused ↔
      e.scope check_294b2a91c307_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_294b2a91c307_27 e, unused_iff check_294b2a91c307_27 e⟩
example : tests check_294b2a91c307_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第五十七条（节选）　省人民代表大会认为必要的时候，可以组织关于特定问题的调查委员会。
可选行为记录
-/
def check_294b2a91c307_57 : Rule :=
  ⟨"省人民代表大会认为必要的时候，", "组织关于特定问题的调查委员会", .ordinary⟩
theorem rule_294b2a91c307_57 (e : Evidence) :
    (review check_294b2a91c307_57 e = success check_294b2a91c307_57.mode ↔
      e.scope check_294b2a91c307_57.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_294b2a91c307_57 e = .yes ∧ e.actionRecord check_294b2a91c307_57.action = .yes) ∧
    (review check_294b2a91c307_57 e = .unused ↔
      e.scope check_294b2a91c307_57.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_294b2a91c307_57 e, unused_iff check_294b2a91c307_57 e⟩
example : tests check_294b2a91c307_57 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第三条（节选）　人民调解委员会调解公民、法人和其他组织之间具有民事权利义务内容的纠纷，以及其他依法可以调解的民间纠纷。
可选行为记录
-/
def check_1ea037ef26d3_3 : Rule :=
  ⟨"人民调解委员会调解公民、法人和其他组织之间具有民事权利义务内容的纠纷，以及其他依法", "调解的民间纠纷", .ordinary⟩
theorem rule_1ea037ef26d3_3 (e : Evidence) :
    (review check_1ea037ef26d3_3 e = success check_1ea037ef26d3_3.mode ↔
      e.scope check_1ea037ef26d3_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1ea037ef26d3_3 e = .yes ∧ e.actionRecord check_1ea037ef26d3_3.action = .yes) ∧
    (review check_1ea037ef26d3_3 e = .unused ↔
      e.scope check_1ea037ef26d3_3.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1ea037ef26d3_3 e, unused_iff check_1ea037ef26d3_3 e⟩
example : tests check_1ea037ef26d3_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文节选
第十五条（节选）　在小企业比较集中的区域，可以由乡镇、街道、村、社区、开发区、工业园区工会等区域工会或者县级以下行业工会，组织企业职工，通过召开区域或者行业职工代表大会，开展民主管理活动。
可选行为记录
-/
def check_ae37a3ab3520_15 : Rule :=
  ⟨"在小企业比较集中的区域，", "由乡镇、街道、村、社区、开发区、工业园区工会等区域工会或者县级以下行业工会，组织企业职工，通过召开区域或者行业职工代表大会，开展民主管理活动", .ordinary⟩
theorem rule_ae37a3ab3520_15 (e : Evidence) :
    (review check_ae37a3ab3520_15 e = success check_ae37a3ab3520_15.mode ↔
      e.scope check_ae37a3ab3520_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ae37a3ab3520_15 e = .yes ∧ e.actionRecord check_ae37a3ab3520_15.action = .yes) ∧
    (review check_ae37a3ab3520_15 e = .unused ↔
      e.scope check_ae37a3ab3520_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ae37a3ab3520_15 e, unused_iff check_ae37a3ab3520_15 e⟩
example : tests check_ae37a3ab3520_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文节选
第十八条（节选）　其他有限责任公司和股份有限公司的董事会中，可以有职工董事。
可选行为记录
-/
def check_ae37a3ab3520_18 : Rule :=
  ⟨"其他有限责任公司和股份有限公司的董事会中，", "有职工董事", .ordinary⟩
theorem rule_ae37a3ab3520_18 (e : Evidence) :
    (review check_ae37a3ab3520_18 e = success check_ae37a3ab3520_18.mode ↔
      e.scope check_ae37a3ab3520_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ae37a3ab3520_18 e = .yes ∧ e.actionRecord check_ae37a3ab3520_18.action = .yes) ∧
    (review check_ae37a3ab3520_18 e = .unused ↔
      e.scope check_ae37a3ab3520_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ae37a3ab3520_18 e, unused_iff check_ae37a3ab3520_18 e⟩
example : tests check_ae37a3ab3520_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第七十七条（节选）　县级以上地方人民代表大会常务委员会可以采取听取专项工作报告、执法检查、质询、询问或者组织代表视察等方式，对本地区优化营商环境工作进行监督。
可选行为记录
-/
def check_db1269d466ad_77 : Rule :=
  ⟨"县级以上地方人民代表大会常务委员会", "采取听取专项工作报告、执法检查、质询、询问或者组织代表视察等方式，对本地区优化营商环境工作进行监督", .ordinary⟩
theorem rule_db1269d466ad_77 (e : Evidence) :
    (review check_db1269d466ad_77 e = success check_db1269d466ad_77.mode ↔
      e.scope check_db1269d466ad_77.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_db1269d466ad_77 e = .yes ∧ e.actionRecord check_db1269d466ad_77.action = .yes) ∧
    (review check_db1269d466ad_77 e = .unused ↔
      e.scope check_db1269d466ad_77.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_db1269d466ad_77 e, unused_iff check_db1269d466ad_77 e⟩
example : tests check_db1269d466ad_77 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第三十八条（节选）　与政务服务事项相关联的业务，可以引入一体化在线政务服务平台和政务服务大厅办理，为申请人提供便利的关联服务。
可选行为记录
-/
def check_7f9882335c0b_38 : Rule :=
  ⟨"与政务服务事项相关联的业务，", "引入一体化在线政务服务平台和政务服务大厅办理，为申请人提供便利的关联服务", .ordinary⟩
theorem rule_7f9882335c0b_38 (e : Evidence) :
    (review check_7f9882335c0b_38 e = success check_7f9882335c0b_38.mode ↔
      e.scope check_7f9882335c0b_38.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7f9882335c0b_38 e = .yes ∧ e.actionRecord check_7f9882335c0b_38.action = .yes) ∧
    (review check_7f9882335c0b_38 e = .unused ↔
      e.scope check_7f9882335c0b_38.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7f9882335c0b_38 e, unused_iff check_7f9882335c0b_38 e⟩
example : tests check_7f9882335c0b_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文节选
第十八条（节选）　台湾同胞投资者对投资获得的合法利润、股息、利息、租金、特许权使用费、清算后的资金和其他合法收入，可以依法自主处置。
可选行为记录
-/
def check_0ceedc21338d_18 : Rule :=
  ⟨"台湾同胞投资者对投资获得的合法利润、股息、利息、租金、特许权使用费、清算后的资金和其他合法收入，", "依法自主处置", .ordinary⟩
theorem rule_0ceedc21338d_18 (e : Evidence) :
    (review check_0ceedc21338d_18 e = success check_0ceedc21338d_18.mode ↔
      e.scope check_0ceedc21338d_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0ceedc21338d_18 e = .yes ∧ e.actionRecord check_0ceedc21338d_18.action = .yes) ∧
    (review check_0ceedc21338d_18 e = .unused ↔
      e.scope check_0ceedc21338d_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0ceedc21338d_18 e, unused_iff check_0ceedc21338d_18 e⟩
example : tests check_0ceedc21338d_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第三十六条（节选）　港澳投资企业、个体工商户中的港澳职工的工资收入和其他合法收入，可以依法自由汇出。
可选行为记录
-/
def check_9387840c209b_36 : Rule :=
  ⟨"港澳投资企业、个体工商户中的港澳职工的工资收入和其他合法收入，", "依法自由汇出", .ordinary⟩
theorem rule_9387840c209b_36 (e : Evidence) :
    (review check_9387840c209b_36 e = success check_9387840c209b_36.mode ↔
      e.scope check_9387840c209b_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9387840c209b_36 e = .yes ∧ e.actionRecord check_9387840c209b_36.action = .yes) ∧
    (review check_9387840c209b_36 e = .unused ↔
      e.scope check_9387840c209b_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9387840c209b_36 e, unused_iff check_9387840c209b_36 e⟩
example : tests check_9387840c209b_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第四十七条（节选）　国家机关办理信访事项时，对生活确有困难的信访人，可以协调有关机关或者机构依照救助制度予以必要的救助。
可选行为记录
-/
def check_b6b5b679d27a_47 : Rule :=
  ⟨"国家机关办理信访事项时，对生活确有困难的信访人，", "协调有关机关或者机构依照救助制度予以必要的救助", .ordinary⟩
theorem rule_b6b5b679d27a_47 (e : Evidence) :
    (review check_b6b5b679d27a_47 e = success check_b6b5b679d27a_47.mode ↔
      e.scope check_b6b5b679d27a_47.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b6b5b679d27a_47 e = .yes ∧ e.actionRecord check_b6b5b679d27a_47.action = .yes) ∧
    (review check_b6b5b679d27a_47 e = .unused ↔
      e.scope check_b6b5b679d27a_47.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b6b5b679d27a_47 e, unused_iff check_b6b5b679d27a_47 e⟩
example : tests check_b6b5b679d27a_47 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第三十四条（节选）　有条件的公共图书馆可以根据读者个性化需求采购图书并提供异地配送借阅服务。
可选行为记录
-/
def check_4e288de2f90d_34 : Rule :=
  ⟨"有条件的公共图书馆", "根据读者个性化需求采购图书并提供异地配送借阅服务", .ordinary⟩
theorem rule_4e288de2f90d_34 (e : Evidence) :
    (review check_4e288de2f90d_34 e = success check_4e288de2f90d_34.mode ↔
      e.scope check_4e288de2f90d_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4e288de2f90d_34 e = .yes ∧ e.actionRecord check_4e288de2f90d_34.action = .yes) ∧
    (review check_4e288de2f90d_34 e = .unused ↔
      e.scope check_4e288de2f90d_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4e288de2f90d_34 e, unused_iff check_4e288de2f90d_34 e⟩
example : tests check_4e288de2f90d_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第十六条（节选）　农民专业合作社根据章程规定或者经成员大会决议，可以对提供管理、技术、信息、购销、商标使用许可等服务的成员支付报酬，对做出突出贡献的成员给予奖励。
可选行为记录
-/
def check_fdf7ffda665f_16 : Rule :=
  ⟨"农民专业合作社根据章程规定或者经成员大会决议，", "对提供管理、技术、信息、购销、商标使用许可等服务的成员支付报酬，对做出突出贡献的成员给予奖励", .ordinary⟩
theorem rule_fdf7ffda665f_16 (e : Evidence) :
    (review check_fdf7ffda665f_16 e = success check_fdf7ffda665f_16.mode ↔
      e.scope check_fdf7ffda665f_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fdf7ffda665f_16 e = .yes ∧ e.actionRecord check_fdf7ffda665f_16.action = .yes) ∧
    (review check_fdf7ffda665f_16 e = .unused ↔
      e.scope check_fdf7ffda665f_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fdf7ffda665f_16 e, unused_iff check_fdf7ffda665f_16 e⟩
example : tests check_fdf7ffda665f_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第十九条（节选）　专业性较强的地方性法规，可以吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织等起草。
可选行为记录
-/
def check_b6c8d2f959a6_19 : Rule :=
  ⟨"专业性较强的地方性法规，", "吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织等起草", .ordinary⟩
theorem rule_b6c8d2f959a6_19 (e : Evidence) :
    (review check_b6c8d2f959a6_19 e = success check_b6c8d2f959a6_19.mode ↔
      e.scope check_b6c8d2f959a6_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b6c8d2f959a6_19 e = .yes ∧ e.actionRecord check_b6c8d2f959a6_19.action = .yes) ∧
    (review check_b6c8d2f959a6_19 e = .unused ↔
      e.scope check_b6c8d2f959a6_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b6c8d2f959a6_19 e, unused_iff check_b6c8d2f959a6_19 e⟩
example : tests check_b6c8d2f959a6_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第五十五条（节选）　拟提请常务委员会会议审议通过的地方性法规案，经常务委员会会议审议后，仍有重大问题需要进一步论证、协商的，由主任会议提出，经联组会议或者全体会议同意，可以暂不付表决，交法制委员会和有关专门委员会、常务委员会工作机构进一步审议或者审查。
暂缓表决记录
-/
def check_b6c8d2f959a6_55 : Rule :=
  ⟨"拟提请常务委员会会议审议通过的地方性法规案，经常务委员会会议审议后，仍有重大问题需要进一步论证、协商的，由主任会议提出，经联组会议或者全体会议同意，", "暂不付表决，交法制委员会和有关专门委员会、常务委员会工作机构进一步审议或者审查", .deferVote⟩
theorem rule_b6c8d2f959a6_55 (e : Evidence) :
    (review check_b6c8d2f959a6_55 e = success check_b6c8d2f959a6_55.mode ↔
      e.scope check_b6c8d2f959a6_55.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b6c8d2f959a6_55 e = .yes ∧ e.actionRecord check_b6c8d2f959a6_55.action = .yes) ∧
    (review check_b6c8d2f959a6_55 e = .unused ↔
      e.scope check_b6c8d2f959a6_55.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b6c8d2f959a6_55 e, unused_iff check_b6c8d2f959a6_55 e⟩
example : tests check_b6c8d2f959a6_55 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第七十九条（节选）　省人民代表大会及其常务委员会根据贯彻实施长江经济带、大运河文化带等国家战略以及协同治理的需要，可以与长三角区域外的其他省、自治区、直辖市人民代表大会及其常务委员会协同制定地方性法规。
可选行为记录
-/
def check_b6c8d2f959a6_79 : Rule :=
  ⟨"省人民代表大会及其常务委员会根据贯彻实施长江经济带、大运河文化带等国家战略以及协同治理的需要，", "与长三角区域外的其他省、自治区、直辖市人民代表大会及其常务委员会协同制定地方性法规", .ordinary⟩
theorem rule_b6c8d2f959a6_79 (e : Evidence) :
    (review check_b6c8d2f959a6_79 e = success check_b6c8d2f959a6_79.mode ↔
      e.scope check_b6c8d2f959a6_79.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b6c8d2f959a6_79 e = .yes ∧ e.actionRecord check_b6c8d2f959a6_79.action = .yes) ∧
    (review check_b6c8d2f959a6_79 e = .unused ↔
      e.scope check_b6c8d2f959a6_79.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b6c8d2f959a6_79 e, unused_iff check_b6c8d2f959a6_79 e⟩
example : tests check_b6c8d2f959a6_79 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第十二条（节选）　省级历史文化名镇、历史文化保护区的申报，必要时也可以直接由省城乡规划主管部门、省文物行政主管部门联合提出，报省人民政府核准公布。
可选行为记录
-/
def check_2890a8c09f0c_12 : Rule :=
  ⟨"省级历史文化名镇、历史文化保护区的申报，必要时也", "直接由省城乡规划主管部门、省文物行政主管部门联合提出，报省人民政府核准公布", .ordinary⟩
theorem rule_2890a8c09f0c_12 (e : Evidence) :
    (review check_2890a8c09f0c_12 e = success check_2890a8c09f0c_12.mode ↔
      e.scope check_2890a8c09f0c_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2890a8c09f0c_12 e = .yes ∧ e.actionRecord check_2890a8c09f0c_12.action = .yes) ∧
    (review check_2890a8c09f0c_12 e = .unused ↔
      e.scope check_2890a8c09f0c_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2890a8c09f0c_12 e, unused_iff check_2890a8c09f0c_12 e⟩
example : tests check_2890a8c09f0c_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第四十三条（节选）　奖励金额可以折算为出资比例，受奖励人按照出资比例分享收益。
可选行为记录
-/
def check_84326c0042c0_43 : Rule :=
  ⟨"奖励金额", "折算为出资比例，受奖励人按照出资比例分享收益", .ordinary⟩
theorem rule_84326c0042c0_43 (e : Evidence) :
    (review check_84326c0042c0_43 e = success check_84326c0042c0_43.mode ↔
      e.scope check_84326c0042c0_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_84326c0042c0_43 e = .yes ∧ e.actionRecord check_84326c0042c0_43.action = .yes) ∧
    (review check_84326c0042c0_43 e = .unused ↔
      e.scope check_84326c0042c0_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_84326c0042c0_43 e, unused_iff check_84326c0042c0_43 e⟩
example : tests check_84326c0042c0_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第三十二条（节选）　备案审查工作机构可以向审查建议提出人了解有关情况，要求审查建议提出人补充有关材料。
可选行为记录
-/
def check_9e5d8d8cfb92_32 : Rule :=
  ⟨"备案审查工作机构", "向审查建议提出人了解有关情况，要求审查建议提出人补充有关材料", .ordinary⟩
theorem rule_9e5d8d8cfb92_32 (e : Evidence) :
    (review check_9e5d8d8cfb92_32 e = success check_9e5d8d8cfb92_32.mode ↔
      e.scope check_9e5d8d8cfb92_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9e5d8d8cfb92_32 e = .yes ∧ e.actionRecord check_9e5d8d8cfb92_32.action = .yes) ∧
    (review check_9e5d8d8cfb92_32 e = .unused ↔
      e.scope check_9e5d8d8cfb92_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9e5d8d8cfb92_32 e, unused_iff check_9e5d8d8cfb92_32 e⟩
example : tests check_9e5d8d8cfb92_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第五十六条（节选）　各级人民代表大会常务委员会或者其主任会议可以根据本条例规定，对本级人民代表大会常务委员会备案审查职责分工、工作程序等作出具体规定。
可选行为记录
-/
def check_9e5d8d8cfb92_56 : Rule :=
  ⟨"各级人民代表大会常务委员会或者其主任会议", "根据本条例规定，对本级人民代表大会常务委员会备案审查职责分工、工作程序等作出具体规定", .ordinary⟩
theorem rule_9e5d8d8cfb92_56 (e : Evidence) :
    (review check_9e5d8d8cfb92_56 e = success check_9e5d8d8cfb92_56.mode ↔
      e.scope check_9e5d8d8cfb92_56.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9e5d8d8cfb92_56 e = .yes ∧ e.actionRecord check_9e5d8d8cfb92_56.action = .yes) ∧
    (review check_9e5d8d8cfb92_56 e = .unused ↔
      e.scope check_9e5d8d8cfb92_56.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9e5d8d8cfb92_56 e, unused_iff check_9e5d8d8cfb92_56 e⟩
example : tests check_9e5d8d8cfb92_56 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第十二条（节选）　经县级选举委员会批准，可以按街道、机关、企业事业系统、各类开发区等设立选举工作领导小组，组织所辖选区的县级人民代表大会代表的选举工作。
可选行为记录
-/
def check_85a0262c198f_12 : Rule :=
  ⟨"经县级选举委员会批准，", "按街道、机关、企业事业系统、各类开发区等设立选举工作领导小组，组织所辖选区的县级人民代表大会代表的选举工作", .ordinary⟩
theorem rule_85a0262c198f_12 (e : Evidence) :
    (review check_85a0262c198f_12 e = success check_85a0262c198f_12.mode ↔
      e.scope check_85a0262c198f_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_85a0262c198f_12 e = .yes ∧ e.actionRecord check_85a0262c198f_12.action = .yes) ∧
    (review check_85a0262c198f_12 e = .unused ↔
      e.scope check_85a0262c198f_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_85a0262c198f_12 e, unused_iff check_85a0262c198f_12 e⟩
example : tests check_85a0262c198f_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第三十九条（节选）　设区的市可以对相关前期工作制定具体规范。
可选行为记录
-/
def check_9ab3ca9b6267_39 : Rule :=
  ⟨"设区的市", "对相关前期工作制定具体规范", .ordinary⟩
theorem rule_9ab3ca9b6267_39 (e : Evidence) :
    (review check_9ab3ca9b6267_39 e = success check_9ab3ca9b6267_39.mode ↔
      e.scope check_9ab3ca9b6267_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9ab3ca9b6267_39 e = .yes ∧ e.actionRecord check_9ab3ca9b6267_39.action = .yes) ∧
    (review check_9ab3ca9b6267_39 e = .unused ↔
      e.scope check_9ab3ca9b6267_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9ab3ca9b6267_39 e, unused_iff check_9ab3ca9b6267_39 e⟩
example : tests check_9ab3ca9b6267_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第三十六条（节选）　地方金融组织无法消除重大金融风险并且不具备继续经营能力的，批准机关可以依法注销相关金融业务许可证件或者终止相关金融业务经营资格。
可选行为记录
-/
def check_76758f2bcbd7_36 : Rule :=
  ⟨"地方金融组织无法消除重大金融风险并且不具备继续经营能力的，批准机关", "依法注销相关金融业务许可证件或者终止相关金融业务经营资格", .ordinary⟩
theorem rule_76758f2bcbd7_36 (e : Evidence) :
    (review check_76758f2bcbd7_36 e = success check_76758f2bcbd7_36.mode ↔
      e.scope check_76758f2bcbd7_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_76758f2bcbd7_36 e = .yes ∧ e.actionRecord check_76758f2bcbd7_36.action = .yes) ∧
    (review check_76758f2bcbd7_36 e = .unused ↔
      e.scope check_76758f2bcbd7_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_76758f2bcbd7_36 e, unused_iff check_76758f2bcbd7_36 e⟩
example : tests check_76758f2bcbd7_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第六十四条（节选）　省人民政府可以根据本条例和国家有关规定，就地方金融组织的监督管理、风险处置等制定实施细则。
可选行为记录
-/
def check_76758f2bcbd7_64 : Rule :=
  ⟨"省人民政府", "根据本条例和国家有关规定，就地方金融组织的监督管理、风险处置等制定实施细则", .ordinary⟩
theorem rule_76758f2bcbd7_64 (e : Evidence) :
    (review check_76758f2bcbd7_64 e = success check_76758f2bcbd7_64.mode ↔
      e.scope check_76758f2bcbd7_64.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_76758f2bcbd7_64 e = .yes ∧ e.actionRecord check_76758f2bcbd7_64.action = .yes) ∧
    (review check_76758f2bcbd7_64 e = .unused ↔
      e.scope check_76758f2bcbd7_64.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_76758f2bcbd7_64 e, unused_iff check_76758f2bcbd7_64 e⟩
example : tests check_76758f2bcbd7_64 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第五十三条（节选）　以宗教教职人员身份来访的外国人，经省宗教团体邀请，可以在依法登记的宗教活动场所讲经、讲道。
可选行为记录
-/
def check_35d9f85b351c_53 : Rule :=
  ⟨"以宗教教职人员身份来访的外国人，经省宗教团体邀请，", "在依法登记的宗教活动场所讲经、讲道", .ordinary⟩
theorem rule_35d9f85b351c_53 (e : Evidence) :
    (review check_35d9f85b351c_53 e = success check_35d9f85b351c_53.mode ↔
      e.scope check_35d9f85b351c_53.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_35d9f85b351c_53 e = .yes ∧ e.actionRecord check_35d9f85b351c_53.action = .yes) ∧
    (review check_35d9f85b351c_53 e = .unused ↔
      e.scope check_35d9f85b351c_53.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_35d9f85b351c_53 e, unused_iff check_35d9f85b351c_53 e⟩
example : tests check_35d9f85b351c_53 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第三十一条（节选）　有条件的地方，可以推行小班化教学。
可选行为记录
-/
def check_d8eb20f487d2_31 : Rule :=
  ⟨"有条件的地方，", "推行小班化教学", .ordinary⟩
theorem rule_d8eb20f487d2_31 (e : Evidence) :
    (review check_d8eb20f487d2_31 e = success check_d8eb20f487d2_31.mode ↔
      e.scope check_d8eb20f487d2_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d8eb20f487d2_31 e = .yes ∧ e.actionRecord check_d8eb20f487d2_31.action = .yes) ∧
    (review check_d8eb20f487d2_31 e = .unused ↔
      e.scope check_d8eb20f487d2_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d8eb20f487d2_31 e, unused_iff check_d8eb20f487d2_31 e⟩
example : tests check_d8eb20f487d2_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第六十三条（节选）　实施职业资格、职业技能等级与相应职称比照认定制度，取得相应职业高级工、技师、高级技师职业资格，可以直接申报工程技术系列助理工程师、工程师、高级工程师资格。
可选行为记录
-/
def check_496d2491ef89_63 : Rule :=
  ⟨"实施职业资格、职业技能等级与相应职称比照认定制度，取得相应职业高级工、技师、高级技师职业资格，", "直接申报工程技术系列助理工程师、工程师、高级工程师资格", .ordinary⟩
theorem rule_496d2491ef89_63 (e : Evidence) :
    (review check_496d2491ef89_63 e = success check_496d2491ef89_63.mode ↔
      e.scope check_496d2491ef89_63.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_496d2491ef89_63 e = .yes ∧ e.actionRecord check_496d2491ef89_63.action = .yes) ∧
    (review check_496d2491ef89_63 e = .unused ↔
      e.scope check_496d2491ef89_63.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_496d2491ef89_63 e, unused_iff check_496d2491ef89_63 e⟩
example : tests check_496d2491ef89_63 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第五十一条（节选）　技术要求复杂的工程建设、货物采购项目以及服务采购项目，一般可以采用综合评估法。
可选行为记录
-/
def check_1f012bf1d8d5_51 : Rule :=
  ⟨"技术要求复杂的工程建设、货物采购项目以及服务采购项目，一般", "采用综合评估法", .ordinary⟩
theorem rule_1f012bf1d8d5_51 (e : Evidence) :
    (review check_1f012bf1d8d5_51 e = success check_1f012bf1d8d5_51.mode ↔
      e.scope check_1f012bf1d8d5_51.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1f012bf1d8d5_51 e = .yes ∧ e.actionRecord check_1f012bf1d8d5_51.action = .yes) ∧
    (review check_1f012bf1d8d5_51 e = .unused ↔
      e.scope check_1f012bf1d8d5_51.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1f012bf1d8d5_51 e, unused_iff check_1f012bf1d8d5_51 e⟩
example : tests check_1f012bf1d8d5_51 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843128b1600d76
原文节选
第十四条（节选）　长三角区域社会保障卡持卡人可以凭社会保障卡享受公共图书馆入馆借阅、博物馆入馆参观、旅游景区入园游览等文旅场所便利服务。
可选行为记录
-/
def check_a0f37e75dc86_14 : Rule :=
  ⟨"长三角区域社会保障卡持卡人", "凭社会保障卡享受公共图书馆入馆借阅、博物馆入馆参观、旅游景区入园游览等文旅场所便利服务", .ordinary⟩
theorem rule_a0f37e75dc86_14 (e : Evidence) :
    (review check_a0f37e75dc86_14 e = success check_a0f37e75dc86_14.mode ↔
      e.scope check_a0f37e75dc86_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a0f37e75dc86_14 e = .yes ∧ e.actionRecord check_a0f37e75dc86_14.action = .yes) ∧
    (review check_a0f37e75dc86_14 e = .unused ↔
      e.scope check_a0f37e75dc86_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a0f37e75dc86_14 e, unused_iff check_a0f37e75dc86_14 e⟩
example : tests check_a0f37e75dc86_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第十条（节选）　个人、组织对合法持有的数据以及通过加工、分析等形成的数据产品和服务，依法或者依约定享有数据经营权益，可以对其进行交易。
可选行为记录
-/
def check_6b8312be9606_10 : Rule :=
  ⟨"个人、组织对合法持有的数据以及通过加工、分析等形成的数据产品和服务，依法或者依约定享有数据经营权益，", "对其进行交易", .ordinary⟩
theorem rule_6b8312be9606_10 (e : Evidence) :
    (review check_6b8312be9606_10 e = success check_6b8312be9606_10.mode ↔
      e.scope check_6b8312be9606_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6b8312be9606_10 e = .yes ∧ e.actionRecord check_6b8312be9606_10.action = .yes) ∧
    (review check_6b8312be9606_10 e = .unused ↔
      e.scope check_6b8312be9606_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6b8312be9606_10 e, unused_iff check_6b8312be9606_10 e⟩
example : tests check_6b8312be9606_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第五十八条（节选）　县级以上地方人民代表大会常务委员会可以采取听取和审议专项工作报告、执法检查、质询、专题询问、规范性文件备案审查或者组织代表视察等方式，加强对本行政区域内促进民营经济发展工作的监督。
可选行为记录
-/
def check_4db926376db4_58 : Rule :=
  ⟨"县级以上地方人民代表大会常务委员会", "采取听取和审议专项工作报告、执法检查、质询、专题询问、规范性文件备案审查或者组织代表视察等方式，加强对本行政区域内促进民营经济发展工作的监督", .ordinary⟩
theorem rule_4db926376db4_58 (e : Evidence) :
    (review check_4db926376db4_58 e = success check_4db926376db4_58.mode ↔
      e.scope check_4db926376db4_58.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4db926376db4_58 e = .yes ∧ e.actionRecord check_4db926376db4_58.action = .yes) ∧
    (review check_4db926376db4_58 e = .unused ↔
      e.scope check_4db926376db4_58.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4db926376db4_58 e, unused_iff check_4db926376db4_58 e⟩
example : tests check_4db926376db4_58 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第三十八条（节选）　省、设区的市可以根据实际需要，依法设立法律援助基金会。
可选行为记录
-/
def check_32614bfcebe5_38 : Rule :=
  ⟨"省、设区的市", "根据实际需要，依法设立法律援助基金会", .ordinary⟩
theorem rule_32614bfcebe5_38 (e : Evidence) :
    (review check_32614bfcebe5_38 e = success check_32614bfcebe5_38.mode ↔
      e.scope check_32614bfcebe5_38.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_32614bfcebe5_38 e = .yes ∧ e.actionRecord check_32614bfcebe5_38.action = .yes) ∧
    (review check_32614bfcebe5_38 e = .unused ↔
      e.scope check_32614bfcebe5_38.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_32614bfcebe5_38 e, unused_iff check_32614bfcebe5_38 e⟩
example : tests check_32614bfcebe5_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第二十五条（节选）　在确保湿地面积和生态功能稳定的前提下，湿地资源可以合理利用。
可选行为记录
-/
def check_76bd6ac33b75_25 : Rule :=
  ⟨"在确保湿地面积和生态功能稳定的前提下，湿地资源", "合理利用", .ordinary⟩
theorem rule_76bd6ac33b75_25 (e : Evidence) :
    (review check_76bd6ac33b75_25 e = success check_76bd6ac33b75_25.mode ↔
      e.scope check_76bd6ac33b75_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_76bd6ac33b75_25 e = .yes ∧ e.actionRecord check_76bd6ac33b75_25.action = .yes) ∧
    (review check_76bd6ac33b75_25 e = .unused ↔
      e.scope check_76bd6ac33b75_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_76bd6ac33b75_25 e, unused_iff check_76bd6ac33b75_25 e⟩
example : tests check_76bd6ac33b75_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第二十五条（节选）　公园、市民广场、林场、风景游览区等鸟类生息繁衍集中区域，可以设置鸟食台、水浴场等，对野生鸟类进行人工招引和保护。
可选行为记录
-/
def check_cb938474e9d3_25 : Rule :=
  ⟨"公园、市民广场、林场、风景游览区等鸟类生息繁衍集中区域，", "设置鸟食台、水浴场等，对野生鸟类进行人工招引和保护", .ordinary⟩
theorem rule_cb938474e9d3_25 (e : Evidence) :
    (review check_cb938474e9d3_25 e = success check_cb938474e9d3_25.mode ↔
      e.scope check_cb938474e9d3_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_cb938474e9d3_25 e = .yes ∧ e.actionRecord check_cb938474e9d3_25.action = .yes) ∧
    (review check_cb938474e9d3_25 e = .unused ↔
      e.scope check_cb938474e9d3_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_cb938474e9d3_25 e, unused_iff check_cb938474e9d3_25 e⟩
example : tests check_cb938474e9d3_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第十二条（节选）　县级以上地方人民政府可以在重要河道堤防管理范围的相连地域划定堤防安全保护区，并予以公告。
可选行为记录
-/
def check_3744af96fb70_12 : Rule :=
  ⟨"县级以上地方人民政府", "在重要河道堤防管理范围的相连地域划定堤防安全保护区，并予以公告", .ordinary⟩
theorem rule_3744af96fb70_12 (e : Evidence) :
    (review check_3744af96fb70_12 e = success check_3744af96fb70_12.mode ↔
      e.scope check_3744af96fb70_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3744af96fb70_12 e = .yes ∧ e.actionRecord check_3744af96fb70_12.action = .yes) ∧
    (review check_3744af96fb70_12 e = .unused ↔
      e.scope check_3744af96fb70_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3744af96fb70_12 e, unused_iff check_3744af96fb70_12 e⟩
example : tests check_3744af96fb70_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第三十条（节选）　示范区所在地县级以上地方人民政府以及国家高新区管理机构可以根据需要，设立或者参与设立产业技术研究开发机构。
可选行为记录
-/
def check_b469cd6bb122_30 : Rule :=
  ⟨"示范区所在地县级以上地方人民政府以及国家高新区管理机构", "根据需要，设立或者参与设立产业技术研究开发机构", .ordinary⟩
theorem rule_b469cd6bb122_30 (e : Evidence) :
    (review check_b469cd6bb122_30 e = success check_b469cd6bb122_30.mode ↔
      e.scope check_b469cd6bb122_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b469cd6bb122_30 e = .yes ∧ e.actionRecord check_b469cd6bb122_30.action = .yes) ∧
    (review check_b469cd6bb122_30 e = .unused ↔
      e.scope check_b469cd6bb122_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b469cd6bb122_30 e, unused_iff check_b469cd6bb122_30 e⟩
example : tests check_b469cd6bb122_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
