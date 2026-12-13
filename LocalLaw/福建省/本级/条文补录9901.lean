import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第二十五条（节选）　保护基金可以通过政府投入、社会各界及海外捐赠、国际组织提供的保护经费等多渠道筹集。
可选行为记录
-/
def check_1a48c0d79d73_25 : Rule :=
  ⟨"保护基金", "通过政府投入、社会各界及海外捐赠、国际组织提供的保护经费等多渠道筹集", .ordinary⟩
theorem rule_1a48c0d79d73_25 (e : Evidence) :
    (review check_1a48c0d79d73_25 e = success check_1a48c0d79d73_25.mode ↔
      e.scope check_1a48c0d79d73_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1a48c0d79d73_25 e = .yes ∧ e.actionRecord check_1a48c0d79d73_25.action = .yes) ∧
    (review check_1a48c0d79d73_25 e = .unused ↔
      e.scope check_1a48c0d79d73_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1a48c0d79d73_25 e, unused_iff check_1a48c0d79d73_25 e⟩
example : tests check_1a48c0d79d73_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第三十二条（节选）　省人大常委会主任会议围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题、重大事项，可以研究确定若干件代表建议、批评和意见由主任会议成员分工重点督办。
可选行为记录
-/
def check_99fcf72dac5d_32 : Rule :=
  ⟨"省人大常委会主任会议围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题、重大事项，", "研究确定若干件代表建议、批评和意见由主任会议成员分工重点督办", .ordinary⟩
theorem rule_99fcf72dac5d_32 (e : Evidence) :
    (review check_99fcf72dac5d_32 e = success check_99fcf72dac5d_32.mode ↔
      e.scope check_99fcf72dac5d_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_99fcf72dac5d_32 e = .yes ∧ e.actionRecord check_99fcf72dac5d_32.action = .yes) ∧
    (review check_99fcf72dac5d_32 e = .unused ↔
      e.scope check_99fcf72dac5d_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_99fcf72dac5d_32 e, unused_iff check_99fcf72dac5d_32 e⟩
example : tests check_99fcf72dac5d_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第十九条（节选）　列入省人大常委会会议议程的任免案，在审议中发现有重大问题需要查清的，经主任会议提出，常务委员会会议同意，任免案可以暂不付表决。
暂缓表决记录
-/
def check_810702b3ed5d_19 : Rule :=
  ⟨"列入省人大常委会会议议程的任免案，在审议中发现有重大问题需要查清的，经主任会议提出，常务委员会会议同意，任免案", "暂不付表决", .deferVote⟩
theorem rule_810702b3ed5d_19 (e : Evidence) :
    (review check_810702b3ed5d_19 e = success check_810702b3ed5d_19.mode ↔
      e.scope check_810702b3ed5d_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_810702b3ed5d_19 e = .yes ∧ e.actionRecord check_810702b3ed5d_19.action = .yes) ∧
    (review check_810702b3ed5d_19 e = .unused ↔
      e.scope check_810702b3ed5d_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_810702b3ed5d_19 e, unused_iff check_810702b3ed5d_19 e⟩
example : tests check_810702b3ed5d_19 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第二十一条（节选）　通过省人大常委会代表资格审查委员会、特定问题调查委员会的人选，可以对每一项人选合并表决。
可选行为记录
-/
def check_810702b3ed5d_21 : Rule :=
  ⟨"通过省人大常委会代表资格审查委员会、特定问题调查委员会的人选，", "对每一项人选合并表决", .ordinary⟩
theorem rule_810702b3ed5d_21 (e : Evidence) :
    (review check_810702b3ed5d_21 e = success check_810702b3ed5d_21.mode ↔
      e.scope check_810702b3ed5d_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_810702b3ed5d_21 e = .yes ∧ e.actionRecord check_810702b3ed5d_21.action = .yes) ∧
    (review check_810702b3ed5d_21 e = .unused ↔
      e.scope check_810702b3ed5d_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_810702b3ed5d_21 e, unused_iff check_810702b3ed5d_21 e⟩
example : tests check_810702b3ed5d_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第二十六条（节选）　提议案的机关的负责人可以在常务委员会全体会议、联组会议上对议案作补充说明。
可选行为记录
-/
def check_4a0f2003a56d_26 : Rule :=
  ⟨"提议案的机关的负责人", "在常务委员会全体会议、联组会议上对议案作补充说明", .ordinary⟩
theorem rule_4a0f2003a56d_26 (e : Evidence) :
    (review check_4a0f2003a56d_26 e = success check_4a0f2003a56d_26.mode ↔
      e.scope check_4a0f2003a56d_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4a0f2003a56d_26 e = .yes ∧ e.actionRecord check_4a0f2003a56d_26.action = .yes) ∧
    (review check_4a0f2003a56d_26 e = .unused ↔
      e.scope check_4a0f2003a56d_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4a0f2003a56d_26 e, unused_iff check_4a0f2003a56d_26 e⟩
example : tests check_4a0f2003a56d_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第三十三条（节选）　主任会议可以决定将报告交有关的专门委员会审议，提出意见。
可选行为记录
-/
def check_4a0f2003a56d_33 : Rule :=
  ⟨"主任会议", "决定将报告交有关的专门委员会审议，提出意见", .ordinary⟩
theorem rule_4a0f2003a56d_33 (e : Evidence) :
    (review check_4a0f2003a56d_33 e = success check_4a0f2003a56d_33.mode ↔
      e.scope check_4a0f2003a56d_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4a0f2003a56d_33 e = .yes ∧ e.actionRecord check_4a0f2003a56d_33.action = .yes) ∧
    (review check_4a0f2003a56d_33 e = .unused ↔
      e.scope check_4a0f2003a56d_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4a0f2003a56d_33 e, unused_iff check_4a0f2003a56d_33 e⟩
example : tests check_4a0f2003a56d_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第四十二条（节选）　根据常务委员会工作安排或者受主任会议委托，专门委员会可以就有关问题开展调研询问，并提出开展调研询问情况的报告。
可选行为记录
-/
def check_4a0f2003a56d_42 : Rule :=
  ⟨"根据常务委员会工作安排或者受主任会议委托，专门委员会", "就有关问题开展调研询问，并提出开展调研询问情况的报告", .ordinary⟩
theorem rule_4a0f2003a56d_42 (e : Evidence) :
    (review check_4a0f2003a56d_42 e = success check_4a0f2003a56d_42.mode ↔
      e.scope check_4a0f2003a56d_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4a0f2003a56d_42 e = .yes ∧ e.actionRecord check_4a0f2003a56d_42.action = .yes) ∧
    (review check_4a0f2003a56d_42 e = .unused ↔
      e.scope check_4a0f2003a56d_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4a0f2003a56d_42 e, unused_iff check_4a0f2003a56d_42 e⟩
example : tests check_4a0f2003a56d_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第二十一条（节选）　秘书处由秘书长和副秘书长若干人组成，根据需要可以分设若干工作组。
可选行为记录
-/
def check_5c39907991c8_21 : Rule :=
  ⟨"秘书处由秘书长和副秘书长若干人组成，根据需要", "分设若干工作组", .ordinary⟩
theorem rule_5c39907991c8_21 (e : Evidence) :
    (review check_5c39907991c8_21 e = success check_5c39907991c8_21.mode ↔
      e.scope check_5c39907991c8_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5c39907991c8_21 e = .yes ∧ e.actionRecord check_5c39907991c8_21.action = .yes) ∧
    (review check_5c39907991c8_21 e = .unused ↔
      e.scope check_5c39907991c8_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5c39907991c8_21 e, unused_iff check_5c39907991c8_21 e⟩
example : tests check_5c39907991c8_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省企业职工合法权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286280f8218d
原文节选
第二十二条（节选）　劳动仲裁部门和人民法院仲裁、审理劳动争议案件，对于交纳仲裁费、诉讼费确有困难的职工当事人，经企业所在地工会组织证明，可以批准其减免或缓交。
可选行为记录
-/
def check_f623fb229e98_22 : Rule :=
  ⟨"劳动仲裁部门和人民法院仲裁、审理劳动争议案件，对于交纳仲裁费、诉讼费确有困难的职工当事人，经企业所在地工会组织证明，", "批准其减免或缓交", .ordinary⟩
theorem rule_f623fb229e98_22 (e : Evidence) :
    (review check_f623fb229e98_22 e = success check_f623fb229e98_22.mode ↔
      e.scope check_f623fb229e98_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f623fb229e98_22 e = .yes ∧ e.actionRecord check_f623fb229e98_22.action = .yes) ∧
    (review check_f623fb229e98_22 e = .unused ↔
      e.scope check_f623fb229e98_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f623fb229e98_22 e, unused_iff check_f623fb229e98_22 e⟩
example : tests check_f623fb229e98_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文节选
第二十四条（节选）　在集体合同规定的期限内，经双方协商一致，可以对集体合同进行变更或者解除。
可选行为记录
-/
def check_4f4d54f4ee91_24 : Rule :=
  ⟨"在集体合同规定的期限内，经双方协商一致，", "对集体合同进行变更或者解除", .ordinary⟩
theorem rule_4f4d54f4ee91_24 (e : Evidence) :
    (review check_4f4d54f4ee91_24 e = success check_4f4d54f4ee91_24.mode ↔
      e.scope check_4f4d54f4ee91_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4f4d54f4ee91_24 e = .yes ∧ e.actionRecord check_4f4d54f4ee91_24.action = .yes) ∧
    (review check_4f4d54f4ee91_24 e = .unused ↔
      e.scope check_4f4d54f4ee91_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4f4d54f4ee91_24 e, unused_iff check_4f4d54f4ee91_24 e⟩
example : tests check_4f4d54f4ee91_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第九条（节选）　台湾同胞可以代理闽台农业合作招商业务，开展闽台农业合作项目的策划，参与举办农业经贸活动。
可选行为记录
-/
def check_ef0f175013c2_9 : Rule :=
  ⟨"台湾同胞", "代理闽台农业合作招商业务，开展闽台农业合作项目的策划，参与举办农业经贸活动", .ordinary⟩
theorem rule_ef0f175013c2_9 (e : Evidence) :
    (review check_ef0f175013c2_9 e = success check_ef0f175013c2_9.mode ↔
      e.scope check_ef0f175013c2_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ef0f175013c2_9 e = .yes ∧ e.actionRecord check_ef0f175013c2_9.action = .yes) ∧
    (review check_ef0f175013c2_9 e = .unused ↔
      e.scope check_ef0f175013c2_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ef0f175013c2_9 e, unused_iff check_ef0f175013c2_9 e⟩
example : tests check_ef0f175013c2_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第十条（节选）　从事闽台农业合作的台湾同胞，可以依法发起或者参加农民专业合作经济组织。
可选行为记录
-/
def check_ef0f175013c2_10 : Rule :=
  ⟨"从事闽台农业合作的台湾同胞，", "依法发起或者参加农民专业合作经济组织", .ordinary⟩
theorem rule_ef0f175013c2_10 (e : Evidence) :
    (review check_ef0f175013c2_10 e = success check_ef0f175013c2_10.mode ↔
      e.scope check_ef0f175013c2_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ef0f175013c2_10 e = .yes ∧ e.actionRecord check_ef0f175013c2_10.action = .yes) ∧
    (review check_ef0f175013c2_10 e = .unused ↔
      e.scope check_ef0f175013c2_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ef0f175013c2_10 e, unused_iff check_ef0f175013c2_10 e⟩
example : tests check_ef0f175013c2_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省促进闽台职业教育合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff842b40be
原文节选
第十六条（节选）　台湾地区有关机构颁发的职业教育及相关技能证书，经省、设区的市人民政府教育、人力资源和社会保障行政部门确认，可以在本省适用。
可选行为记录
-/
def check_52a10519b3e4_16 : Rule :=
  ⟨"台湾地区有关机构颁发的职业教育及相关技能证书，经省、设区的市人民政府教育、人力资源和社会保障行政部门确认，", "在本省适用", .ordinary⟩
theorem rule_52a10519b3e4_16 (e : Evidence) :
    (review check_52a10519b3e4_16 e = success check_52a10519b3e4_16.mode ↔
      e.scope check_52a10519b3e4_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_52a10519b3e4_16 e = .yes ∧ e.actionRecord check_52a10519b3e4_16.action = .yes) ∧
    (review check_52a10519b3e4_16 e = .unused ↔
      e.scope check_52a10519b3e4_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_52a10519b3e4_16 e, unused_iff check_52a10519b3e4_16 e⟩
example : tests check_52a10519b3e4_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省促进闽台职业教育合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff842b40be
原文节选
第十七条（节选）　受聘于从事闽台职业教育合作的院校、科研机构的台湾同胞可以作为项目负责人申请本省相关学科领域的科研项目。
可选行为记录
-/
def check_52a10519b3e4_17 : Rule :=
  ⟨"受聘于从事闽台职业教育合作的院校、科研机构的台湾同胞", "作为项目负责人申请本省相关学科领域的科研项目", .ordinary⟩
theorem rule_52a10519b3e4_17 (e : Evidence) :
    (review check_52a10519b3e4_17 e = success check_52a10519b3e4_17.mode ↔
      e.scope check_52a10519b3e4_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_52a10519b3e4_17 e = .yes ∧ e.actionRecord check_52a10519b3e4_17.action = .yes) ∧
    (review check_52a10519b3e4_17 e = .unused ↔
      e.scope check_52a10519b3e4_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_52a10519b3e4_17 e, unused_iff check_52a10519b3e4_17 e⟩
example : tests check_52a10519b3e4_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省促进首台（套）技术装备推广应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f08aa998963b6
原文节选
第十六条（节选）　经省人民政府工业和信息化部门评定的国内先进首批次重点新材料和首版次软件的研制和推广应用，可以参照本条例执行。
可选行为记录
-/
def check_adacbab48a8b_16 : Rule :=
  ⟨"经省人民政府工业和信息化部门评定的国内先进首批次重点新材料和首版次软件的研制和推广应用，", "参照本条例执行", .ordinary⟩
theorem rule_adacbab48a8b_16 (e : Evidence) :
    (review check_adacbab48a8b_16 e = success check_adacbab48a8b_16.mode ↔
      e.scope check_adacbab48a8b_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_adacbab48a8b_16 e = .yes ∧ e.actionRecord check_adacbab48a8b_16.action = .yes) ∧
    (review check_adacbab48a8b_16 e = .unused ↔
      e.scope check_adacbab48a8b_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_adacbab48a8b_16 e, unused_iff check_adacbab48a8b_16 e⟩
example : tests check_adacbab48a8b_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第十七条（节选）　散居的少数民族每一代表所代表的人口数，可以少于当地人民代表大会每一代表所代表的人口数。
可选行为记录
-/
def check_27c48bbf3fdd_17 : Rule :=
  ⟨"散居的少数民族每一代表所代表的人口数，", "少于当地人民代表大会每一代表所代表的人口数", .ordinary⟩
theorem rule_27c48bbf3fdd_17 (e : Evidence) :
    (review check_27c48bbf3fdd_17 e = success check_27c48bbf3fdd_17.mode ↔
      e.scope check_27c48bbf3fdd_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_27c48bbf3fdd_17 e = .yes ∧ e.actionRecord check_27c48bbf3fdd_17.action = .yes) ∧
    (review check_27c48bbf3fdd_17 e = .unused ↔
      e.scope check_27c48bbf3fdd_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_27c48bbf3fdd_17 e, unused_iff check_27c48bbf3fdd_17 e⟩
example : tests check_27c48bbf3fdd_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第二十二条（节选）　有少数民族聚居的县、乡两级人民代表大会代表的产生，按照当地的民族关系和居住状况，各少数民族选民可以单独选举或者联合选举。
可选行为记录
-/
def check_27c48bbf3fdd_22 : Rule :=
  ⟨"有少数民族聚居的县、乡两级人民代表大会代表的产生，按照当地的民族关系和居住状况，各少数民族选民", "单独选举或者联合选举", .ordinary⟩
theorem rule_27c48bbf3fdd_22 (e : Evidence) :
    (review check_27c48bbf3fdd_22 e = success check_27c48bbf3fdd_22.mode ↔
      e.scope check_27c48bbf3fdd_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_27c48bbf3fdd_22 e = .yes ∧ e.actionRecord check_27c48bbf3fdd_22.action = .yes) ∧
    (review check_27c48bbf3fdd_22 e = .unused ↔
      e.scope check_27c48bbf3fdd_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_27c48bbf3fdd_22 e, unused_iff check_27c48bbf3fdd_22 e⟩
example : tests check_27c48bbf3fdd_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第三十五条（节选）　国家安全机关工作人员依法执行紧急任务时，经出示工作证件，可以优先进入需凭票证出入的场所。
可选行为记录
-/
def check_d97fede34703_35 : Rule :=
  ⟨"国家安全机关工作人员依法执行紧急任务时，经出示工作证件，", "优先进入需凭票证出入的场所", .ordinary⟩
theorem rule_d97fede34703_35 (e : Evidence) :
    (review check_d97fede34703_35 e = success check_d97fede34703_35.mode ↔
      e.scope check_d97fede34703_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d97fede34703_35 e = .yes ∧ e.actionRecord check_d97fede34703_35.action = .yes) ∧
    (review check_d97fede34703_35 e = .unused ↔
      e.scope check_d97fede34703_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d97fede34703_35 e, unused_iff check_d97fede34703_35 e⟩
example : tests check_d97fede34703_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第五十条（节选）　省人民政府可以根据本条例和国家有关规定，就地方金融组织的监督管理、风险处置制定实施细则。
可选行为记录
-/
def check_1559be5bd051_50 : Rule :=
  ⟨"省人民政府", "根据本条例和国家有关规定，就地方金融组织的监督管理、风险处置制定实施细则", .ordinary⟩
theorem rule_1559be5bd051_50 (e : Evidence) :
    (review check_1559be5bd051_50 e = success check_1559be5bd051_50.mode ↔
      e.scope check_1559be5bd051_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1559be5bd051_50 e = .yes ∧ e.actionRecord check_1559be5bd051_50.action = .yes) ∧
    (review check_1559be5bd051_50 e = .unused ↔
      e.scope check_1559be5bd051_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1559be5bd051_50 e, unused_iff check_1559be5bd051_50 e⟩
example : tests check_1559be5bd051_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第十七条（节选）　城市卫生责任区的清扫、保洁，粪便、各种垃圾的收集、清运，厕所的保洁，化粪池的清掏，责任单位或个人可自行完成，也可以委托环境卫生专业单位完成。
可选委托记录
-/
def check_a67a2579b4a4_17 : Rule :=
  ⟨"城市卫生责任区的清扫、保洁，粪便、各种垃圾的收集、清运，厕所的保洁，化粪池的清掏，责任单位或个人可自行完成，也", "委托环境卫生专业单位完成", .delegate⟩
theorem rule_a67a2579b4a4_17 (e : Evidence) :
    (review check_a67a2579b4a4_17 e = success check_a67a2579b4a4_17.mode ↔
      e.scope check_a67a2579b4a4_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a67a2579b4a4_17 e = .yes ∧ e.actionRecord check_a67a2579b4a4_17.action = .yes) ∧
    (review check_a67a2579b4a4_17 e = .unused ↔
      e.scope check_a67a2579b4a4_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a67a2579b4a4_17 e, unused_iff check_a67a2579b4a4_17 e⟩
example : tests check_a67a2579b4a4_17 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第三十一条（节选）　本条例实施前参加社会基本养老保险，累计工作满十五年，实施后退休且个人缴费年限和视同缴费年限不满十五年的参保人员，可以补足十五年，按月享受基本养老金。
可选行为记录
-/
def check_ba140424a521_31 : Rule :=
  ⟨"本条例实施前参加社会基本养老保险，累计工作满十五年，实施后退休且个人缴费年限和视同缴费年限不满十五年的参保人员，", "补足十五年，按月享受基本养老金", .ordinary⟩
theorem rule_ba140424a521_31 (e : Evidence) :
    (review check_ba140424a521_31 e = success check_ba140424a521_31.mode ↔
      e.scope check_ba140424a521_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ba140424a521_31 e = .yes ∧ e.actionRecord check_ba140424a521_31.action = .yes) ∧
    (review check_ba140424a521_31 e = .unused ↔
      e.scope check_ba140424a521_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ba140424a521_31 e, unused_iff check_ba140424a521_31 e⟩
example : tests check_ba140424a521_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第三十三条（节选）　行政机关对与履行行政管理职责有关的民商事纠纷，可以根据当事人申请依法作出裁决，并告知当事人救济途径。
可选行为记录
-/
def check_9f21feb486e4_33 : Rule :=
  ⟨"行政机关对与履行行政管理职责有关的民商事纠纷，", "根据当事人申请依法作出裁决，并告知当事人救济途径", .ordinary⟩
theorem rule_9f21feb486e4_33 (e : Evidence) :
    (review check_9f21feb486e4_33 e = success check_9f21feb486e4_33.mode ↔
      e.scope check_9f21feb486e4_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9f21feb486e4_33 e = .yes ∧ e.actionRecord check_9f21feb486e4_33.action = .yes) ∧
    (review check_9f21feb486e4_33 e = .unused ↔
      e.scope check_9f21feb486e4_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9f21feb486e4_33 e, unused_iff check_9f21feb486e4_33 e⟩
example : tests check_9f21feb486e4_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第十八条（节选）　台湾同胞投资者经批准可以在台湾同胞投资企业集中的地区兴办台胞子女学校。
可选行为记录
-/
def check_c72ec35c080a_18 : Rule :=
  ⟨"台湾同胞投资者经批准", "在台湾同胞投资企业集中的地区兴办台胞子女学校", .ordinary⟩
theorem rule_c72ec35c080a_18 (e : Evidence) :
    (review check_c72ec35c080a_18 e = success check_c72ec35c080a_18.mode ↔
      e.scope check_c72ec35c080a_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c72ec35c080a_18 e = .yes ∧ e.actionRecord check_c72ec35c080a_18.action = .yes) ∧
    (review check_c72ec35c080a_18 e = .unused ↔
      e.scope check_c72ec35c080a_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c72ec35c080a_18 e, unused_iff check_c72ec35c080a_18 e⟩
example : tests check_c72ec35c080a_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第三十二条（节选）　涉台文物相对集中、体现海峡两岸历史关系的村镇、街区，可以依法申报历史文化名镇、名村和历史文化街区。
可选行为记录
-/
def check_a0463a945a8f_32 : Rule :=
  ⟨"涉台文物相对集中、体现海峡两岸历史关系的村镇、街区，", "依法申报历史文化名镇、名村和历史文化街区", .ordinary⟩
theorem rule_a0463a945a8f_32 (e : Evidence) :
    (review check_a0463a945a8f_32 e = success check_a0463a945a8f_32.mode ↔
      e.scope check_a0463a945a8f_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a0463a945a8f_32 e = .yes ∧ e.actionRecord check_a0463a945a8f_32.action = .yes) ∧
    (review check_a0463a945a8f_32 e = .unused ↔
      e.scope check_a0463a945a8f_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a0463a945a8f_32 e, unused_iff check_a0463a945a8f_32 e⟩
example : tests check_a0463a945a8f_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第五十条（节选）　经过台湾相关部门登记注册的澎湖、金门、马祖的导游员可以带领台湾旅游团到本省境内开展导游讲解活动。
可选行为记录
-/
def check_50df47bf24e8_50 : Rule :=
  ⟨"经过台湾相关部门登记注册的澎湖、金门、马祖的导游员", "带领台湾旅游团到本省境内开展导游讲解活动", .ordinary⟩
theorem rule_50df47bf24e8_50 (e : Evidence) :
    (review check_50df47bf24e8_50 e = success check_50df47bf24e8_50.mode ↔
      e.scope check_50df47bf24e8_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_50df47bf24e8_50 e = .yes ∧ e.actionRecord check_50df47bf24e8_50.action = .yes) ∧
    (review check_50df47bf24e8_50 e = .unused ↔
      e.scope check_50df47bf24e8_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_50df47bf24e8_50 e, unused_iff check_50df47bf24e8_50 e⟩
example : tests check_50df47bf24e8_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第三十六条（节选）　林农合法权益受到侵犯时，可以向县级以上人民政府及其有关主管部门投诉，或者依法向人民法院提起诉讼。
可选行为记录
-/
def check_16e65e9f344c_36 : Rule :=
  ⟨"林农合法权益受到侵犯时，", "向县级以上人民政府及其有关主管部门投诉，或者依法向人民法院提起诉讼", .ordinary⟩
theorem rule_16e65e9f344c_36 (e : Evidence) :
    (review check_16e65e9f344c_36 e = success check_16e65e9f344c_36.mode ↔
      e.scope check_16e65e9f344c_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_16e65e9f344c_36 e = .yes ∧ e.actionRecord check_16e65e9f344c_36.action = .yes) ∧
    (review check_16e65e9f344c_36 e = .unused ↔
      e.scope check_16e65e9f344c_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_16e65e9f344c_36 e, unused_iff check_16e65e9f344c_36 e⟩
example : tests check_16e65e9f344c_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第五十八条（节选）　县级以上地方人民代表大会常务委员会可以采取听取本级地方人民政府专项工作报告、执法检查、质询、询问或者组织代表视察等方式，加强对本行政区域民营经济促进工作的监督。
可选行为记录
-/
def check_7598e0f34fdd_58 : Rule :=
  ⟨"县级以上地方人民代表大会常务委员会", "采取听取本级地方人民政府专项工作报告、执法检查、质询、询问或者组织代表视察等方式，加强对本行政区域民营经济促进工作的监督", .ordinary⟩
theorem rule_7598e0f34fdd_58 (e : Evidence) :
    (review check_7598e0f34fdd_58 e = success check_7598e0f34fdd_58.mode ↔
      e.scope check_7598e0f34fdd_58.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7598e0f34fdd_58 e = .yes ∧ e.actionRecord check_7598e0f34fdd_58.action = .yes) ∧
    (review check_7598e0f34fdd_58 e = .unused ↔
      e.scope check_7598e0f34fdd_58.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7598e0f34fdd_58 e, unused_iff check_7598e0f34fdd_58 e⟩
example : tests check_7598e0f34fdd_58 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第三十四条（节选）　对重点区域、重大生产建设项目水土流失动态，可以根据实际情况适时发布。
可选行为记录
-/
def check_2b2492101078_34 : Rule :=
  ⟨"对重点区域、重大生产建设项目水土流失动态，", "根据实际情况适时发布", .ordinary⟩
theorem rule_2b2492101078_34 (e : Evidence) :
    (review check_2b2492101078_34 e = success check_2b2492101078_34.mode ↔
      e.scope check_2b2492101078_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2b2492101078_34 e = .yes ∧ e.actionRecord check_2b2492101078_34.action = .yes) ∧
    (review check_2b2492101078_34 e = .unused ↔
      e.scope check_2b2492101078_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2b2492101078_34 e, unused_iff check_2b2492101078_34 e⟩
example : tests check_2b2492101078_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第十二条（节选）　业主大会首次会议筹备经费根据物业服务区域规模、业主户数和建筑面积等因素确定，可以通过业主自愿承担、建设单位赞助、政府财政补助等方式筹集。
可选行为记录
-/
def check_52156570acf2_12 : Rule :=
  ⟨"业主大会首次会议筹备经费根据物业服务区域规模、业主户数和建筑面积等因素确定，", "通过业主自愿承担、建设单位赞助、政府财政补助等方式筹集", .ordinary⟩
theorem rule_52156570acf2_12 (e : Evidence) :
    (review check_52156570acf2_12 e = success check_52156570acf2_12.mode ↔
      e.scope check_52156570acf2_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_52156570acf2_12 e = .yes ∧ e.actionRecord check_52156570acf2_12.action = .yes) ∧
    (review check_52156570acf2_12 e = .unused ↔
      e.scope check_52156570acf2_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_52156570acf2_12 e, unused_iff check_52156570acf2_12 e⟩
example : tests check_52156570acf2_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第六十条（节选）　为了保护社会公共利益，对污染环境、破坏生态并造成实际损害或者存在重大损害风险的行为，法律规定的机关和社会组织，可以依法向人民法院提起生态环境公益诉讼。
可选行为记录
-/
def check_476cf185ee3b_60 : Rule :=
  ⟨"为了保护社会公共利益，对污染环境、破坏生态并造成实际损害或者存在重大损害风险的行为，法律规定的机关和社会组织，", "依法向人民法院提起生态环境公益诉讼", .ordinary⟩
theorem rule_476cf185ee3b_60 (e : Evidence) :
    (review check_476cf185ee3b_60 e = success check_476cf185ee3b_60.mode ↔
      e.scope check_476cf185ee3b_60.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_476cf185ee3b_60 e = .yes ∧ e.actionRecord check_476cf185ee3b_60.action = .yes) ∧
    (review check_476cf185ee3b_60 e = .unused ↔
      e.scope check_476cf185ee3b_60.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_476cf185ee3b_60 e, unused_iff check_476cf185ee3b_60 e⟩
example : tests check_476cf185ee3b_60 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第二十三条（节选）　市场信用信息可以通过依法公开、信用主体主动公开、市场信用信息采集单位依法提供或者与信用主体约定的其他方式公开。
可选行为记录
-/
def check_57dff31da651_23 : Rule :=
  ⟨"市场信用信息", "通过依法公开、信用主体主动公开、市场信用信息采集单位依法提供或者与信用主体约定的其他方式公开", .ordinary⟩
theorem rule_57dff31da651_23 (e : Evidence) :
    (review check_57dff31da651_23 e = success check_57dff31da651_23.mode ↔
      e.scope check_57dff31da651_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_57dff31da651_23 e = .yes ∧ e.actionRecord check_57dff31da651_23.action = .yes) ∧
    (review check_57dff31da651_23 e = .unused ↔
      e.scope check_57dff31da651_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_57dff31da651_23 e, unused_iff check_57dff31da651_23 e⟩
example : tests check_57dff31da651_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f954203a03
原文节选
第十六条（节选）　鼓励企业结合自身文化活动和职工培训开展社会科学普及活动，有条件的可以面向公众开放企业内部的社会科学普及场馆及设施。
可选行为记录
-/
def check_aa9f8bfcad5f_16 : Rule :=
  ⟨"鼓励企业结合自身文化活动和职工培训开展社会科学普及活动，有条件的", "面向公众开放企业内部的社会科学普及场馆及设施", .ordinary⟩
theorem rule_aa9f8bfcad5f_16 (e : Evidence) :
    (review check_aa9f8bfcad5f_16 e = success check_aa9f8bfcad5f_16.mode ↔
      e.scope check_aa9f8bfcad5f_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_aa9f8bfcad5f_16 e = .yes ∧ e.actionRecord check_aa9f8bfcad5f_16.action = .yes) ∧
    (review check_aa9f8bfcad5f_16 e = .unused ↔
      e.scope check_aa9f8bfcad5f_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_aa9f8bfcad5f_16 e, unused_iff check_aa9f8bfcad5f_16 e⟩
example : tests check_aa9f8bfcad5f_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第二十九条（节选）　县级人民政府可以根据本地区经济社会发展水平，扩大由政府承担基本丧葬服务费的对象范围。
可选行为记录
-/
def check_852b3b54a213_29 : Rule :=
  ⟨"县级人民政府", "根据本地区经济社会发展水平，扩大由政府承担基本丧葬服务费的对象范围", .ordinary⟩
theorem rule_852b3b54a213_29 (e : Evidence) :
    (review check_852b3b54a213_29 e = success check_852b3b54a213_29.mode ↔
      e.scope check_852b3b54a213_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_852b3b54a213_29 e = .yes ∧ e.actionRecord check_852b3b54a213_29.action = .yes) ∧
    (review check_852b3b54a213_29 e = .unused ↔
      e.scope check_852b3b54a213_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_852b3b54a213_29 e, unused_iff check_852b3b54a213_29 e⟩
example : tests check_852b3b54a213_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
