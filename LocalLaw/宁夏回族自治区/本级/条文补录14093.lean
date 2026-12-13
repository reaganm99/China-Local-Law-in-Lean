import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第十五条（节选）　常务委员会举行会议时，年满十八周岁、享有政治权利、具有完全行为能力的公民，可以申请旁听会议。
可选行为记录
-/
def check_aff1184042ef_15 : Rule :=
  ⟨"常务委员会举行会议时，年满十八周岁、享有政治权利、具有完全行为能力的公民，", "申请旁听会议", .ordinary⟩
theorem rule_aff1184042ef_15 (e : Evidence) :
    (review check_aff1184042ef_15 e = success check_aff1184042ef_15.mode ↔
      e.scope check_aff1184042ef_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_aff1184042ef_15 e = .yes ∧ e.actionRecord check_aff1184042ef_15.action = .yes) ∧
    (review check_aff1184042ef_15 e = .unused ↔
      e.scope check_aff1184042ef_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_aff1184042ef_15 e, unused_iff check_aff1184042ef_15 e⟩
example : tests check_aff1184042ef_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第二十二条（节选）　主任会议根据工作需要，可以委托常务委员会的工作委员会或者办公厅起草议案草案，并向常务委员会会议作说明。
可选委托记录
-/
def check_aff1184042ef_22 : Rule :=
  ⟨"主任会议根据工作需要，", "委托常务委员会的工作委员会或者办公厅起草议案草案，并向常务委员会会议作说明", .delegate⟩
theorem rule_aff1184042ef_22 (e : Evidence) :
    (review check_aff1184042ef_22 e = success check_aff1184042ef_22.mode ↔
      e.scope check_aff1184042ef_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_aff1184042ef_22 e = .yes ∧ e.actionRecord check_aff1184042ef_22.action = .yes) ∧
    (review check_aff1184042ef_22 e = .unused ↔
      e.scope check_aff1184042ef_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_aff1184042ef_22 e, unused_iff check_aff1184042ef_22 e⟩
example : tests check_aff1184042ef_22 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第二十七条（节选）　拟提请常务委员会全体会议表决的议案，在审议中有重大问题需要进一步研究的，经主任会议提出，联组会议或者全体会议同意，可以暂不付表决，交有关专门委员会进一步审议，提出审议报告。
暂缓表决记录
-/
def check_aff1184042ef_27 : Rule :=
  ⟨"拟提请常务委员会全体会议表决的议案，在审议中有重大问题需要进一步研究的，经主任会议提出，联组会议或者全体会议同意，", "暂不付表决，交有关专门委员会进一步审议，提出审议报告", .deferVote⟩
theorem rule_aff1184042ef_27 (e : Evidence) :
    (review check_aff1184042ef_27 e = success check_aff1184042ef_27.mode ↔
      e.scope check_aff1184042ef_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_aff1184042ef_27 e = .yes ∧ e.actionRecord check_aff1184042ef_27.action = .yes) ∧
    (review check_aff1184042ef_27 e = .unused ↔
      e.scope check_aff1184042ef_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_aff1184042ef_27 e, unused_iff check_aff1184042ef_27 e⟩
example : tests check_aff1184042ef_27 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第二十八条（节选）　其他有限公司和股份有限公司的董事会中可以有职工董事。
可选行为记录
-/
def check_aa984d44aca1_28 : Rule :=
  ⟨"其他有限公司和股份有限公司的董事会中", "有职工董事", .ordinary⟩
theorem rule_aa984d44aca1_28 (e : Evidence) :
    (review check_aa984d44aca1_28 e = success check_aa984d44aca1_28.mode ↔
      e.scope check_aa984d44aca1_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_aa984d44aca1_28 e = .yes ∧ e.actionRecord check_aa984d44aca1_28.action = .yes) ∧
    (review check_aa984d44aca1_28 e = .unused ↔
      e.scope check_aa984d44aca1_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_aa984d44aca1_28 e, unused_iff check_aa984d44aca1_28 e⟩
example : tests check_aa984d44aca1_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第十条（节选）　非供电企业的供用电设施维护，可以由产权人委托供电企业或者其他具有维护资质的单位维护，并协商签订委托维护协议。
可选行为记录
-/
def check_83a6481c4672_10 : Rule :=
  ⟨"非供电企业的供用电设施维护，", "由产权人委托供电企业或者其他具有维护资质的单位维护，并协商签订委托维护协议", .ordinary⟩
theorem rule_83a6481c4672_10 (e : Evidence) :
    (review check_83a6481c4672_10 e = success check_83a6481c4672_10.mode ↔
      e.scope check_83a6481c4672_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_83a6481c4672_10 e = .yes ∧ e.actionRecord check_83a6481c4672_10.action = .yes) ∧
    (review check_83a6481c4672_10 e = .unused ↔
      e.scope check_83a6481c4672_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_83a6481c4672_10 e, unused_iff check_83a6481c4672_10 e⟩
example : tests check_83a6481c4672_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第三十条（节选）　必要时，可以开展走访、实地调研，或者采取召开座谈会、听证会、论证会和委托第三方研究等方式，听取国家机关、社会组织、企业事业单位、基层立法联系点、人大代表、专家学者以及审查要求和审查建议提起人、利益相关方的意见。
可选行为记录
-/
def check_3643bcdc3a72_30 : Rule :=
  ⟨"必要时，", "开展走访、实地调研，或者采取召开座谈会、听证会、论证会和委托第三方研究等方式，听取国家机关、社会组织、企业事业单位、基层立法联系点、人大代表、专家学者以及审查要求和审查建议提起人、利益相关方的意见", .ordinary⟩
theorem rule_3643bcdc3a72_30 (e : Evidence) :
    (review check_3643bcdc3a72_30 e = success check_3643bcdc3a72_30.mode ↔
      e.scope check_3643bcdc3a72_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3643bcdc3a72_30 e = .yes ∧ e.actionRecord check_3643bcdc3a72_30.action = .yes) ∧
    (review check_3643bcdc3a72_30 e = .unused ↔
      e.scope check_3643bcdc3a72_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3643bcdc3a72_30 e, unused_iff check_3643bcdc3a72_30 e⟩
example : tests check_3643bcdc3a72_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第十二条（节选）　设区的市和县级人民政府在确保完成自治区下达的储备规模基础上，可以根据本行政区域粮食调控需要确定本级储备粮规模。
可选行为记录
-/
def check_1fdda9137c3d_12 : Rule :=
  ⟨"设区的市和县级人民政府在确保完成自治区下达的储备规模基础上，", "根据本行政区域粮食调控需要确定本级储备粮规模", .ordinary⟩
theorem rule_1fdda9137c3d_12 (e : Evidence) :
    (review check_1fdda9137c3d_12 e = success check_1fdda9137c3d_12.mode ↔
      e.scope check_1fdda9137c3d_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1fdda9137c3d_12 e = .yes ∧ e.actionRecord check_1fdda9137c3d_12.action = .yes) ∧
    (review check_1fdda9137c3d_12 e = .unused ↔
      e.scope check_1fdda9137c3d_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1fdda9137c3d_12 e, unused_iff check_1fdda9137c3d_12 e⟩
example : tests check_1fdda9137c3d_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第二十七条（节选）　必要时还可以在选区内召开村民会、职工会、居民会，宣布登记和复核的选民名单，进行核对。
可选行为记录
-/
def check_da67b11b6fa3_27 : Rule :=
  ⟨"必要时还", "在选区内召开村民会、职工会、居民会，宣布登记和复核的选民名单，进行核对", .ordinary⟩
theorem rule_da67b11b6fa3_27 (e : Evidence) :
    (review check_da67b11b6fa3_27 e = success check_da67b11b6fa3_27.mode ↔
      e.scope check_da67b11b6fa3_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_da67b11b6fa3_27 e = .yes ∧ e.actionRecord check_da67b11b6fa3_27.action = .yes) ∧
    (review check_da67b11b6fa3_27 e = .unused ↔
      e.scope check_da67b11b6fa3_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_da67b11b6fa3_27 e, unused_iff check_da67b11b6fa3_27 e⟩
example : tests check_da67b11b6fa3_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be
原文节选
第二十条（节选）　县级以上人民政府水行政主管部门负责组织本行政区域内水土流失危害事实或者危害程度的鉴定工作，可以委托有关机构开展水土流失危害事实的鉴定。
可选委托记录
-/
def check_3d1da0e2e8d2_20 : Rule :=
  ⟨"县级以上人民政府水行政主管部门负责组织本行政区域内水土流失危害事实或者危害程度的鉴定工作，", "委托有关机构开展水土流失危害事实的鉴定", .delegate⟩
theorem rule_3d1da0e2e8d2_20 (e : Evidence) :
    (review check_3d1da0e2e8d2_20 e = success check_3d1da0e2e8d2_20.mode ↔
      e.scope check_3d1da0e2e8d2_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3d1da0e2e8d2_20 e = .yes ∧ e.actionRecord check_3d1da0e2e8d2_20.action = .yes) ∧
    (review check_3d1da0e2e8d2_20 e = .unused ↔
      e.scope check_3d1da0e2e8d2_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3d1da0e2e8d2_20 e, unused_iff check_3d1da0e2e8d2_20 e⟩
example : tests check_3d1da0e2e8d2_20 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第二十条（节选）　审计机关审计公共资金，可以延伸到公共资金使用单位与公共资金直接有关的财务收支。
可选行为记录
-/
def check_4fb2fbdb2a09_20 : Rule :=
  ⟨"审计机关审计公共资金，", "延伸到公共资金使用单位与公共资金直接有关的财务收支", .ordinary⟩
theorem rule_4fb2fbdb2a09_20 (e : Evidence) :
    (review check_4fb2fbdb2a09_20 e = success check_4fb2fbdb2a09_20.mode ↔
      e.scope check_4fb2fbdb2a09_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4fb2fbdb2a09_20 e = .yes ∧ e.actionRecord check_4fb2fbdb2a09_20.action = .yes) ∧
    (review check_4fb2fbdb2a09_20 e = .unused ↔
      e.scope check_4fb2fbdb2a09_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4fb2fbdb2a09_20 e, unused_iff check_4fb2fbdb2a09_20 e⟩
example : tests check_4fb2fbdb2a09_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第九条（节选）　县级以上人民政府及其有关部门依法负责开发区相关执法活动，也可以根据开发区工作需要和承接能力，委托开发区管理机构行使相应的行政执法权。
可选行为记录
-/
def check_85dc92405fb4_9 : Rule :=
  ⟨"县级以上人民政府及其有关部门依法负责开发区相关执法活动，也", "根据开发区工作需要和承接能力，委托开发区管理机构行使相应的行政执法权", .ordinary⟩
theorem rule_85dc92405fb4_9 (e : Evidence) :
    (review check_85dc92405fb4_9 e = success check_85dc92405fb4_9.mode ↔
      e.scope check_85dc92405fb4_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_85dc92405fb4_9 e = .yes ∧ e.actionRecord check_85dc92405fb4_9.action = .yes) ∧
    (review check_85dc92405fb4_9 e = .unused ↔
      e.scope check_85dc92405fb4_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_85dc92405fb4_9 e, unused_iff check_85dc92405fb4_9 e⟩
example : tests check_85dc92405fb4_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第十七条（节选）　引黄古灌区遗产所在地县级以上人民政府水行政主管部门按照自治区人民政府的规定，可以在古灌溉工程及其伴生的历史文化遗存的管理范围相连地域划定保护范围。
可选行为记录
-/
def check_12ea20c4d814_17 : Rule :=
  ⟨"引黄古灌区遗产所在地县级以上人民政府水行政主管部门按照自治区人民政府的规定，", "在古灌溉工程及其伴生的历史文化遗存的管理范围相连地域划定保护范围", .ordinary⟩
theorem rule_12ea20c4d814_17 (e : Evidence) :
    (review check_12ea20c4d814_17 e = success check_12ea20c4d814_17.mode ↔
      e.scope check_12ea20c4d814_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_12ea20c4d814_17 e = .yes ∧ e.actionRecord check_12ea20c4d814_17.action = .yes) ∧
    (review check_12ea20c4d814_17 e = .unused ↔
      e.scope check_12ea20c4d814_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_12ea20c4d814_17 e, unused_iff check_12ea20c4d814_17 e⟩
example : tests check_12ea20c4d814_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cde67d0de9
原文节选
第十六条（节选）　教育督导人员在教育督导活动中可以对被督导单位及其负责人存在的问题或者违法行为提出意见和建议，向本级人民政府及其教育行政部门反映情况，提出教育督导意见和建议。
可选行为记录
-/
def check_333fa1257d65_16 : Rule :=
  ⟨"教育督导人员在教育督导活动中", "对被督导单位及其负责人存在的问题或者违法行为提出意见和建议，向本级人民政府及其教育行政部门反映情况，提出教育督导意见和建议", .ordinary⟩
theorem rule_333fa1257d65_16 (e : Evidence) :
    (review check_333fa1257d65_16 e = success check_333fa1257d65_16.mode ↔
      e.scope check_333fa1257d65_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_333fa1257d65_16 e = .yes ∧ e.actionRecord check_333fa1257d65_16.action = .yes) ∧
    (review check_333fa1257d65_16 e = .unused ↔
      e.scope check_333fa1257d65_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_333fa1257d65_16 e, unused_iff check_333fa1257d65_16 e⟩
example : tests check_333fa1257d65_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第二十七条（节选）　向社会公布档案，可以通过报纸、刊物、图书、音像制品、电视台、电台、新媒体平台等渠道，采取刊印、陈列、展览、宣读、播放、网络传播等形式。
可选行为记录
-/
def check_ebb54f093d10_27 : Rule :=
  ⟨"向社会公布档案，", "通过报纸、刊物、图书、音像制品、电视台、电台、新媒体平台等渠道，采取刊印、陈列、展览、宣读、播放、网络传播等形式", .ordinary⟩
theorem rule_ebb54f093d10_27 (e : Evidence) :
    (review check_ebb54f093d10_27 e = success check_ebb54f093d10_27.mode ↔
      e.scope check_ebb54f093d10_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ebb54f093d10_27 e = .yes ∧ e.actionRecord check_ebb54f093d10_27.action = .yes) ∧
    (review check_ebb54f093d10_27 e = .unused ↔
      e.scope check_ebb54f093d10_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ebb54f093d10_27 e, unused_iff check_ebb54f093d10_27 e⟩
example : tests check_ebb54f093d10_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第十三条（节选）　上级水行政主管部门管理的河道、排水沟道、行洪道，可以根据规划和管理要求委托下级水行政主管部门管理。
可选行为记录
-/
def check_1c7120a31bcb_13 : Rule :=
  ⟨"上级水行政主管部门管理的河道、排水沟道、行洪道，", "根据规划和管理要求委托下级水行政主管部门管理", .ordinary⟩
theorem rule_1c7120a31bcb_13 (e : Evidence) :
    (review check_1c7120a31bcb_13 e = success check_1c7120a31bcb_13.mode ↔
      e.scope check_1c7120a31bcb_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1c7120a31bcb_13 e = .yes ∧ e.actionRecord check_1c7120a31bcb_13.action = .yes) ∧
    (review check_1c7120a31bcb_13 e = .unused ↔
      e.scope check_1c7120a31bcb_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1c7120a31bcb_13 e, unused_iff check_1c7120a31bcb_13 e⟩
example : tests check_1c7120a31bcb_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906
原文节选
第十四条（节选）　鼓励和支持企业结合经营管理和职工培训开展社会科学普及活动，有条件的可以面向公众开放社会科学普及陈列室及其场馆设施。
可选行为记录
-/
def check_5f8f937f020a_14 : Rule :=
  ⟨"鼓励和支持企业结合经营管理和职工培训开展社会科学普及活动，有条件的", "面向公众开放社会科学普及陈列室及其场馆设施", .ordinary⟩
theorem rule_5f8f937f020a_14 (e : Evidence) :
    (review check_5f8f937f020a_14 e = success check_5f8f937f020a_14.mode ↔
      e.scope check_5f8f937f020a_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5f8f937f020a_14 e = .yes ∧ e.actionRecord check_5f8f937f020a_14.action = .yes) ∧
    (review check_5f8f937f020a_14 e = .unused ↔
      e.scope check_5f8f937f020a_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5f8f937f020a_14 e, unused_iff check_5f8f937f020a_14 e⟩
example : tests check_5f8f937f020a_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第五十一条（节选）　行政复议机关对涉及民间纠纷的行政复议案件，经当事人同意，可以将有关民间纠纷委托人民调解组织进行调解。
可选行为记录
-/
def check_df8f935d28cb_51 : Rule :=
  ⟨"行政复议机关对涉及民间纠纷的行政复议案件，经当事人同意，", "将有关民间纠纷委托人民调解组织进行调解", .ordinary⟩
theorem rule_df8f935d28cb_51 (e : Evidence) :
    (review check_df8f935d28cb_51 e = success check_df8f935d28cb_51.mode ↔
      e.scope check_df8f935d28cb_51.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_df8f935d28cb_51 e = .yes ∧ e.actionRecord check_df8f935d28cb_51.action = .yes) ∧
    (review check_df8f935d28cb_51 e = .unused ↔
      e.scope check_df8f935d28cb_51.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_df8f935d28cb_51 e, unused_iff check_df8f935d28cb_51 e⟩
example : tests check_df8f935d28cb_51 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第三十四条（节选）　依法取得地理标志保护产品专用标志、地理标志证明商标使用权的生产经营者，可以将地理标志保护产品专用标志、地理标志证明商标用于其种植、生产的酿酒葡萄和葡萄酒的包装、容器、标签、说明书上，或者用于广告宣传、展览以及其他商业活动中。
可选行为记录
-/
def check_c53e3c463fea_34 : Rule :=
  ⟨"依法取得地理标志保护产品专用标志、地理标志证明商标使用权的生产经营者，", "将地理标志保护产品专用标志、地理标志证明商标用于其种植、生产的酿酒葡萄和葡萄酒的包装、容器、标签、说明书上，或者用于广告宣传、展览以及其他商业活动中", .ordinary⟩
theorem rule_c53e3c463fea_34 (e : Evidence) :
    (review check_c53e3c463fea_34 e = success check_c53e3c463fea_34.mode ↔
      e.scope check_c53e3c463fea_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c53e3c463fea_34 e = .yes ∧ e.actionRecord check_c53e3c463fea_34.action = .yes) ∧
    (review check_c53e3c463fea_34 e = .unused ↔
      e.scope check_c53e3c463fea_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c53e3c463fea_34 e, unused_iff check_c53e3c463fea_34 e⟩
example : tests check_c53e3c463fea_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第四十条（节选）　县级以上人民政府对非物质文化遗产代表性项目集中、特色鲜明、形式和内涵保持完整的村镇、街区或者特定区域，可以实行区域性整体保护。
可选行为记录
-/
def check_a37e4e8b3cfc_40 : Rule :=
  ⟨"县级以上人民政府对非物质文化遗产代表性项目集中、特色鲜明、形式和内涵保持完整的村镇、街区或者特定区域，", "实行区域性整体保护", .ordinary⟩
theorem rule_a37e4e8b3cfc_40 (e : Evidence) :
    (review check_a37e4e8b3cfc_40 e = success check_a37e4e8b3cfc_40.mode ↔
      e.scope check_a37e4e8b3cfc_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a37e4e8b3cfc_40 e = .yes ∧ e.actionRecord check_a37e4e8b3cfc_40.action = .yes) ∧
    (review check_a37e4e8b3cfc_40 e = .unused ↔
      e.scope check_a37e4e8b3cfc_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a37e4e8b3cfc_40 e, unused_iff check_a37e4e8b3cfc_40 e⟩
example : tests check_a37e4e8b3cfc_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
