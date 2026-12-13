import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第二十四条（节选）　自治区人民政府也可以委托有关部门负责人向常务委员会报告。
可选委托记录
-/
def check_fa0928595963_24 : Rule :=
  ⟨"自治区人民政府也", "委托有关部门负责人向常务委员会报告", .delegate⟩
theorem rule_fa0928595963_24 (e : Evidence) :
    (review check_fa0928595963_24 e = success check_fa0928595963_24.mode ↔
      e.scope check_fa0928595963_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fa0928595963_24 e = .yes ∧ e.actionRecord check_fa0928595963_24.action = .yes) ∧
    (review check_fa0928595963_24 e = .unused ↔
      e.scope check_fa0928595963_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fa0928595963_24 e, unused_iff check_fa0928595963_24 e⟩
example : tests check_fa0928595963_24 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第四十条（节选）　常务委员会表决任免案，一般逐人表决，也可以分项合并表决。
可选行为记录
-/
def check_fa0928595963_40 : Rule :=
  ⟨"常务委员会表决任免案，一般逐人表决，也", "分项合并表决", .ordinary⟩
theorem rule_fa0928595963_40 (e : Evidence) :
    (review check_fa0928595963_40 e = success check_fa0928595963_40.mode ↔
      e.scope check_fa0928595963_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fa0928595963_40 e = .yes ∧ e.actionRecord check_fa0928595963_40.action = .yes) ∧
    (review check_fa0928595963_40 e = .unused ↔
      e.scope check_fa0928595963_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fa0928595963_40 e, unused_iff check_fa0928595963_40 e⟩
example : tests check_fa0928595963_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第八条（节选）　必要时，可以在会议举行前组织代表研读讨论有关法规草案，征求代表的意见，并通报会议拟讨论的主要事项的有关情况。
可选行为记录
-/
def check_e0f536742ce6_8 : Rule :=
  ⟨"必要时，", "在会议举行前组织代表研读讨论有关法规草案，征求代表的意见，并通报会议拟讨论的主要事项的有关情况", .ordinary⟩
theorem rule_e0f536742ce6_8 (e : Evidence) :
    (review check_e0f536742ce6_8 e = success check_e0f536742ce6_8.mode ↔
      e.scope check_e0f536742ce6_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e0f536742ce6_8 e = .yes ∧ e.actionRecord check_e0f536742ce6_8.action = .yes) ∧
    (review check_e0f536742ce6_8 e = .unused ↔
      e.scope check_e0f536742ce6_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e0f536742ce6_8 e, unused_iff check_e0f536742ce6_8 e⟩
example : tests check_e0f536742ce6_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第十条（节选）　自治区人民代表大会常务委员会主任会议根据各代表团的意见，可以对主席团和秘书长名单草案、会议议程草案以及关于会议的其他准备事项提出调整意见，提请预备会议审议。
可选行为记录
-/
def check_e0f536742ce6_10 : Rule :=
  ⟨"自治区人民代表大会常务委员会主任会议根据各代表团的意见，", "对主席团和秘书长名单草案、会议议程草案以及关于会议的其他准备事项提出调整意见，提请预备会议审议", .ordinary⟩
theorem rule_e0f536742ce6_10 (e : Evidence) :
    (review check_e0f536742ce6_10 e = success check_e0f536742ce6_10.mode ↔
      e.scope check_e0f536742ce6_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e0f536742ce6_10 e = .yes ∧ e.actionRecord check_e0f536742ce6_10.action = .yes) ∧
    (review check_e0f536742ce6_10 e = .unused ↔
      e.scope check_e0f536742ce6_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e0f536742ce6_10 e, unused_iff check_e0f536742ce6_10 e⟩
example : tests check_e0f536742ce6_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第十四条（节选）　人民调解委员会由委员三至九人组成，设主任一人，必要时，可以设副主任若干人。
可选行为记录
-/
def check_396b79cd5006_14 : Rule :=
  ⟨"人民调解委员会由委员三至九人组成，设主任一人，必要时，", "设副主任若干人", .ordinary⟩
theorem rule_396b79cd5006_14 (e : Evidence) :
    (review check_396b79cd5006_14 e = success check_396b79cd5006_14.mode ↔
      e.scope check_396b79cd5006_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_396b79cd5006_14 e = .yes ∧ e.actionRecord check_396b79cd5006_14.action = .yes) ∧
    (review check_396b79cd5006_14 e = .unused ↔
      e.scope check_396b79cd5006_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_396b79cd5006_14 e, unused_iff check_396b79cd5006_14 e⟩
example : tests check_396b79cd5006_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第二十六条（节选）　委托人有特殊要求的，经双方协商一致，也可以从本机构中选择符合条件的两名以上司法鉴定人进行鉴定。
可选行为记录
-/
def check_81acc089d611_26 : Rule :=
  ⟨"委托人有特殊要求的，经双方协商一致，也", "从本机构中选择符合条件的两名以上司法鉴定人进行鉴定", .ordinary⟩
theorem rule_81acc089d611_26 (e : Evidence) :
    (review check_81acc089d611_26 e = success check_81acc089d611_26.mode ↔
      e.scope check_81acc089d611_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_81acc089d611_26 e = .yes ∧ e.actionRecord check_81acc089d611_26.action = .yes) ∧
    (review check_81acc089d611_26 e = .unused ↔
      e.scope check_81acc089d611_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_81acc089d611_26 e, unused_iff check_81acc089d611_26 e⟩
example : tests check_81acc089d611_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第二十八条（节选）　科研人员在履行好岗位职责、完成本职工作的前提下，经所在单位同意，可以到企业和其他科研机构、高校、社会组织等兼职并取得合法报酬。
可选行为记录
-/
def check_62a7c8aac3fc_28 : Rule :=
  ⟨"科研人员在履行好岗位职责、完成本职工作的前提下，经所在单位同意，", "到企业和其他科研机构、高校、社会组织等兼职并取得合法报酬", .ordinary⟩
theorem rule_62a7c8aac3fc_28 (e : Evidence) :
    (review check_62a7c8aac3fc_28 e = success check_62a7c8aac3fc_28.mode ↔
      e.scope check_62a7c8aac3fc_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_62a7c8aac3fc_28 e = .yes ∧ e.actionRecord check_62a7c8aac3fc_28.action = .yes) ∧
    (review check_62a7c8aac3fc_28 e = .unused ↔
      e.scope check_62a7c8aac3fc_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_62a7c8aac3fc_28 e, unused_iff check_62a7c8aac3fc_28 e⟩
example : tests check_62a7c8aac3fc_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第十八条（节选）　有其他少数民族聚居的市辖区、县、乡、民族乡、镇人民代表大会代表的产生，按照当地民族关系和居住状况，各少数民族选民可以单独选举或者联合选举。
可选行为记录
-/
def check_758e72528b0c_18 : Rule :=
  ⟨"有其他少数民族聚居的市辖区、县、乡、民族乡、镇人民代表大会代表的产生，按照当地民族关系和居住状况，各少数民族选民", "单独选举或者联合选举", .ordinary⟩
theorem rule_758e72528b0c_18 (e : Evidence) :
    (review check_758e72528b0c_18 e = success check_758e72528b0c_18.mode ↔
      e.scope check_758e72528b0c_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_758e72528b0c_18 e = .yes ∧ e.actionRecord check_758e72528b0c_18.action = .yes) ∧
    (review check_758e72528b0c_18 e = .unused ↔
      e.scope check_758e72528b0c_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_758e72528b0c_18 e, unused_iff check_758e72528b0c_18 e⟩
example : tests check_758e72528b0c_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第二十四条（节选）　离退休人员在户口所在地进行选民登记，经户口所在地同意，也可以在原单位或者现居住地进行选民登记。
可选行为记录
-/
def check_758e72528b0c_24 : Rule :=
  ⟨"离退休人员在户口所在地进行选民登记，经户口所在地同意，也", "在原单位或者现居住地进行选民登记", .ordinary⟩
theorem rule_758e72528b0c_24 (e : Evidence) :
    (review check_758e72528b0c_24 e = success check_758e72528b0c_24.mode ↔
      e.scope check_758e72528b0c_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_758e72528b0c_24 e = .yes ∧ e.actionRecord check_758e72528b0c_24.action = .yes) ∧
    (review check_758e72528b0c_24 e = .unused ↔
      e.scope check_758e72528b0c_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_758e72528b0c_24 e, unused_iff check_758e72528b0c_24 e⟩
example : tests check_758e72528b0c_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第二十三条（节选）　各级人民政府支持发展农牧业和农牧区经济的建设项目，可以委托和安排有条件的农牧民专业合作社实施。
可选委托记录
-/
def check_d65b11640eb8_23 : Rule :=
  ⟨"各级人民政府支持发展农牧业和农牧区经济的建设项目，", "委托和安排有条件的农牧民专业合作社实施", .delegate⟩
theorem rule_d65b11640eb8_23 (e : Evidence) :
    (review check_d65b11640eb8_23 e = success check_d65b11640eb8_23.mode ↔
      e.scope check_d65b11640eb8_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d65b11640eb8_23 e = .yes ∧ e.actionRecord check_d65b11640eb8_23.action = .yes) ∧
    (review check_d65b11640eb8_23 e = .unused ↔
      e.scope check_d65b11640eb8_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d65b11640eb8_23 e, unused_iff check_d65b11640eb8_23 e⟩
example : tests check_d65b11640eb8_23 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第三十二条（节选）　执法检查可以采取召开座谈会、听取汇报、实地检查、个别走访、第三方评估、问卷调查或者抽查、大数据统计分析等多种形式，深入了解情况，广泛听取意见。
可选行为记录
-/
def check_f88e84215aea_32 : Rule :=
  ⟨"执法检查", "采取召开座谈会、听取汇报、实地检查、个别走访、第三方评估、问卷调查或者抽查、大数据统计分析等多种形式，深入了解情况，广泛听取意见", .ordinary⟩
theorem rule_f88e84215aea_32 (e : Evidence) :
    (review check_f88e84215aea_32 e = success check_f88e84215aea_32.mode ↔
      e.scope check_f88e84215aea_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f88e84215aea_32 e = .yes ∧ e.actionRecord check_f88e84215aea_32.action = .yes) ∧
    (review check_f88e84215aea_32 e = .unused ↔
      e.scope check_f88e84215aea_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f88e84215aea_32 e, unused_iff check_f88e84215aea_32 e⟩
example : tests check_f88e84215aea_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第三十七条（节选）　专题询问可以结合审议专项工作报告、执法检查报告或者其他报告进行。
可选行为记录
-/
def check_f88e84215aea_37 : Rule :=
  ⟨"专题询问", "结合审议专项工作报告、执法检查报告或者其他报告进行", .ordinary⟩
theorem rule_f88e84215aea_37 (e : Evidence) :
    (review check_f88e84215aea_37 e = success check_f88e84215aea_37.mode ↔
      e.scope check_f88e84215aea_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f88e84215aea_37 e = .yes ∧ e.actionRecord check_f88e84215aea_37.action = .yes) ∧
    (review check_f88e84215aea_37 e = .unused ↔
      e.scope check_f88e84215aea_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f88e84215aea_37 e, unused_iff check_f88e84215aea_37 e⟩
example : tests check_f88e84215aea_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第三十九条（节选）　人大常委会开展专题询问，可以通过召开全体会议、联组会议或者分组会议的形式进行。
可选行为记录
-/
def check_f88e84215aea_39 : Rule :=
  ⟨"人大常委会开展专题询问，", "通过召开全体会议、联组会议或者分组会议的形式进行", .ordinary⟩
theorem rule_f88e84215aea_39 (e : Evidence) :
    (review check_f88e84215aea_39 e = success check_f88e84215aea_39.mode ↔
      e.scope check_f88e84215aea_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f88e84215aea_39 e = .yes ∧ e.actionRecord check_f88e84215aea_39.action = .yes) ∧
    (review check_f88e84215aea_39 e = .unused ↔
      e.scope check_f88e84215aea_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f88e84215aea_39 e, unused_iff check_f88e84215aea_39 e⟩
example : tests check_f88e84215aea_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b301776c0f83eb15d9
原文节选
第十二条（节选）　居民小组组长由居民推选，任期五年，可以连选连任。
可选行为记录
-/
def check_67c994c5df06_12 : Rule :=
  ⟨"居民小组组长由居民推选，任期五年，", "连选连任", .ordinary⟩
theorem rule_67c994c5df06_12 (e : Evidence) :
    (review check_67c994c5df06_12 e = success check_67c994c5df06_12.mode ↔
      e.scope check_67c994c5df06_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_67c994c5df06_12 e = .yes ∧ e.actionRecord check_67c994c5df06_12.action = .yes) ∧
    (review check_67c994c5df06_12 e = .unused ↔
      e.scope check_67c994c5df06_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_67c994c5df06_12 e, unused_iff check_67c994c5df06_12 e⟩
example : tests check_67c994c5df06_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第十七条（节选）　各级工会组织积极探索有效的激励机制，有条件的基层工会组织根据工作实绩，可以对非国家工作人员兼职工会干部发放履职补贴。
可选行为记录
-/
def check_6b3e1c481ee2_17 : Rule :=
  ⟨"各级工会组织积极探索有效的激励机制，有条件的基层工会组织根据工作实绩，", "对非国家工作人员兼职工会干部发放履职补贴", .ordinary⟩
theorem rule_6b3e1c481ee2_17 (e : Evidence) :
    (review check_6b3e1c481ee2_17 e = success check_6b3e1c481ee2_17.mode ↔
      e.scope check_6b3e1c481ee2_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6b3e1c481ee2_17 e = .yes ∧ e.actionRecord check_6b3e1c481ee2_17.action = .yes) ∧
    (review check_6b3e1c481ee2_17 e = .unused ↔
      e.scope check_6b3e1c481ee2_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6b3e1c481ee2_17 e, unused_iff check_6b3e1c481ee2_17 e⟩
example : tests check_6b3e1c481ee2_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文节选
第十四条（节选）　村民委员会每届任期五年，村民委员会成员可以连选连任。
可选行为记录
-/
def check_d25459ebc595_14 : Rule :=
  ⟨"村民委员会每届任期五年，村民委员会成员", "连选连任", .ordinary⟩
theorem rule_d25459ebc595_14 (e : Evidence) :
    (review check_d25459ebc595_14 e = success check_d25459ebc595_14.mode ↔
      e.scope check_d25459ebc595_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d25459ebc595_14 e = .yes ∧ e.actionRecord check_d25459ebc595_14.action = .yes) ∧
    (review check_d25459ebc595_14 e = .unused ↔
      e.scope check_d25459ebc595_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d25459ebc595_14 e, unused_iff check_d25459ebc595_14 e⟩
example : tests check_d25459ebc595_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第三十九条（节选）　对特定区域或者特定对象的水土流失动态，可以适时发布。
可选行为记录
-/
def check_e236ca883642_39 : Rule :=
  ⟨"对特定区域或者特定对象的水土流失动态，", "适时发布", .ordinary⟩
theorem rule_e236ca883642_39 (e : Evidence) :
    (review check_e236ca883642_39 e = success check_e236ca883642_39.mode ↔
      e.scope check_e236ca883642_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e236ca883642_39 e = .yes ∧ e.actionRecord check_e236ca883642_39.action = .yes) ∧
    (review check_e236ca883642_39 e = .unused ↔
      e.scope check_e236ca883642_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e236ca883642_39 e, unused_iff check_e236ca883642_39 e⟩
example : tests check_e236ca883642_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第三十条（节选）　根据渔业发展和资源状况，自治区人民政府渔业行政主管部门可以增加渔业资源保护品种，并对最低捕捞标准进行调整。
可选行为记录
-/
def check_aa2f8c3a4e9c_30 : Rule :=
  ⟨"根据渔业发展和资源状况，自治区人民政府渔业行政主管部门", "增加渔业资源保护品种，并对最低捕捞标准进行调整", .ordinary⟩
theorem rule_aa2f8c3a4e9c_30 (e : Evidence) :
    (review check_aa2f8c3a4e9c_30 e = success check_aa2f8c3a4e9c_30.mode ↔
      e.scope check_aa2f8c3a4e9c_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_aa2f8c3a4e9c_30 e = .yes ∧ e.actionRecord check_aa2f8c3a4e9c_30.action = .yes) ∧
    (review check_aa2f8c3a4e9c_30 e = .unused ↔
      e.scope check_aa2f8c3a4e9c_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_aa2f8c3a4e9c_30 e, unused_iff check_aa2f8c3a4e9c_30 e⟩
example : tests check_aa2f8c3a4e9c_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第十一条（节选）　国家所有集体使用和集体所有的草原，可以由本集体经济组织内的家庭承包或者联户承包，从事畜牧业生产。
可选行为记录
-/
def check_8d22e6f31869_11 : Rule :=
  ⟨"国家所有集体使用和集体所有的草原，", "由本集体经济组织内的家庭承包或者联户承包，从事畜牧业生产", .ordinary⟩
theorem rule_8d22e6f31869_11 (e : Evidence) :
    (review check_8d22e6f31869_11 e = success check_8d22e6f31869_11.mode ↔
      e.scope check_8d22e6f31869_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8d22e6f31869_11 e = .yes ∧ e.actionRecord check_8d22e6f31869_11.action = .yes) ∧
    (review check_8d22e6f31869_11 e = .unused ↔
      e.scope check_8d22e6f31869_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8d22e6f31869_11 e, unused_iff check_8d22e6f31869_11 e⟩
example : tests check_8d22e6f31869_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第二十八条（节选）　县级以上人民政府文化主管部门对本级人民政府批准公布的非物质文化遗产代表性项目，可以认定代表性传承人，确定项目保护单位。
可选行为记录
-/
def check_2f78473c90f6_28 : Rule :=
  ⟨"县级以上人民政府文化主管部门对本级人民政府批准公布的非物质文化遗产代表性项目，", "认定代表性传承人，确定项目保护单位", .ordinary⟩
theorem rule_2f78473c90f6_28 (e : Evidence) :
    (review check_2f78473c90f6_28 e = success check_2f78473c90f6_28.mode ↔
      e.scope check_2f78473c90f6_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2f78473c90f6_28 e = .yes ∧ e.actionRecord check_2f78473c90f6_28.action = .yes) ∧
    (review check_2f78473c90f6_28 e = .unused ↔
      e.scope check_2f78473c90f6_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2f78473c90f6_28 e, unused_iff check_2f78473c90f6_28 e⟩
example : tests check_2f78473c90f6_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第三十六条（节选）　文物行政部门可以对民间收藏的文物，提供鉴定、修复、保管等方面的咨询服务。
可选行为记录
-/
def check_51bd77633b37_36 : Rule :=
  ⟨"文物行政部门", "对民间收藏的文物，提供鉴定、修复、保管等方面的咨询服务", .ordinary⟩
theorem rule_51bd77633b37_36 (e : Evidence) :
    (review check_51bd77633b37_36 e = success check_51bd77633b37_36.mode ↔
      e.scope check_51bd77633b37_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_51bd77633b37_36 e = .yes ∧ e.actionRecord check_51bd77633b37_36.action = .yes) ∧
    (review check_51bd77633b37_36 e = .unused ↔
      e.scope check_51bd77633b37_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_51bd77633b37_36 e, unused_iff check_51bd77633b37_36 e⟩
example : tests check_51bd77633b37_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第十条（节选）　自治区人民政府可以对国家水环境质量标准中未作规定的项目，制定自治区水环境质量标准，并报国务院生态环境主管部门备案。
可选行为记录
-/
def check_1b3607fc53e0_10 : Rule :=
  ⟨"自治区人民政府", "对国家水环境质量标准中未作规定的项目，制定自治区水环境质量标准，并报国务院生态环境主管部门备案", .ordinary⟩
theorem rule_1b3607fc53e0_10 (e : Evidence) :
    (review check_1b3607fc53e0_10 e = success check_1b3607fc53e0_10.mode ↔
      e.scope check_1b3607fc53e0_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1b3607fc53e0_10 e = .yes ∧ e.actionRecord check_1b3607fc53e0_10.action = .yes) ∧
    (review check_1b3607fc53e0_10 e = .unused ↔
      e.scope check_1b3607fc53e0_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1b3607fc53e0_10 e, unused_iff check_1b3607fc53e0_10 e⟩
example : tests check_1b3607fc53e0_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第二条（节选）　设区的市地方性法规的制定、修改、废止、解释，可以参照本条例的相关规定。
可选行为记录
-/
def check_53969ad9ee78_2 : Rule :=
  ⟨"设区的市地方性法规的制定、修改、废止、解释，", "参照本条例的相关规定", .ordinary⟩
theorem rule_53969ad9ee78_2 (e : Evidence) :
    (review check_53969ad9ee78_2 e = success check_53969ad9ee78_2.mode ↔
      e.scope check_53969ad9ee78_2.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_53969ad9ee78_2 e = .yes ∧ e.actionRecord check_53969ad9ee78_2.action = .yes) ∧
    (review check_53969ad9ee78_2 e = .unused ↔
      e.scope check_53969ad9ee78_2.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_53969ad9ee78_2 e, unused_iff check_53969ad9ee78_2 e⟩
example : tests check_53969ad9ee78_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第四十六条（节选）　法规案经常务委员会三次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经常务委员会全体会议同意，可以暂不付表决，交有关的专门委员会进一步审议。
暂缓表决记录
-/
def check_53969ad9ee78_46 : Rule :=
  ⟨"法规案经常务委员会三次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经常务委员会全体会议同意，", "暂不付表决，交有关的专门委员会进一步审议", .deferVote⟩
theorem rule_53969ad9ee78_46 (e : Evidence) :
    (review check_53969ad9ee78_46 e = success check_53969ad9ee78_46.mode ↔
      e.scope check_53969ad9ee78_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_53969ad9ee78_46 e = .yes ∧ e.actionRecord check_53969ad9ee78_46.action = .yes) ∧
    (review check_53969ad9ee78_46 e = .unused ↔
      e.scope check_53969ad9ee78_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_53969ad9ee78_46 e, unused_iff check_53969ad9ee78_46 e⟩
example : tests check_53969ad9ee78_46 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第四十三条（节选）　企事业单位职工代表大会可以依据本条例制定实施细则。
可选行为记录
-/
def check_573444d651a1_43 : Rule :=
  ⟨"企事业单位职工代表大会", "依据本条例制定实施细则", .ordinary⟩
theorem rule_573444d651a1_43 (e : Evidence) :
    (review check_573444d651a1_43 e = success check_573444d651a1_43.mode ↔
      e.scope check_573444d651a1_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_573444d651a1_43 e = .yes ∧ e.actionRecord check_573444d651a1_43.action = .yes) ∧
    (review check_573444d651a1_43 e = .unused ↔
      e.scope check_573444d651a1_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_573444d651a1_43 e, unused_iff check_573444d651a1_43 e⟩
example : tests check_573444d651a1_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第十五条（节选）　邮电部门应有关单位要求，可以设立为其服务的邮电机构，所需工作及生活场所由要求设立的单位无偿提供。
可选行为记录
-/
def check_c351da1cef2c_15 : Rule :=
  ⟨"邮电部门应有关单位要求，", "设立为其服务的邮电机构，所需工作及生活场所由要求设立的单位无偿提供", .ordinary⟩
theorem rule_c351da1cef2c_15 (e : Evidence) :
    (review check_c351da1cef2c_15 e = success check_c351da1cef2c_15.mode ↔
      e.scope check_c351da1cef2c_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c351da1cef2c_15 e = .yes ∧ e.actionRecord check_c351da1cef2c_15.action = .yes) ∧
    (review check_c351da1cef2c_15 e = .unused ↔
      e.scope check_c351da1cef2c_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c351da1cef2c_15 e, unused_iff check_c351da1cef2c_15 e⟩
example : tests check_c351da1cef2c_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第十六条（节选）　邮电部门可以无偿在建筑物上附挂电信通信线路，建筑物产权或管理单位应予配合。
可选行为记录
-/
def check_c351da1cef2c_16 : Rule :=
  ⟨"邮电部门", "无偿在建筑物上附挂电信通信线路，建筑物产权或管理单位应予配合", .ordinary⟩
theorem rule_c351da1cef2c_16 (e : Evidence) :
    (review check_c351da1cef2c_16 e = success check_c351da1cef2c_16.mode ↔
      e.scope check_c351da1cef2c_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c351da1cef2c_16 e = .yes ∧ e.actionRecord check_c351da1cef2c_16.action = .yes) ∧
    (review check_c351da1cef2c_16 e = .unused ↔
      e.scope check_c351da1cef2c_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c351da1cef2c_16 e, unused_iff check_c351da1cef2c_16 e⟩
example : tests check_c351da1cef2c_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
