import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第六十二条（节选）　农村集体经济组织及其成员利用闲置宅基地和闲置农房发展乡村产业的，符合规定的宅基地上房屋可以登记作为市场主体的经营场所。
可选行为记录
-/
def check_94f4eb59eabd_62 : Rule :=
  ⟨"农村集体经济组织及其成员利用闲置宅基地和闲置农房发展乡村产业的，符合规定的宅基地上房屋", "登记作为市场主体的经营场所", .ordinary⟩
theorem rule_94f4eb59eabd_62 (e : Evidence) :
    (review check_94f4eb59eabd_62 e = success check_94f4eb59eabd_62.mode ↔
      e.scope check_94f4eb59eabd_62.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_94f4eb59eabd_62 e = .yes ∧ e.actionRecord check_94f4eb59eabd_62.action = .yes) ∧
    (review check_94f4eb59eabd_62 e = .unused ↔
      e.scope check_94f4eb59eabd_62.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_94f4eb59eabd_62 e, unused_iff check_94f4eb59eabd_62 e⟩
example : tests check_94f4eb59eabd_62 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d784e528412d5
原文节选
第十二条（节选）　区人民代表大会常务委员会设立办公室等办事机构和预算、人事代表等工作机构，也可以根据工作需要，设立其他办事机构和工作机构。
可选行为记录
-/
def check_e21a86e8a194_12 : Rule :=
  ⟨"区人民代表大会常务委员会设立办公室等办事机构和预算、人事代表等工作机构，也", "根据工作需要，设立其他办事机构和工作机构", .ordinary⟩
theorem rule_e21a86e8a194_12 (e : Evidence) :
    (review check_e21a86e8a194_12 e = success check_e21a86e8a194_12.mode ↔
      e.scope check_e21a86e8a194_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e21a86e8a194_12 e = .yes ∧ e.actionRecord check_e21a86e8a194_12.action = .yes) ∧
    (review check_e21a86e8a194_12 e = .unused ↔
      e.scope check_e21a86e8a194_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e21a86e8a194_12 e, unused_iff check_e21a86e8a194_12 e⟩
example : tests check_e21a86e8a194_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第二十三条（节选）　市人大常委会及其工作机构根据需要，可以对有关规范性文件组织开展集中清理或者向有关制定机关提出集中清理工作的建议，督促有关方面及时修改或者废止不符合、不衔接、不适应法律法规规定、中央精神、时代要求的规范性文件，并及时制定配套规定。
可选行为记录
-/
def check_5b5b877011dc_23 : Rule :=
  ⟨"市人大常委会及其工作机构根据需要，", "对有关规范性文件组织开展集中清理或者向有关制定机关提出集中清理工作的建议，督促有关方面及时修改或者废止不符合、不衔接、不适应法律法规规定、中央精神、时代要求的规范性文件，并及时制定配套规定", .ordinary⟩
theorem rule_5b5b877011dc_23 (e : Evidence) :
    (review check_5b5b877011dc_23 e = success check_5b5b877011dc_23.mode ↔
      e.scope check_5b5b877011dc_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5b5b877011dc_23 e = .yes ∧ e.actionRecord check_5b5b877011dc_23.action = .yes) ∧
    (review check_5b5b877011dc_23 e = .unused ↔
      e.scope check_5b5b877011dc_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5b5b877011dc_23 e, unused_iff check_5b5b877011dc_23 e⟩
example : tests check_5b5b877011dc_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第三十六条（节选）　反馈采取书面形式，必要时也可以采取口头形式。
可选行为记录
-/
def check_5b5b877011dc_36 : Rule :=
  ⟨"反馈采取书面形式，必要时也", "采取口头形式", .ordinary⟩
theorem rule_5b5b877011dc_36 (e : Evidence) :
    (review check_5b5b877011dc_36 e = success check_5b5b877011dc_36.mode ↔
      e.scope check_5b5b877011dc_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5b5b877011dc_36 e = .yes ∧ e.actionRecord check_5b5b877011dc_36.action = .yes) ∧
    (review check_5b5b877011dc_36 e = .unused ↔
      e.scope check_5b5b877011dc_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5b5b877011dc_36 e, unused_iff check_5b5b877011dc_36 e⟩
example : tests check_5b5b877011dc_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第十九条（节选）　常务委员会的工作机构受主任会议委托，可以代拟议案草案，并向常务委员会全体会议作说明。
可选行为记录
-/
def check_38835c5162f5_19 : Rule :=
  ⟨"常务委员会的工作机构受主任会议委托，", "代拟议案草案，并向常务委员会全体会议作说明", .ordinary⟩
theorem rule_38835c5162f5_19 (e : Evidence) :
    (review check_38835c5162f5_19 e = success check_38835c5162f5_19.mode ↔
      e.scope check_38835c5162f5_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_38835c5162f5_19 e = .yes ∧ e.actionRecord check_38835c5162f5_19.action = .yes) ∧
    (review check_38835c5162f5_19 e = .unused ↔
      e.scope check_38835c5162f5_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_38835c5162f5_19 e, unused_iff check_38835c5162f5_19 e⟩
example : tests check_38835c5162f5_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第二十二条（节选）　提议案机关的负责人或者提议案人可以在常务委员会会议上对议案作补充说明。
可选行为记录
-/
def check_38835c5162f5_22 : Rule :=
  ⟨"提议案机关的负责人或者提议案人", "在常务委员会会议上对议案作补充说明", .ordinary⟩
theorem rule_38835c5162f5_22 (e : Evidence) :
    (review check_38835c5162f5_22 e = success check_38835c5162f5_22.mode ↔
      e.scope check_38835c5162f5_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_38835c5162f5_22 e = .yes ∧ e.actionRecord check_38835c5162f5_22.action = .yes) ∧
    (review check_38835c5162f5_22 e = .unused ↔
      e.scope check_38835c5162f5_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_38835c5162f5_22 e, unused_iff check_38835c5162f5_22 e⟩
example : tests check_38835c5162f5_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第四十二条（节选）　常务委员会认为必要的时候，可以组织关于特定问题的调查委员会，并根据调查委员会的报告，作出相应的决议。
可选行为记录
-/
def check_38835c5162f5_42 : Rule :=
  ⟨"常务委员会认为必要的时候，", "组织关于特定问题的调查委员会，并根据调查委员会的报告，作出相应的决议", .ordinary⟩
theorem rule_38835c5162f5_42 (e : Evidence) :
    (review check_38835c5162f5_42 e = success check_38835c5162f5_42.mode ↔
      e.scope check_38835c5162f5_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_38835c5162f5_42 e = .yes ∧ e.actionRecord check_38835c5162f5_42.action = .yes) ∧
    (review check_38835c5162f5_42 e = .unused ↔
      e.scope check_38835c5162f5_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_38835c5162f5_42 e, unused_iff check_38835c5162f5_42 e⟩
example : tests check_38835c5162f5_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第四十八条（节选）　任免案、撤职案逐人表决，根据情况也可以合并表决。
可选行为记录
-/
def check_38835c5162f5_48 : Rule :=
  ⟨"任免案、撤职案逐人表决，根据情况也", "合并表决", .ordinary⟩
theorem rule_38835c5162f5_48 (e : Evidence) :
    (review check_38835c5162f5_48 e = success check_38835c5162f5_48.mode ↔
      e.scope check_38835c5162f5_48.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_38835c5162f5_48 e = .yes ∧ e.actionRecord check_38835c5162f5_48.action = .yes) ∧
    (review check_38835c5162f5_48 e = .unused ↔
      e.scope check_38835c5162f5_48.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_38835c5162f5_48 e, unused_iff check_38835c5162f5_48 e⟩
example : tests check_38835c5162f5_48 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第十条（节选）　市人民代表大会常务委员会在市人民代表大会会议举行前，可以组织代表研读讨论有关法规草案，征求代表的意见，并通报会议拟讨论的主要事项的有关情况。
可选行为记录
-/
def check_7de648ef3620_10 : Rule :=
  ⟨"市人民代表大会常务委员会在市人民代表大会会议举行前，", "组织代表研读讨论有关法规草案，征求代表的意见，并通报会议拟讨论的主要事项的有关情况", .ordinary⟩
theorem rule_7de648ef3620_10 (e : Evidence) :
    (review check_7de648ef3620_10 e = success check_7de648ef3620_10.mode ↔
      e.scope check_7de648ef3620_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7de648ef3620_10 e = .yes ∧ e.actionRecord check_7de648ef3620_10.action = .yes) ∧
    (review check_7de648ef3620_10 e = .unused ↔
      e.scope check_7de648ef3620_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7de648ef3620_10 e, unused_iff check_7de648ef3620_10 e⟩
example : tests check_7de648ef3620_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第三十六条（节选）　代表十人以上联名，可以对列入会议议程的议案或者准备交付大会表决的决议草案提出书面修正案。
可选行为记录
-/
def check_7de648ef3620_36 : Rule :=
  ⟨"代表十人以上联名，", "对列入会议议程的议案或者准备交付大会表决的决议草案提出书面修正案", .ordinary⟩
theorem rule_7de648ef3620_36 (e : Evidence) :
    (review check_7de648ef3620_36 e = success check_7de648ef3620_36.mode ↔
      e.scope check_7de648ef3620_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7de648ef3620_36 e = .yes ∧ e.actionRecord check_7de648ef3620_36.action = .yes) ∧
    (review check_7de648ef3620_36 e = .unused ↔
      e.scope check_7de648ef3620_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7de648ef3620_36 e, unused_iff check_7de648ef3620_36 e⟩
example : tests check_7de648ef3620_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第六十六条（节选）　市人民代表大会认为必要的时候，可以组织关于特定问题的调查委员会。
可选行为记录
-/
def check_7de648ef3620_66 : Rule :=
  ⟨"市人民代表大会认为必要的时候，", "组织关于特定问题的调查委员会", .ordinary⟩
theorem rule_7de648ef3620_66 (e : Evidence) :
    (review check_7de648ef3620_66 e = success check_7de648ef3620_66.mode ↔
      e.scope check_7de648ef3620_66.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7de648ef3620_66 e = .yes ∧ e.actionRecord check_7de648ef3620_66.action = .yes) ∧
    (review check_7de648ef3620_66 e = .unused ↔
      e.scope check_7de648ef3620_66.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7de648ef3620_66 e, unused_iff check_7de648ef3620_66 e⟩
example : tests check_7de648ef3620_66 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第十条（节选）　国家市场准入负面清单以外的领域，各类市场主体均可以依法平等进入。
可选行为记录
-/
def check_9f983cac7d49_10 : Rule :=
  ⟨"国家市场准入负面清单以外的领域，各类市场主体均", "依法平等进入", .ordinary⟩
theorem rule_9f983cac7d49_10 (e : Evidence) :
    (review check_9f983cac7d49_10 e = success check_9f983cac7d49_10.mode ↔
      e.scope check_9f983cac7d49_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9f983cac7d49_10 e = .yes ∧ e.actionRecord check_9f983cac7d49_10.action = .yes) ∧
    (review check_9f983cac7d49_10 e = .unused ↔
      e.scope check_9f983cac7d49_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9f983cac7d49_10 e, unused_iff check_9f983cac7d49_10 e⟩
example : tests check_9f983cac7d49_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文节选
第十三条（节选）　中小企业因生产特点、工作特殊需要等原因，经与职工协商可以向人力资源社会保障行政管理部门申请实行不定时工作制或者综合计算工时制。
可选行为记录
-/
def check_475433db1909_13 : Rule :=
  ⟨"中小企业因生产特点、工作特殊需要等原因，经与职工协商", "向人力资源社会保障行政管理部门申请实行不定时工作制或者综合计算工时制", .ordinary⟩
theorem rule_475433db1909_13 (e : Evidence) :
    (review check_475433db1909_13 e = success check_475433db1909_13.mode ↔
      e.scope check_475433db1909_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_475433db1909_13 e = .yes ∧ e.actionRecord check_475433db1909_13.action = .yes) ∧
    (review check_475433db1909_13 e = .unused ↔
      e.scope check_475433db1909_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_475433db1909_13 e, unused_iff check_475433db1909_13 e⟩
example : tests check_475433db1909_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第五十二条（节选）　人民检察院在办理案件过程中，对符合法定条件的案件，可以主持调解，或者建议当事人采取和解、向调解组织申请调解等方式化解矛盾纠纷。
可选行为记录
-/
def check_6fc2556db1f8_52 : Rule :=
  ⟨"人民检察院在办理案件过程中，对符合法定条件的案件，", "主持调解，或者建议当事人采取和解、向调解组织申请调解等方式化解矛盾纠纷", .ordinary⟩
theorem rule_6fc2556db1f8_52 (e : Evidence) :
    (review check_6fc2556db1f8_52 e = success check_6fc2556db1f8_52.mode ↔
      e.scope check_6fc2556db1f8_52.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6fc2556db1f8_52 e = .yes ∧ e.actionRecord check_6fc2556db1f8_52.action = .yes) ∧
    (review check_6fc2556db1f8_52 e = .unused ↔
      e.scope check_6fc2556db1f8_52.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6fc2556db1f8_52 e, unused_iff check_6fc2556db1f8_52 e⟩
example : tests check_6fc2556db1f8_52 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第六十二条（节选）　公证机构可以依据当事人申请或者人民法院委派、委托，依法对有关事实进行核实，对矛盾纠纷进行调解。
可选行为记录
-/
def check_6fc2556db1f8_62 : Rule :=
  ⟨"公证机构", "依据当事人申请或者人民法院委派、委托，依法对有关事实进行核实，对矛盾纠纷进行调解", .ordinary⟩
theorem rule_6fc2556db1f8_62 (e : Evidence) :
    (review check_6fc2556db1f8_62 e = success check_6fc2556db1f8_62.mode ↔
      e.scope check_6fc2556db1f8_62.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6fc2556db1f8_62 e = .yes ∧ e.actionRecord check_6fc2556db1f8_62.action = .yes) ∧
    (review check_6fc2556db1f8_62 e = .unused ↔
      e.scope check_6fc2556db1f8_62.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6fc2556db1f8_62 e, unused_iff check_6fc2556db1f8_62 e⟩
example : tests check_6fc2556db1f8_62 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第八条（节选）　研发机构、高等院校可以委托独立的专业服务机构，开展科技成果转化工作。
可选委托记录
-/
def check_b064a02fb8d5_8 : Rule :=
  ⟨"研发机构、高等院校", "委托独立的专业服务机构，开展科技成果转化工作", .delegate⟩
theorem rule_b064a02fb8d5_8 (e : Evidence) :
    (review check_b064a02fb8d5_8 e = success check_b064a02fb8d5_8.mode ↔
      e.scope check_b064a02fb8d5_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b064a02fb8d5_8 e = .yes ∧ e.actionRecord check_b064a02fb8d5_8.action = .yes) ∧
    (review check_b064a02fb8d5_8 e = .unused ↔
      e.scope check_b064a02fb8d5_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b064a02fb8d5_8 e, unused_iff check_b064a02fb8d5_8 e⟩
example : tests check_b064a02fb8d5_8 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文节选
第十一条（节选）　农村集体资产份额可以依法继承。
可选行为记录
-/
def check_9bb66f7a66d1_11 : Rule :=
  ⟨"农村集体资产份额", "依法继承", .ordinary⟩
theorem rule_9bb66f7a66d1_11 (e : Evidence) :
    (review check_9bb66f7a66d1_11 e = success check_9bb66f7a66d1_11.mode ↔
      e.scope check_9bb66f7a66d1_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9bb66f7a66d1_11 e = .yes ∧ e.actionRecord check_9bb66f7a66d1_11.action = .yes) ∧
    (review check_9bb66f7a66d1_11 e = .unused ↔
      e.scope check_9bb66f7a66d1_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9bb66f7a66d1_11 e, unused_iff check_9bb66f7a66d1_11 e⟩
example : tests check_9bb66f7a66d1_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第六十五条（节选）　市人民代表大会及其常务委员会根据需要可以与长三角区域外的其他省、自治区、直辖市人民代表大会及其常务委员会协同制定地方性法规。
可选行为记录
-/
def check_46784262d050_65 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据需要", "与长三角区域外的其他省、自治区、直辖市人民代表大会及其常务委员会协同制定地方性法规", .ordinary⟩
theorem rule_46784262d050_65 (e : Evidence) :
    (review check_46784262d050_65 e = success check_46784262d050_65.mode ↔
      e.scope check_46784262d050_65.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_46784262d050_65 e = .yes ∧ e.actionRecord check_46784262d050_65.action = .yes) ∧
    (review check_46784262d050_65 e = .unused ↔
      e.scope check_46784262d050_65.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_46784262d050_65 e, unused_iff check_46784262d050_65 e⟩
example : tests check_46784262d050_65 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第十四条（节选）　具备多种身份的人员，按照可以享受的最高标准给予补贴。
可选行为记录
-/
def check_ce5b2d44e722_14 : Rule :=
  ⟨"具备多种身份的人员，按照", "享受的最高标准给予补贴", .ordinary⟩
theorem rule_ce5b2d44e722_14 (e : Evidence) :
    (review check_ce5b2d44e722_14 e = success check_ce5b2d44e722_14.mode ↔
      e.scope check_ce5b2d44e722_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ce5b2d44e722_14 e = .yes ∧ e.actionRecord check_ce5b2d44e722_14.action = .yes) ∧
    (review check_ce5b2d44e722_14 e = .unused ↔
      e.scope check_ce5b2d44e722_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ce5b2d44e722_14 e, unused_iff check_ce5b2d44e722_14 e⟩
example : tests check_ce5b2d44e722_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第九条（节选）　历史建筑集中成片，建筑样式、空间格局和街区景观较完整地体现上海某一历史时期地域文化特点的地区，可以确定为历史文化风貌区。
可选行为记录
-/
def check_2fb566997ab1_9 : Rule :=
  ⟨"历史建筑集中成片，建筑样式、空间格局和街区景观较完整地体现上海某一历史时期地域文化特点的地区，", "确定为历史文化风貌区", .ordinary⟩
theorem rule_2fb566997ab1_9 (e : Evidence) :
    (review check_2fb566997ab1_9 e = success check_2fb566997ab1_9.mode ↔
      e.scope check_2fb566997ab1_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2fb566997ab1_9 e = .yes ∧ e.actionRecord check_2fb566997ab1_9.action = .yes) ∧
    (review check_2fb566997ab1_9 e = .unused ↔
      e.scope check_2fb566997ab1_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2fb566997ab1_9 e, unused_iff check_2fb566997ab1_9 e⟩
example : tests check_2fb566997ab1_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市台湾同胞投资权益保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026
原文节选
第十五条（节选）　台湾同胞投资企业可以按照有关规定利用其存量房屋和土地，兴办信息服务业、研发设计、创意产业等现代服务行业。
可选行为记录
-/
def check_be7c0a20b66a_15 : Rule :=
  ⟨"台湾同胞投资企业", "按照有关规定利用其存量房屋和土地，兴办信息服务业、研发设计、创意产业等现代服务行业", .ordinary⟩
theorem rule_be7c0a20b66a_15 (e : Evidence) :
    (review check_be7c0a20b66a_15 e = success check_be7c0a20b66a_15.mode ↔
      e.scope check_be7c0a20b66a_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_be7c0a20b66a_15 e = .yes ∧ e.actionRecord check_be7c0a20b66a_15.action = .yes) ∧
    (review check_be7c0a20b66a_15 e = .unused ↔
      e.scope check_be7c0a20b66a_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_be7c0a20b66a_15 e, unused_iff check_be7c0a20b66a_15 e⟩
example : tests check_be7c0a20b66a_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第二十三条（节选）　专项工作报告由人民政府、监察委员会、人民法院或者人民检察院的负责人向常务委员会报告，人民政府也可以委托有关部门负责人向常务委员会报告。
可选委托记录
-/
def check_c63def2813fc_23 : Rule :=
  ⟨"专项工作报告由人民政府、监察委员会、人民法院或者人民检察院的负责人向常务委员会报告，人民政府也", "委托有关部门负责人向常务委员会报告", .delegate⟩
theorem rule_c63def2813fc_23 (e : Evidence) :
    (review check_c63def2813fc_23 e = success check_c63def2813fc_23.mode ↔
      e.scope check_c63def2813fc_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c63def2813fc_23 e = .yes ∧ e.actionRecord check_c63def2813fc_23.action = .yes) ∧
    (review check_c63def2813fc_23 e = .unused ↔
      e.scope check_c63def2813fc_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c63def2813fc_23 e, unused_iff check_c63def2813fc_23 e⟩
example : tests check_c63def2813fc_23 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第五十五条（节选）　常务委员会开展专题询问前，有关专门委员会或者常务委员会有关工作机构可以围绕专题询问议题深入开展调查研究，提出调查研究报告，梳理汇总问题清单，并将报告和汇总的有关方面意见及时发给常务委员会组成人员参考。
可选行为记录
-/
def check_c63def2813fc_55 : Rule :=
  ⟨"常务委员会开展专题询问前，有关专门委员会或者常务委员会有关工作机构", "围绕专题询问议题深入开展调查研究，提出调查研究报告，梳理汇总问题清单，并将报告和汇总的有关方面意见及时发给常务委员会组成人员参考", .ordinary⟩
theorem rule_c63def2813fc_55 (e : Evidence) :
    (review check_c63def2813fc_55 e = success check_c63def2813fc_55.mode ↔
      e.scope check_c63def2813fc_55.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c63def2813fc_55 e = .yes ∧ e.actionRecord check_c63def2813fc_55.action = .yes) ∧
    (review check_c63def2813fc_55 e = .unused ↔
      e.scope check_c63def2813fc_55.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c63def2813fc_55 e, unused_iff check_c63def2813fc_55 e⟩
example : tests check_c63def2813fc_55 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第四十六条（节选）　经市人民政府同意，符合条件的市场主体可以归集优秀历史建筑、花园住宅类公有房屋承租权，实施城市更新。
可选行为记录
-/
def check_6b4826a0ef79_46 : Rule :=
  ⟨"经市人民政府同意，符合条件的市场主体", "归集优秀历史建筑、花园住宅类公有房屋承租权，实施城市更新", .ordinary⟩
theorem rule_6b4826a0ef79_46 (e : Evidence) :
    (review check_6b4826a0ef79_46 e = success check_6b4826a0ef79_46.mode ↔
      e.scope check_6b4826a0ef79_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6b4826a0ef79_46 e = .yes ∧ e.actionRecord check_6b4826a0ef79_46.action = .yes) ∧
    (review check_6b4826a0ef79_46 e = .unused ↔
      e.scope check_6b4826a0ef79_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6b4826a0ef79_46 e, unused_iff check_6b4826a0ef79_46 e⟩
example : tests check_6b4826a0ef79_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第十二条（节选）　本市地方性法规或者政府规章可以对城市管理综合行政执法的范围进行调整。
可选行为记录
-/
def check_36f69333fd7f_12 : Rule :=
  ⟨"本市地方性法规或者政府规章", "对城市管理综合行政执法的范围进行调整", .ordinary⟩
theorem rule_36f69333fd7f_12 (e : Evidence) :
    (review check_36f69333fd7f_12 e = success check_36f69333fd7f_12.mode ↔
      e.scope check_36f69333fd7f_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_36f69333fd7f_12 e = .yes ∧ e.actionRecord check_36f69333fd7f_12.action = .yes) ∧
    (review check_36f69333fd7f_12 e = .unused ↔
      e.scope check_36f69333fd7f_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_36f69333fd7f_12 e, unused_iff check_36f69333fd7f_12 e⟩
example : tests check_36f69333fd7f_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第三十九条（节选）　根据有关规定，在高层次人才发展计划、有关评奖、项目申报中，对符合条件的妇女，可以适当放宽年龄限制。
可选行为记录
-/
def check_60170d42a2fb_39 : Rule :=
  ⟨"根据有关规定，在高层次人才发展计划、有关评奖、项目申报中，对符合条件的妇女，", "适当放宽年龄限制", .ordinary⟩
theorem rule_60170d42a2fb_39 (e : Evidence) :
    (review check_60170d42a2fb_39 e = success check_60170d42a2fb_39.mode ↔
      e.scope check_60170d42a2fb_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_60170d42a2fb_39 e = .yes ∧ e.actionRecord check_60170d42a2fb_39.action = .yes) ∧
    (review check_60170d42a2fb_39 e = .unused ↔
      e.scope check_60170d42a2fb_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_60170d42a2fb_39 e, unused_iff check_60170d42a2fb_39 e⟩
example : tests check_60170d42a2fb_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第三十一条（节选）　信教公民也可以在经批准的临时活动地点举行集体宗教活动。
可选行为记录
-/
def check_d24e8c610dab_31 : Rule :=
  ⟨"信教公民也", "在经批准的临时活动地点举行集体宗教活动", .ordinary⟩
theorem rule_d24e8c610dab_31 (e : Evidence) :
    (review check_d24e8c610dab_31 e = success check_d24e8c610dab_31.mode ↔
      e.scope check_d24e8c610dab_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d24e8c610dab_31 e = .yes ∧ e.actionRecord check_d24e8c610dab_31.action = .yes) ∧
    (review check_d24e8c610dab_31 e = .unused ↔
      e.scope check_d24e8c610dab_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d24e8c610dab_31 e, unused_iff check_d24e8c610dab_31 e⟩
example : tests check_d24e8c610dab_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第三十四条（节选）　宗教活动场所可以应信教公民的要求，为其举行道场、法会、洗礼、婚礼、追思等宗教仪式。
可选行为记录
-/
def check_d24e8c610dab_34 : Rule :=
  ⟨"宗教活动场所", "应信教公民的要求，为其举行道场、法会、洗礼、婚礼、追思等宗教仪式", .ordinary⟩
theorem rule_d24e8c610dab_34 (e : Evidence) :
    (review check_d24e8c610dab_34 e = success check_d24e8c610dab_34.mode ↔
      e.scope check_d24e8c610dab_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d24e8c610dab_34 e = .yes ∧ e.actionRecord check_d24e8c610dab_34.action = .yes) ∧
    (review check_d24e8c610dab_34 e = .unused ↔
      e.scope check_d24e8c610dab_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d24e8c610dab_34 e, unused_iff check_d24e8c610dab_34 e⟩
example : tests check_d24e8c610dab_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第三十二条（节选）　根据安排，市人民代表大会代表也可以在本行政区域内跨原选举单位开展专题调研。
可选行为记录
-/
def check_862463fa6200_32 : Rule :=
  ⟨"根据安排，市人民代表大会代表也", "在本行政区域内跨原选举单位开展专题调研", .ordinary⟩
theorem rule_862463fa6200_32 (e : Evidence) :
    (review check_862463fa6200_32 e = success check_862463fa6200_32.mode ↔
      e.scope check_862463fa6200_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_862463fa6200_32 e = .yes ∧ e.actionRecord check_862463fa6200_32.action = .yes) ∧
    (review check_862463fa6200_32 e = .unused ↔
      e.scope check_862463fa6200_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_862463fa6200_32 e, unused_iff check_862463fa6200_32 e⟩
example : tests check_862463fa6200_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第二十四条（节选）　本市支持依托政府投资建设的城乡社区综合服务设施或者场地设立家政服务网点，符合条件的可以减免租赁费用。
可选行为记录
-/
def check_473182527b7b_24 : Rule :=
  ⟨"本市支持依托政府投资建设的城乡社区综合服务设施或者场地设立家政服务网点，符合条件的", "减免租赁费用", .ordinary⟩
theorem rule_473182527b7b_24 (e : Evidence) :
    (review check_473182527b7b_24 e = success check_473182527b7b_24.mode ↔
      e.scope check_473182527b7b_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_473182527b7b_24 e = .yes ∧ e.actionRecord check_473182527b7b_24.action = .yes) ∧
    (review check_473182527b7b_24 e = .unused ↔
      e.scope check_473182527b7b_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_473182527b7b_24 e, unused_iff check_473182527b7b_24 e⟩
example : tests check_473182527b7b_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59
原文节选
第七条（节选）　其他区人民代表大会常务委员会组成人员中，可以有少数民族成员。
可选行为记录
-/
def check_6ff44c957235_7 : Rule :=
  ⟨"其他区人民代表大会常务委员会组成人员中，", "有少数民族成员", .ordinary⟩
theorem rule_6ff44c957235_7 (e : Evidence) :
    (review check_6ff44c957235_7 e = success check_6ff44c957235_7.mode ↔
      e.scope check_6ff44c957235_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6ff44c957235_7 e = .yes ∧ e.actionRecord check_6ff44c957235_7.action = .yes) ∧
    (review check_6ff44c957235_7 e = .unused ↔
      e.scope check_6ff44c957235_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6ff44c957235_7 e, unused_iff check_6ff44c957235_7 e⟩
example : tests check_6ff44c957235_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第二十八条（节选）　对因生育中断就业或者影响职业发展的妇女，人力资源社会保障部门、妇女联合会和工会等有关群团组织或者用人单位可以根据其需求，提供针对性的职业指导、职业培训和就业创业服务。
可选行为记录
-/
def check_cec54cbf2876_28 : Rule :=
  ⟨"对因生育中断就业或者影响职业发展的妇女，人力资源社会保障部门、妇女联合会和工会等有关群团组织或者用人单位", "根据其需求，提供针对性的职业指导、职业培训和就业创业服务", .ordinary⟩
theorem rule_cec54cbf2876_28 (e : Evidence) :
    (review check_cec54cbf2876_28 e = success check_cec54cbf2876_28.mode ↔
      e.scope check_cec54cbf2876_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_cec54cbf2876_28 e = .yes ∧ e.actionRecord check_cec54cbf2876_28.action = .yes) ∧
    (review check_cec54cbf2876_28 e = .unused ↔
      e.scope check_cec54cbf2876_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_cec54cbf2876_28 e, unused_iff check_cec54cbf2876_28 e⟩
example : tests check_cec54cbf2876_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第七十一条（节选）　企业、行业协会与工会、劳动者代表等可以就业务定额、计件单价、职业安全健康等开展协商，合理确定定员定额、休息办法、计件单价、抽成比例、考核奖惩等标准。
可选行为记录
-/
def check_cec54cbf2876_71 : Rule :=
  ⟨"企业、行业协会与工会、劳动者代表等", "就业务定额、计件单价、职业安全健康等开展协商，合理确定定员定额、休息办法、计件单价、抽成比例、考核奖惩等标准", .ordinary⟩
theorem rule_cec54cbf2876_71 (e : Evidence) :
    (review check_cec54cbf2876_71 e = success check_cec54cbf2876_71.mode ↔
      e.scope check_cec54cbf2876_71.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_cec54cbf2876_71 e = .yes ∧ e.actionRecord check_cec54cbf2876_71.action = .yes) ∧
    (review check_cec54cbf2876_71 e = .unused ↔
      e.scope check_cec54cbf2876_71.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_cec54cbf2876_71 e, unused_iff check_cec54cbf2876_71 e⟩
example : tests check_cec54cbf2876_71 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第十五条（节选）　工会主席、副主席由会员大会或者会员代表大会选举产生，也可以由工会委员会选举产生，实行任期制。
可选行为记录
-/
def check_104aa92e6ec7_15 : Rule :=
  ⟨"工会主席、副主席由会员大会或者会员代表大会选举产生，也", "由工会委员会选举产生，实行任期制", .ordinary⟩
theorem rule_104aa92e6ec7_15 (e : Evidence) :
    (review check_104aa92e6ec7_15 e = success check_104aa92e6ec7_15.mode ↔
      e.scope check_104aa92e6ec7_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_104aa92e6ec7_15 e = .yes ∧ e.actionRecord check_104aa92e6ec7_15.action = .yes) ∧
    (review check_104aa92e6ec7_15 e = .unused ↔
      e.scope check_104aa92e6ec7_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_104aa92e6ec7_15 e, unused_iff check_104aa92e6ec7_15 e⟩
example : tests check_104aa92e6ec7_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第三十四条（节选）　义务兵在校入伍未完成学业的，退役后可以回原学校复学。
可选行为记录
-/
def check_881baf7c18cf_34 : Rule :=
  ⟨"义务兵在校入伍未完成学业的，退役后", "回原学校复学", .ordinary⟩
theorem rule_881baf7c18cf_34 (e : Evidence) :
    (review check_881baf7c18cf_34 e = success check_881baf7c18cf_34.mode ↔
      e.scope check_881baf7c18cf_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_881baf7c18cf_34 e = .yes ∧ e.actionRecord check_881baf7c18cf_34.action = .yes) ∧
    (review check_881baf7c18cf_34 e = .unused ↔
      e.scope check_881baf7c18cf_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_881baf7c18cf_34 e, unused_iff check_881baf7c18cf_34 e⟩
example : tests check_881baf7c18cf_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b
原文节选
第九条（节选）　技术的拥有者可以将其技术作价向技术交易当事人另一方投资入股。
可选行为记录
-/
def check_2c0142faf49a_9 : Rule :=
  ⟨"技术的拥有者", "将其技术作价向技术交易当事人另一方投资入股", .ordinary⟩
theorem rule_2c0142faf49a_9 (e : Evidence) :
    (review check_2c0142faf49a_9 e = success check_2c0142faf49a_9.mode ↔
      e.scope check_2c0142faf49a_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2c0142faf49a_9 e = .yes ∧ e.actionRecord check_2c0142faf49a_9.action = .yes) ∧
    (review check_2c0142faf49a_9 e = .unused ↔
      e.scope check_2c0142faf49a_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2c0142faf49a_9 e, unused_iff check_2c0142faf49a_9 e⟩
example : tests check_2c0142faf49a_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第十三条（节选）　科研事业单位以市场委托方式取得的项目经费，在纳入本单位财务统一管理的前提下，可以按照委托方要求或者合同约定的方式使用。
可选行为记录
-/
def check_4201e9beaee2_13 : Rule :=
  ⟨"科研事业单位以市场委托方式取得的项目经费，在纳入本单位财务统一管理的前提下，", "按照委托方要求或者合同约定的方式使用", .ordinary⟩
theorem rule_4201e9beaee2_13 (e : Evidence) :
    (review check_4201e9beaee2_13 e = success check_4201e9beaee2_13.mode ↔
      e.scope check_4201e9beaee2_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4201e9beaee2_13 e = .yes ∧ e.actionRecord check_4201e9beaee2_13.action = .yes) ∧
    (review check_4201e9beaee2_13 e = .unused ↔
      e.scope check_4201e9beaee2_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4201e9beaee2_13 e, unused_iff check_4201e9beaee2_13 e⟩
example : tests check_4201e9beaee2_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e723cb4f377c
原文节选
第七条（节选）　符合国家规定条件的人员，经考核合格后可以被任命或者聘任为督学。
可选行为记录
-/
def check_e1c0a8b502c2_7 : Rule :=
  ⟨"符合国家规定条件的人员，经考核合格后", "被任命或者聘任为督学", .ordinary⟩
theorem rule_e1c0a8b502c2_7 (e : Evidence) :
    (review check_e1c0a8b502c2_7 e = success check_e1c0a8b502c2_7.mode ↔
      e.scope check_e1c0a8b502c2_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e1c0a8b502c2_7 e = .yes ∧ e.actionRecord check_e1c0a8b502c2_7.action = .yes) ∧
    (review check_e1c0a8b502c2_7 e = .unused ↔
      e.scope check_e1c0a8b502c2_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e1c0a8b502c2_7 e, unused_iff check_e1c0a8b502c2_7 e⟩
example : tests check_e1c0a8b502c2_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第三十一条（节选）　通过市大数据资源平台治理的公共数据，可以按照数据的区域属性回传至大数据资源分平台，支持各区开展数据应用。
可选行为记录
-/
def check_73ae098bb7c2_31 : Rule :=
  ⟨"通过市大数据资源平台治理的公共数据，", "按照数据的区域属性回传至大数据资源分平台，支持各区开展数据应用", .ordinary⟩
theorem rule_73ae098bb7c2_31 (e : Evidence) :
    (review check_73ae098bb7c2_31 e = success check_73ae098bb7c2_31.mode ↔
      e.scope check_73ae098bb7c2_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_73ae098bb7c2_31 e = .yes ∧ e.actionRecord check_73ae098bb7c2_31.action = .yes) ∧
    (review check_73ae098bb7c2_31 e = .unused ↔
      e.scope check_73ae098bb7c2_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_73ae098bb7c2_31 e, unused_iff check_73ae098bb7c2_31 e⟩
example : tests check_73ae098bb7c2_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490
原文节选
第三十四条（节选）　机关闲置的办公用房可以根据相关规定，改造为便民服务、社区活动等公益场所。
可选行为记录
-/
def check_374ee63cd649_34 : Rule :=
  ⟨"机关闲置的办公用房", "根据相关规定，改造为便民服务、社区活动等公益场所", .ordinary⟩
theorem rule_374ee63cd649_34 (e : Evidence) :
    (review check_374ee63cd649_34 e = success check_374ee63cd649_34.mode ↔
      e.scope check_374ee63cd649_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_374ee63cd649_34 e = .yes ∧ e.actionRecord check_374ee63cd649_34.action = .yes) ∧
    (review check_374ee63cd649_34 e = .unused ↔
      e.scope check_374ee63cd649_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_374ee63cd649_34 e, unused_iff check_374ee63cd649_34 e⟩
example : tests check_374ee63cd649_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第三十条（节选）　本市提升政府投资基金、国资基金的引导带动作用，有序吸引民营资本进入，合理确定政府投资基金、国资基金存续期，发挥基金作为长期资本、耐心资本的跨周期和逆周期调节作用，在需要长期布局的领域，可以采取接续投资方式，确保投资延续性。
可选行为记录
-/
def check_c452535b2b0c_30 : Rule :=
  ⟨"本市提升政府投资基金、国资基金的引导带动作用，有序吸引民营资本进入，合理确定政府投资基金、国资基金存续期，发挥基金作为长期资本、耐心资本的跨周期和逆周期调节作用，在需要长期布局的领域，", "采取接续投资方式，确保投资延续性", .ordinary⟩
theorem rule_c452535b2b0c_30 (e : Evidence) :
    (review check_c452535b2b0c_30 e = success check_c452535b2b0c_30.mode ↔
      e.scope check_c452535b2b0c_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c452535b2b0c_30 e = .yes ∧ e.actionRecord check_c452535b2b0c_30.action = .yes) ∧
    (review check_c452535b2b0c_30 e = .unused ↔
      e.scope check_c452535b2b0c_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c452535b2b0c_30 e, unused_iff check_c452535b2b0c_30 e⟩
example : tests check_c452535b2b0c_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第六十五条（节选）　有关行政管理部门依法经当事人同意，可以将消费纠纷委托或者移交人民调解组织、行业组织以及其他第三方机构开展调解。
可选行为记录
-/
def check_f4f5dee5a30b_65 : Rule :=
  ⟨"有关行政管理部门依法经当事人同意，", "将消费纠纷委托或者移交人民调解组织、行业组织以及其他第三方机构开展调解", .ordinary⟩
theorem rule_f4f5dee5a30b_65 (e : Evidence) :
    (review check_f4f5dee5a30b_65 e = success check_f4f5dee5a30b_65.mode ↔
      e.scope check_f4f5dee5a30b_65.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f4f5dee5a30b_65 e = .yes ∧ e.actionRecord check_f4f5dee5a30b_65.action = .yes) ∧
    (review check_f4f5dee5a30b_65 e = .unused ↔
      e.scope check_f4f5dee5a30b_65.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f4f5dee5a30b_65 e, unused_iff check_f4f5dee5a30b_65 e⟩
example : tests check_f4f5dee5a30b_65 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第十五条（节选）　区人民政府可以根据本行政区的实际情况，规定遭遇其他特殊困难的家庭或者个人为临时救助对象。
可选行为记录
-/
def check_f63336d1b683_15 : Rule :=
  ⟨"区人民政府", "根据本行政区的实际情况，规定遭遇其他特殊困难的家庭或者个人为临时救助对象", .ordinary⟩
theorem rule_f63336d1b683_15 (e : Evidence) :
    (review check_f63336d1b683_15 e = success check_f63336d1b683_15.mode ↔
      e.scope check_f63336d1b683_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f63336d1b683_15 e = .yes ∧ e.actionRecord check_f63336d1b683_15.action = .yes) ∧
    (review check_f63336d1b683_15 e = .unused ↔
      e.scope check_f63336d1b683_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f63336d1b683_15 e, unused_iff check_f63336d1b683_15 e⟩
example : tests check_f63336d1b683_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第二十二条（节选）　如果所提名的代表候选人的人数与应选代表名额相等的，或者经民主协商意见比较一致的，补选代表工作的组织者也可以在选举日的五日以前一次公布正式代表候选人名单。
可选行为记录
-/
def check_a0cea540447a_22 : Rule :=
  ⟨"如果所提名的代表候选人的人数与应选代表名额相等的，或者经民主协商意见比较一致的，补选代表工作的组织者也", "在选举日的五日以前一次公布正式代表候选人名单", .ordinary⟩
theorem rule_a0cea540447a_22 (e : Evidence) :
    (review check_a0cea540447a_22 e = success check_a0cea540447a_22.mode ↔
      e.scope check_a0cea540447a_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a0cea540447a_22 e = .yes ∧ e.actionRecord check_a0cea540447a_22.action = .yes) ∧
    (review check_a0cea540447a_22 e = .unused ↔
      e.scope check_a0cea540447a_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a0cea540447a_22 e, unused_iff check_a0cea540447a_22 e⟩
example : tests check_a0cea540447a_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第三十一条（节选）　职业培训包括从业前培训、转业培训、学徒培训、在岗培训、转岗培训、创业培训及其他文化或者技能的职业培训，可以根据实际情况分为专项能力、初级、中级、高级、技师、高级技师职业培训。
可选行为记录
-/
def check_e2b9ecad8a81_31 : Rule :=
  ⟨"职业培训包括从业前培训、转业培训、学徒培训、在岗培训、转岗培训、创业培训及其他文化或者技能的职业培训，", "根据实际情况分为专项能力、初级、中级、高级、技师、高级技师职业培训", .ordinary⟩
theorem rule_e2b9ecad8a81_31 (e : Evidence) :
    (review check_e2b9ecad8a81_31 e = success check_e2b9ecad8a81_31.mode ↔
      e.scope check_e2b9ecad8a81_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e2b9ecad8a81_31 e = .yes ∧ e.actionRecord check_e2b9ecad8a81_31.action = .yes) ∧
    (review check_e2b9ecad8a81_31 e = .unused ↔
      e.scope check_e2b9ecad8a81_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e2b9ecad8a81_31 e, unused_iff check_e2b9ecad8a81_31 e⟩
example : tests check_e2b9ecad8a81_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第四十一条（节选）　工厂、各类交易市场、公园等可以根据实际情况，采取停工、停市、闭园等措施。
可选行为记录
-/
def check_80cb2a349fed_41 : Rule :=
  ⟨"工厂、各类交易市场、公园等", "根据实际情况，采取停工、停市、闭园等措施", .ordinary⟩
theorem rule_80cb2a349fed_41 (e : Evidence) :
    (review check_80cb2a349fed_41 e = success check_80cb2a349fed_41.mode ↔
      e.scope check_80cb2a349fed_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_80cb2a349fed_41 e = .yes ∧ e.actionRecord check_80cb2a349fed_41.action = .yes) ∧
    (review check_80cb2a349fed_41 e = .unused ↔
      e.scope check_80cb2a349fed_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_80cb2a349fed_41 e, unused_iff check_80cb2a349fed_41 e⟩
example : tests check_80cb2a349fed_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第二十四条（节选）　企业与职工一方经集体协商，可以就工资调整机制、劳动安全或者女职工权益保护等专项内容签订专项集体合同。
可选行为记录
-/
def check_1a6e6038a7bd_24 : Rule :=
  ⟨"企业与职工一方经集体协商，", "就工资调整机制、劳动安全或者女职工权益保护等专项内容签订专项集体合同", .ordinary⟩
theorem rule_1a6e6038a7bd_24 (e : Evidence) :
    (review check_1a6e6038a7bd_24 e = success check_1a6e6038a7bd_24.mode ↔
      e.scope check_1a6e6038a7bd_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1a6e6038a7bd_24 e = .yes ∧ e.actionRecord check_1a6e6038a7bd_24.action = .yes) ∧
    (review check_1a6e6038a7bd_24 e = .unused ↔
      e.scope check_1a6e6038a7bd_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1a6e6038a7bd_24 e, unused_iff check_1a6e6038a7bd_24 e⟩
example : tests check_1a6e6038a7bd_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第二十六条（节选）　区、县区域内的建筑、餐饮服务等行业，以及其他有条件开展集体协商的行业的工会，可以选派代表与行业协会或者企业推选的代表进行集体协商，签订行业性集体合同。
可选行为记录
-/
def check_1a6e6038a7bd_26 : Rule :=
  ⟨"区、县区域内的建筑、餐饮服务等行业，以及其他有条件开展集体协商的行业的工会，", "选派代表与行业协会或者企业推选的代表进行集体协商，签订行业性集体合同", .ordinary⟩
theorem rule_1a6e6038a7bd_26 (e : Evidence) :
    (review check_1a6e6038a7bd_26 e = success check_1a6e6038a7bd_26.mode ↔
      e.scope check_1a6e6038a7bd_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1a6e6038a7bd_26 e = .yes ∧ e.actionRecord check_1a6e6038a7bd_26.action = .yes) ∧
    (review check_1a6e6038a7bd_26 e = .unused ↔
      e.scope check_1a6e6038a7bd_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1a6e6038a7bd_26 e, unused_iff check_1a6e6038a7bd_26 e⟩
example : tests check_1a6e6038a7bd_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第三十条（节选）　滨水公共空间内可以因地制宜建设主题广场、户外剧场、儿童游乐场、亲子活动园等主题设施，满足社会公众丰富多样的活动需求。
可选行为记录
-/
def check_4eb9d9312d05_30 : Rule :=
  ⟨"滨水公共空间内", "因地制宜建设主题广场、户外剧场、儿童游乐场、亲子活动园等主题设施，满足社会公众丰富多样的活动需求", .ordinary⟩
theorem rule_4eb9d9312d05_30 (e : Evidence) :
    (review check_4eb9d9312d05_30 e = success check_4eb9d9312d05_30.mode ↔
      e.scope check_4eb9d9312d05_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4eb9d9312d05_30 e = .yes ∧ e.actionRecord check_4eb9d9312d05_30.action = .yes) ∧
    (review check_4eb9d9312d05_30 e = .unused ↔
      e.scope check_4eb9d9312d05_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4eb9d9312d05_30 e, unused_iff check_4eb9d9312d05_30 e⟩
example : tests check_4eb9d9312d05_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第四十三条（节选）　在滨水公共空间内可以探索有序发展夜间经济、体验经济、步行街业态等，提供贴合消费需求的商业服务。
可选行为记录
-/
def check_4eb9d9312d05_43 : Rule :=
  ⟨"在滨水公共空间内", "探索有序发展夜间经济、体验经济、步行街业态等，提供贴合消费需求的商业服务", .ordinary⟩
theorem rule_4eb9d9312d05_43 (e : Evidence) :
    (review check_4eb9d9312d05_43 e = success check_4eb9d9312d05_43.mode ↔
      e.scope check_4eb9d9312d05_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4eb9d9312d05_43 e = .yes ∧ e.actionRecord check_4eb9d9312d05_43.action = .yes) ∧
    (review check_4eb9d9312d05_43 e = .unused ↔
      e.scope check_4eb9d9312d05_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4eb9d9312d05_43 e, unused_iff check_4eb9d9312d05_43 e⟩
example : tests check_4eb9d9312d05_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第四十条（节选）　与氢燃料电池应用相关的制氢项目可以在临港新片区符合条件的特定区域布局建设，鼓励企业利用可再生能源离网发电制氢，推进可再生能源制氢加氢一体化。
可选行为记录
-/
def check_cfdad18b2283_40 : Rule :=
  ⟨"与氢燃料电池应用相关的制氢项目", "在临港新片区符合条件的特定区域布局建设，鼓励企业利用可再生能源离网发电制氢，推进可再生能源制氢加氢一体化", .ordinary⟩
theorem rule_cfdad18b2283_40 (e : Evidence) :
    (review check_cfdad18b2283_40 e = success check_cfdad18b2283_40.mode ↔
      e.scope check_cfdad18b2283_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_cfdad18b2283_40 e = .yes ∧ e.actionRecord check_cfdad18b2283_40.action = .yes) ∧
    (review check_cfdad18b2283_40 e = .unused ↔
      e.scope check_cfdad18b2283_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_cfdad18b2283_40 e, unused_iff check_cfdad18b2283_40 e⟩
example : tests check_cfdad18b2283_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第十六条（节选）　经检测合格的产品可以在特定区域内用于生产和使用。
可选行为记录
-/
def check_61edc11408c6_16 : Rule :=
  ⟨"经检测合格的产品", "在特定区域内用于生产和使用", .ordinary⟩
theorem rule_61edc11408c6_16 (e : Evidence) :
    (review check_61edc11408c6_16 e = success check_61edc11408c6_16.mode ↔
      e.scope check_61edc11408c6_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_61edc11408c6_16 e = .yes ∧ e.actionRecord check_61edc11408c6_16.action = .yes) ∧
    (review check_61edc11408c6_16 e = .unused ↔
      e.scope check_61edc11408c6_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_61edc11408c6_16 e, unused_iff check_61edc11408c6_16 e⟩
example : tests check_61edc11408c6_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
