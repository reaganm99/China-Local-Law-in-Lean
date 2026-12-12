import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文节选
第二十八条（节选）　盟行政公署、设区的市以上人民政府管理专利工作的部门应当建立技术调查官专家库，
同一记录办理事项核对
-/
def check_732d5ae21aba_28 : Rule :=
  ⟨"盟行政公署、设区的市以上人民政府管理专利工作的部门应当", false, .actBuild, "技术调查官专家库"⟩
theorem rule_732d5ae21aba_28 (e : Evidence) :
    review check_732d5ae21aba_28 e = .matched ↔ backed check_732d5ae21aba_28 e :=
  matched_iff check_732d5ae21aba_28 e
example : tests check_732d5ae21aba_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d0fe07a1
原文节选
第十八条（节选）　管护者应当落实管护经费和措施，
同一记录办理事项核对
-/
def check_8070c128766c_18 : Rule :=
  ⟨"管护者应当", false, .actImplement, "管护经费和措施"⟩
theorem rule_8070c128766c_18 (e : Evidence) :
    review check_8070c128766c_18 e = .matched ↔ backed check_8070c128766c_18 e :=
  matched_iff check_8070c128766c_18 e
example : tests check_8070c128766c_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文节选
第二十一条（节选）　有色金属冶炼（不含氧化铝）、钢铁、水泥、燃煤发电、平板玻璃、焦化、石化和化工等行业应当执行大气污染物特别排放限值，
同一记录办理事项核对
-/
def check_53686dbd0bf8_21 : Rule :=
  ⟨"有色金属冶炼（不含氧化铝）、钢铁、水泥、燃煤发电、平板玻璃、焦化、石化和化工等行业应当", false, .actExecute, "大气污染物特别排放限值"⟩
theorem rule_53686dbd0bf8_21 (e : Evidence) :
    review check_53686dbd0bf8_21 e = .matched ↔ backed check_53686dbd0bf8_21 e :=
  matched_iff check_53686dbd0bf8_21 e
example : tests check_53686dbd0bf8_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文节选
第二十二条（节选）　粉状物料应当采取密闭措施储存，
同一记录办理事项核对
-/
def check_53686dbd0bf8_22 : Rule :=
  ⟨"粉状物料应当", false, .actTake, "密闭措施储存"⟩
theorem rule_53686dbd0bf8_22 (e : Evidence) :
    review check_53686dbd0bf8_22 e = .matched ↔ backed check_53686dbd0bf8_22 e :=
  matched_iff check_53686dbd0bf8_22 e
example : tests check_53686dbd0bf8_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第二十一条（节选）　列入本次会议议程的代表议案，提案人和有关专门委员会和常务委员会有关工作机构，应当提供必要的资料。
同一记录办理事项核对
-/
def check_6e1a6b7767d7_21 : Rule :=
  ⟨"列入本次会议议程的代表议案，提案人和有关专门委员会和常务委员会有关工作机构，应当", false, .actSupply, "必要的资料"⟩
theorem rule_6e1a6b7767d7_21 (e : Evidence) :
    review check_6e1a6b7767d7_21 e = .matched ↔ backed check_6e1a6b7767d7_21 e :=
  matched_iff check_6e1a6b7767d7_21 e
example : tests check_6e1a6b7767d7_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第二十四条（节选）　专门委员会应当召开委员会全体会议对相关工作机构提出的代表议案审议工作的安排建议进行研究。
同一记录办理事项核对
-/
def check_6e1a6b7767d7_24 : Rule :=
  ⟨"专门委员会应当", false, .actConvene, "委员会全体会议对相关工作机构提出的代表议案审议工作的安排建议进行研究"⟩
theorem rule_6e1a6b7767d7_24 (e : Evidence) :
    review check_6e1a6b7767d7_24 e = .matched ↔ backed check_6e1a6b7767d7_24 e :=
  matched_iff check_6e1a6b7767d7_24 e
example : tests check_6e1a6b7767d7_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第三十九条（节选）　法制委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_da16ed88b4cb_39 : Rule :=
  ⟨"法制委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_da16ed88b4cb_39 (e : Evidence) :
    review check_da16ed88b4cb_39 e = .matched ↔ backed check_da16ed88b4cb_39 e :=
  matched_iff check_da16ed88b4cb_39 e
example : tests check_da16ed88b4cb_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a681865373
原文节选
第十三条（节选）　也可以邀请本盟的全国人民代表大会代表和自治区人民代表大会代表列席会议。
同一记录可选事项核对
-/
def check_74bbc57e69f8_13 : Rule :=
  ⟨"也可以", true, .actInvite, "本盟的全国人民代表大会代表和自治区人民代表大会代表列席会议"⟩
theorem rule_74bbc57e69f8_13 (e : Evidence) :
    review check_74bbc57e69f8_13 e = .matched ↔ backed check_74bbc57e69f8_13 e :=
  matched_iff check_74bbc57e69f8_13 e
example : tests check_74bbc57e69f8_13 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a681865373
原文节选
第十九条（节选）　盟行政公署、盟监察委员会、盟中级人民法院、自治区人民检察院盟分院召开全盟工作会议或者其他重要会议，应当邀请盟工作委员会的负责人参加会议。
同一记录办理事项核对
-/
def check_74bbc57e69f8_19 : Rule :=
  ⟨"盟行政公署、盟监察委员会、盟中级人民法院、自治区人民检察院盟分院召开全盟工作会议或者其他重要会议，应当", false, .actInvite, "盟工作委员会的负责人参加会议"⟩
theorem rule_74bbc57e69f8_19 (e : Evidence) :
    review check_74bbc57e69f8_19 e = .matched ↔ backed check_74bbc57e69f8_19 e :=
  matched_iff check_74bbc57e69f8_19 e
example : tests check_74bbc57e69f8_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第二十九条（节选）　常务委员会分组会议对议案或者有关的报告进行审议的时候，应当通知有关部门派人到会，
同一记录办理事项核对
-/
def check_b034799a37f9_29 : Rule :=
  ⟨"常务委员会分组会议对议案或者有关的报告进行审议的时候，应当", false, .actNotify, "有关部门派人到会"⟩
theorem rule_b034799a37f9_29 (e : Evidence) :
    review check_b034799a37f9_29 e = .matched ↔ backed check_b034799a37f9_29 e :=
  matched_iff check_b034799a37f9_29 e
example : tests check_b034799a37f9_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第六条（节选）　协商双方必须履行工资集体合同，
同一记录办理事项核对
-/
def check_4a1dbb6d9782_6 : Rule :=
  ⟨"协商双方必须", false, .actFulfill, "工资集体合同"⟩
theorem rule_4a1dbb6d9782_6 (e : Evidence) :
    review check_4a1dbb6d9782_6 e = .matched ↔ backed check_4a1dbb6d9782_6 e :=
  matched_iff check_4a1dbb6d9782_6 e
example : tests check_4a1dbb6d9782_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第八条（节选）　供销合作社应当制定章程，
同一记录办理事项核对
-/
def check_a4a016223cd9_8 : Rule :=
  ⟨"供销合作社应当", false, .actMake, "章程"⟩
theorem rule_a4a016223cd9_8 (e : Evidence) :
    review check_a4a016223cd9_8 e = .matched ↔ backed check_a4a016223cd9_8 e :=
  matched_iff check_a4a016223cd9_8 e
example : tests check_a4a016223cd9_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文节选
第二十七条（节选）　对从事科技成果转化、应用技术研究开发和基础研究的人员应当采取分类的专业技术职称评聘和考核评价标准。
同一记录办理事项核对
-/
def check_f430d07044b0_27 : Rule :=
  ⟨"对从事科技成果转化、应用技术研究开发和基础研究的人员应当", false, .actTake, "分类的专业技术职称评聘和考核评价标准"⟩
theorem rule_f430d07044b0_27 (e : Evidence) :
    review check_f430d07044b0_27 e = .matched ↔ backed check_f430d07044b0_27 e :=
  matched_iff check_f430d07044b0_27 e
example : tests check_f430d07044b0_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第二十二条（节选）　旗县级以上人民政府应当履行属地监管职责，
同一记录办理事项核对
-/
def check_fc13c1e6f29c_22 : Rule :=
  ⟨"旗县级以上人民政府应当", false, .actFulfill, "属地监管职责"⟩
theorem rule_fc13c1e6f29c_22 (e : Evidence) :
    review check_fc13c1e6f29c_22 e = .matched ↔ backed check_fc13c1e6f29c_22 e :=
  matched_iff check_fc13c1e6f29c_22 e
example : tests check_fc13c1e6f29c_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第六十三条（节选）　任何组织和个人对全方位建设模范自治区促进工作有向国家机关提出批评建议的权利，对国家机关及其工作人员在全方位建设模范自治区工作中的违法失职行为可以提出申诉、控告和检举。
同一记录可选事项核对
-/
def check_930d1af38599_63 : Rule :=
  ⟨"任何组织和个人对全方位建设模范自治区促进工作有向国家机关提出批评建议的权利，对国家机关及其工作人员在全方位建设模范自治区工作中的违法失职行为可以", true, .actPropose, "申诉、控告和检举"⟩
theorem rule_930d1af38599_63 (e : Evidence) :
    review check_930d1af38599_63 e = .matched ↔ backed check_930d1af38599_63 e :=
  matched_iff check_930d1af38599_63 e
example : tests check_930d1af38599_63 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第三条（节选）　公共信用信息的归集、披露、应用及其管理和服务活动，应当遵循合法、安全、客观、真实、准确、及时的原则，
同一记录办理事项核对
-/
def check_d3c87271b1e8_3 : Rule :=
  ⟨"公共信用信息的归集、披露、应用及其管理和服务活动，应当", false, .actFollow, "合法、安全、客观、真实、准确、及时的原则"⟩
theorem rule_d3c87271b1e8_3 (e : Evidence) :
    review check_d3c87271b1e8_3 e = .matched ↔ backed check_d3c87271b1e8_3 e :=
  matched_iff check_d3c87271b1e8_3 e
example : tests check_d3c87271b1e8_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第十七条（节选）　招聘辅警应当遵循公开、平等、竞争、择优的原则，
同一记录办理事项核对
-/
def check_44d81e1be872_17 : Rule :=
  ⟨"招聘辅警应当", false, .actFollow, "公开、平等、竞争、择优的原则"⟩
theorem rule_44d81e1be872_17 (e : Evidence) :
    review check_44d81e1be872_17 e = .matched ↔ backed check_44d81e1be872_17 e :=
  matched_iff check_44d81e1be872_17 e
example : tests check_44d81e1be872_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第二十九条（节选）　施工单位在公路工程交工验收前应当完成合同约定的各项内容，
同一记录办理事项核对
-/
def check_a1c634755d37_29 : Rule :=
  ⟨"施工单位在公路工程交工验收前应当", false, .actComplete, "合同约定的各项内容"⟩
theorem rule_a1c634755d37_29 (e : Evidence) :
    review check_a1c634755d37_29 e = .matched ↔ backed check_a1c634755d37_29 e :=
  matched_iff check_a1c634755d37_29 e
example : tests check_a1c634755d37_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第七条（节选）　老年人的子女及其他负有赡养义务的人，应当履行对老年人经济上供养、生活上照料和精神上慰藉的义务。
同一记录办理事项核对
-/
def check_91f81fe3da07_7 : Rule :=
  ⟨"老年人的子女及其他负有赡养义务的人，应当", false, .actFulfill, "对老年人经济上供养、生活上照料和精神上慰藉的义务"⟩
theorem rule_91f81fe3da07_7 (e : Evidence) :
    review check_91f81fe3da07_7 e = .matched ↔ backed check_91f81fe3da07_7 e :=
  matched_iff check_91f81fe3da07_7 e
example : tests check_91f81fe3da07_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第四十一条（节选）　旗县级以上人民政府财政行政主管部门应当设立财政专项扶贫资金专户，
同一记录办理事项核对
-/
def check_c79355125bd7_41 : Rule :=
  ⟨"旗县级以上人民政府财政行政主管部门应当", false, .actCreate, "财政专项扶贫资金专户"⟩
theorem rule_c79355125bd7_41 (e : Evidence) :
    review check_c79355125bd7_41 e = .matched ↔ backed check_c79355125bd7_41 e :=
  matched_iff check_c79355125bd7_41 e
example : tests check_c79355125bd7_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第四条（节选）　司法鉴定机构、司法鉴定人应当遵守法律、法规和社会公德，
同一记录办理事项核对
-/
def check_0db48b5bed72_4 : Rule :=
  ⟨"司法鉴定机构、司法鉴定人应当", false, .actObserve, "法律、法规和社会公德"⟩
theorem rule_0db48b5bed72_4 (e : Evidence) :
    review check_0db48b5bed72_4 e = .matched ↔ backed check_0db48b5bed72_4 e :=
  matched_iff check_0db48b5bed72_4 e
example : tests check_0db48b5bed72_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第四十六条（节选）　自治区人民政府司法行政部门和盟行政公署、设区的市人民政府司法行政部门应当建立完善随机抽取检查对象、随机选派检查人员工作机制，
同一记录办理事项核对
-/
def check_0db48b5bed72_46 : Rule :=
  ⟨"自治区人民政府司法行政部门和盟行政公署、设区的市人民政府司法行政部门应当", false, .actBuild, "完善随机抽取检查对象、随机选派检查人员工作机制"⟩
theorem rule_0db48b5bed72_46 (e : Evidence) :
    review check_0db48b5bed72_46 e = .matched ↔ backed check_0db48b5bed72_46 e :=
  matched_iff check_0db48b5bed72_46 e
example : tests check_0db48b5bed72_46 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第十九条（节选）　设区的市人民政府、旗县级人民政府应当制定补助和奖励办法，
同一记录办理事项核对
-/
def check_ffa789dfe62e_19 : Rule :=
  ⟨"设区的市人民政府、旗县级人民政府应当", false, .actMake, "补助和奖励办法"⟩
theorem rule_ffa789dfe62e_19 (e : Evidence) :
    review check_ffa789dfe62e_19 e = .matched ↔ backed check_ffa789dfe62e_19 e :=
  matched_iff check_ffa789dfe62e_19 e
example : tests check_ffa789dfe62e_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第二十一条（节选）　盟行政公署、设区的市以上人民政府生态环境主管部门应当制定涉重金属排放企业清单并适时更新，
同一记录办理事项核对
-/
def check_9e57b1f6a8cd_21 : Rule :=
  ⟨"盟行政公署、设区的市以上人民政府生态环境主管部门应当", false, .actMake, "涉重金属排放企业清单并适时更新"⟩
theorem rule_9e57b1f6a8cd_21 (e : Evidence) :
    review check_9e57b1f6a8cd_21 e = .matched ↔ backed check_9e57b1f6a8cd_21 e :=
  matched_iff check_9e57b1f6a8cd_21 e
example : tests check_9e57b1f6a8cd_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第三十七条（节选）　有害垃圾应当建立收集点，
同一记录办理事项核对
-/
def check_e14b1fca1121_37 : Rule :=
  ⟨"有害垃圾应当", false, .actBuild, "收集点"⟩
theorem rule_e14b1fca1121_37 (e : Evidence) :
    review check_e14b1fca1121_37 e = .matched ↔ backed check_e14b1fca1121_37 e :=
  matched_iff check_e14b1fca1121_37 e
example : tests check_e14b1fca1121_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第三十九条（节选）　产生生活垃圾的单位和个人应当缴纳生活垃圾处理费。
同一记录办理事项核对
-/
def check_e14b1fca1121_39 : Rule :=
  ⟨"产生生活垃圾的单位和个人应当", false, .actPay, "生活垃圾处理费"⟩
theorem rule_e14b1fca1121_39 (e : Evidence) :
    review check_e14b1fca1121_39 e = .matched ↔ backed check_e14b1fca1121_39 e :=
  matched_iff check_e14b1fca1121_39 e
example : tests check_e14b1fca1121_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第四十二条（节选）　需要分期建设的项目，建设单位或者个人应当组织编制建设项目整体的修建性详细规划，
同一记录办理事项核对
-/
def check_cb61adabdd67_42 : Rule :=
  ⟨"需要分期建设的项目，建设单位或者个人应当", false, .actOrganize, "编制建设项目整体的修建性详细规划"⟩
theorem rule_cb61adabdd67_42 (e : Evidence) :
    review check_cb61adabdd67_42 e = .matched ↔ backed check_cb61adabdd67_42 e :=
  matched_iff check_cb61adabdd67_42 e
example : tests check_cb61adabdd67_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第三十九条（节选）　申请移植、砍伐城镇道路、公园绿地内乔木、灌木五十株（丛）以上或者城镇道路、公园绿地以外乔木、灌木一百株（丛）以上，涉及公共利益的，城镇绿化主管部门应当组织专家对其必要性和可行性进行论证并征求公众意见，
同一记录办理事项核对
-/
def check_06852a159302_39 : Rule :=
  ⟨"申请移植、砍伐城镇道路、公园绿地内乔木、灌木五十株（丛）以上或者城镇道路、公园绿地以外乔木、灌木一百株（丛）以上，涉及公共利益的，城镇绿化主管部门应当", false, .actOrganize, "专家对其必要性和可行性进行论证并征求公众意见"⟩
theorem rule_06852a159302_39 (e : Evidence) :
    review check_06852a159302_39 e = .matched ↔ backed check_06852a159302_39 e :=
  matched_iff check_06852a159302_39 e
example : tests check_06852a159302_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区基层综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ddca250515c3
原文节选
第十八条（节选）　苏木乡镇人民政府和街道办事处应当建立违法行为投诉举报制度，
同一记录办理事项核对
-/
def check_498c1b783817_18 : Rule :=
  ⟨"苏木乡镇人民政府和街道办事处应当", false, .actBuild, "违法行为投诉举报制度"⟩
theorem rule_498c1b783817_18 (e : Evidence) :
    review check_498c1b783817_18 e = .matched ↔ backed check_498c1b783817_18 e :=
  matched_iff check_498c1b783817_18 e
example : tests check_498c1b783817_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第十条（节选）　生产经营单位制定或者修改安全生产管理制度、作出有关安全生产的决定，应当听取工会的意见。
同一记录办理事项核对
-/
def check_fafc701849f9_10 : Rule :=
  ⟨"生产经营单位制定或者修改安全生产管理制度、作出有关安全生产的决定，应当", false, .actHear, "工会的意见"⟩
theorem rule_fafc701849f9_10 (e : Evidence) :
    review check_fafc701849f9_10 e = .matched ↔ backed check_fafc701849f9_10 e :=
  matched_iff check_fafc701849f9_10 e
example : tests check_fafc701849f9_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第十六条（节选）　宗教院校招生应当制定招生简章、明确招生条件，
同一记录办理事项核对
-/
def check_2e018201071f_16 : Rule :=
  ⟨"宗教院校招生应当", false, .actMake, "招生简章、明确招生条件"⟩
theorem rule_2e018201071f_16 (e : Evidence) :
    review check_2e018201071f_16 e = .matched ↔ backed check_2e018201071f_16 e :=
  matched_iff check_2e018201071f_16 e
example : tests check_2e018201071f_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第三十五条（节选）　任何组织和个人进入宗教活动场所，应当遵守该场所的各项规定，
同一记录办理事项核对
-/
def check_2e018201071f_35 : Rule :=
  ⟨"任何组织和个人进入宗教活动场所，应当", false, .actObserve, "该场所的各项规定"⟩
theorem rule_2e018201071f_35 (e : Evidence) :
    review check_2e018201071f_35 e = .matched ↔ backed check_2e018201071f_35 e :=
  matched_iff check_2e018201071f_35 e
example : tests check_2e018201071f_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第十条（节选）　代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当安排好本人的生产和工作，
同一记录办理事项核对
-/
def check_527de15b9cc5_10 : Rule :=
  ⟨"代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当", false, .actArrange, "好本人的生产和工作"⟩
theorem rule_527de15b9cc5_10 (e : Evidence) :
    review check_527de15b9cc5_10 e = .matched ↔ backed check_527de15b9cc5_10 e :=
  matched_iff check_527de15b9cc5_10 e
example : tests check_527de15b9cc5_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第二十六条（节选）　承包方委托发包方或者中介机构流转其承包土地经营权的，委托方与受委托方应当签订书面委托合同，
同一记录办理事项核对
-/
def check_b4e427d19eb2_26 : Rule :=
  ⟨"承包方委托发包方或者中介机构流转其承包土地经营权的，委托方与受委托方应当", false, .actSign, "书面委托合同"⟩
theorem rule_b4e427d19eb2_26 (e : Evidence) :
    review check_b4e427d19eb2_26 e = .matched ↔ backed check_b4e427d19eb2_26 e :=
  matched_iff check_b4e427d19eb2_26 e
example : tests check_b4e427d19eb2_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第二十九条（节选）　土地承包经营权证应当发放到农牧户，
同一记录办理事项核对
-/
def check_b4e427d19eb2_29 : Rule :=
  ⟨"土地承包经营权证应当", false, .actDistribute, "到农牧户"⟩
theorem rule_b4e427d19eb2_29 (e : Evidence) :
    review check_b4e427d19eb2_29 e = .matched ↔ backed check_b4e427d19eb2_29 e :=
  matched_iff check_b4e427d19eb2_29 e
example : tests check_b4e427d19eb2_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第九条（节选）　有关机关制定或者修改涉及妇女权益的法规、规章和其他规范性文件，应当听取妇女联合会的意见，
同一记录办理事项核对
-/
def check_f4b089e6a679_9 : Rule :=
  ⟨"有关机关制定或者修改涉及妇女权益的法规、规章和其他规范性文件，应当", false, .actHear, "妇女联合会的意见"⟩
theorem rule_f4b089e6a679_9 (e : Evidence) :
    review check_f4b089e6a679_9 e = .matched ↔ backed check_f4b089e6a679_9 e :=
  matched_iff check_f4b089e6a679_9 e
example : tests check_f4b089e6a679_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c99de34b5d
原文节选
第十四条（节选）　学校或者其他教育机构应当建立健全教师考核制度，
同一记录办理事项核对
-/
def check_ffca3d5b83f3_14 : Rule :=
  ⟨"学校或者其他教育机构应当", false, .actBuildAndImprove, "教师考核制度"⟩
theorem rule_ffca3d5b83f3_14 (e : Evidence) :
    review check_ffca3d5b83f3_14 e = .matched ↔ backed check_ffca3d5b83f3_14 e :=
  matched_iff check_ffca3d5b83f3_14 e
example : tests check_ffca3d5b83f3_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第十五条（节选）　对不依法履行职责的嘎查村民选举委员会成员，嘎查村民选举委员会二分之一以上的成员或者本嘎查村五分之一以上有选举权的嘎查村民可以提出免职建议，
同一记录可选事项核对
-/
def check_701d4899eb57_15 : Rule :=
  ⟨"对不依法履行职责的嘎查村民选举委员会成员，嘎查村民选举委员会二分之一以上的成员或者本嘎查村五分之一以上有选举权的嘎查村民可以", true, .actPropose, "免职建议"⟩
theorem rule_701d4899eb57_15 (e : Evidence) :
    review check_701d4899eb57_15 e = .matched ↔ backed check_701d4899eb57_15 e :=
  matched_iff check_701d4899eb57_15 e
example : tests check_701d4899eb57_15 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第二十一条（节选）　嘎查村民选举委员会向苏木、乡、民族乡、镇人民政府提出申请，经同意也可以采取无候选人的选举。
同一记录可选事项核对
-/
def check_701d4899eb57_21 : Rule :=
  ⟨"嘎查村民选举委员会向苏木、乡、民族乡、镇人民政府提出申请，经同意也可以", true, .actTake, "无候选人的选举"⟩
theorem rule_701d4899eb57_21 (e : Evidence) :
    review check_701d4899eb57_21 e = .matched ↔ backed check_701d4899eb57_21 e :=
  matched_iff check_701d4899eb57_21 e
example : tests check_701d4899eb57_21 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第四十八条（节选）　被检查单位或者个人应当配合林业和草原主管部门依法履行职责，
同一记录办理事项核对
-/
def check_b5fc6387a56f_48 : Rule :=
  ⟨"被检查单位或者个人应当", false, .actAssist, "林业和草原主管部门依法履行职责"⟩
theorem rule_b5fc6387a56f_48 (e : Evidence) :
    review check_b5fc6387a56f_48 e = .matched ↔ backed check_b5fc6387a56f_48 e :=
  matched_iff check_b5fc6387a56f_48 e
example : tests check_b5fc6387a56f_48 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第十四条（节选）　经营者提供商品或者服务，应当出具购货、服务凭证。
同一记录办理事项核对
-/
def check_ea70e8b522a3_14 : Rule :=
  ⟨"经营者提供商品或者服务，应当", false, .actProvide, "购货、服务凭证"⟩
theorem rule_ea70e8b522a3_14 (e : Evidence) :
    review check_ea70e8b522a3_14 e = .matched ↔ backed check_ea70e8b522a3_14 e :=
  matched_iff check_ea70e8b522a3_14 e
example : tests check_ea70e8b522a3_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第十六条（节选）　建设单位应当编制固定资产投资项目节能报告，
同一记录办理事项核对
-/
def check_bba3928a378a_16 : Rule :=
  ⟨"建设单位应当", false, .actPrepare, "固定资产投资项目节能报告"⟩
theorem rule_bba3928a378a_16 (e : Evidence) :
    review check_bba3928a378a_16 e = .matched ↔ backed check_bba3928a378a_16 e :=
  matched_iff check_bba3928a378a_16 e
example : tests check_bba3928a378a_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区实施《中华人民共和国行政复议法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4
原文节选
第二十五条（节选）　行政复议机构应当记录行政复议委员会的咨询意见。
同一记录办理事项核对
-/
def check_87f5d04844de_25 : Rule :=
  ⟨"行政复议机构应当", false, .actRecord, "行政复议委员会的咨询意见"⟩
theorem rule_87f5d04844de_25 (e : Evidence) :
    review check_87f5d04844de_25 e = .matched ↔ backed check_87f5d04844de_25 e :=
  matched_iff check_87f5d04844de_25 e
example : tests check_87f5d04844de_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee
原文节选
第四条（节选）　公民行使集会、游行、示威权利时，必须遵守宪法和法律，
同一记录办理事项核对
-/
def check_c1c170cfee18_4 : Rule :=
  ⟨"公民行使集会、游行、示威权利时，必须", false, .actObserve, "宪法和法律"⟩
theorem rule_c1c170cfee18_4 (e : Evidence) :
    review check_c1c170cfee18_4 e = .matched ↔ backed check_c1c170cfee18_4 e :=
  matched_iff check_c1c170cfee18_4 e
example : tests check_c1c170cfee18_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第十七条（节选）　安排残疾人就业达不到规定比例的用人单位应当缴纳残疾人就业保障金。
同一记录办理事项核对
-/
def check_2f69495977ac_17 : Rule :=
  ⟨"安排残疾人就业达不到规定比例的用人单位应当", false, .actPay, "残疾人就业保障金"⟩
theorem rule_2f69495977ac_17 (e : Evidence) :
    review check_2f69495977ac_17 e = .matched ↔ backed check_2f69495977ac_17 e :=
  matched_iff check_2f69495977ac_17 e
example : tests check_2f69495977ac_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文节选
第八条（节选）　新闻媒体应当配合工会做好工会劳动法律监督实施情况的宣传工作，
同一记录办理事项核对
-/
def check_2def0354ec73_8 : Rule :=
  ⟨"新闻媒体应当", false, .actAssist, "工会做好工会劳动法律监督实施情况的宣传工作"⟩
theorem rule_2def0354ec73_8 (e : Evidence) :
    review check_2def0354ec73_8 e = .matched ↔ backed check_2def0354ec73_8 e :=
  matched_iff check_2def0354ec73_8 e
example : tests check_2def0354ec73_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文节选
第二十七条（节选）　投诉举报人应当遵守用人单位的生产经营管理秩序，
同一记录办理事项核对
-/
def check_2def0354ec73_27 : Rule :=
  ⟨"投诉举报人应当", false, .actObserve, "用人单位的生产经营管理秩序"⟩
theorem rule_2def0354ec73_27 (e : Evidence) :
    review check_2def0354ec73_27 e = .matched ↔ backed check_2def0354ec73_27 e :=
  matched_iff check_2def0354ec73_27 e
example : tests check_2def0354ec73_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第四条（节选）　建设国家重要农畜产品生产基地，应当实施藏粮于地、藏粮于技战略，
同一记录办理事项核对
-/
def check_27724aaca072_4 : Rule :=
  ⟨"建设国家重要农畜产品生产基地，应当", false, .actApply, "藏粮于地、藏粮于技战略"⟩
theorem rule_27724aaca072_4 (e : Evidence) :
    review check_27724aaca072_4 e = .matched ↔ backed check_27724aaca072_4 e :=
  matched_iff check_27724aaca072_4 e
example : tests check_27724aaca072_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第十六条（节选）　建设国家重要农畜产品生产基地，应当落实基本草原保护、草畜平衡、禁牧休牧制度。
同一记录办理事项核对
-/
def check_27724aaca072_16 : Rule :=
  ⟨"建设国家重要农畜产品生产基地，应当", false, .actImplement, "基本草原保护、草畜平衡、禁牧休牧制度"⟩
theorem rule_27724aaca072_16 (e : Evidence) :
    review check_27724aaca072_16 e = .matched ↔ backed check_27724aaca072_16 e :=
  matched_iff check_27724aaca072_16 e
example : tests check_27724aaca072_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第七十三条（节选）　广播、电视、报刊、网络等各类媒体应当开展建设国家重要农畜产品生产基地公益宣传。
同一记录办理事项核对
-/
def check_27724aaca072_73 : Rule :=
  ⟨"广播、电视、报刊、网络等各类媒体应当", false, .actCarryOut, "建设国家重要农畜产品生产基地公益宣传"⟩
theorem rule_27724aaca072_73 (e : Evidence) :
    review check_27724aaca072_73 e = .matched ↔ backed check_27724aaca072_73 e :=
  matched_iff check_27724aaca072_73 e
example : tests check_27724aaca072_73 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第四十二条（节选）　生产矿山应当实施绿色化升级改造，
同一记录办理事项核对
-/
def check_ef5c8663406c_42 : Rule :=
  ⟨"生产矿山应当", false, .actApply, "绿色化升级改造"⟩
theorem rule_ef5c8663406c_42 (e : Evidence) :
    review check_ef5c8663406c_42 e = .matched ↔ backed check_ef5c8663406c_42 e :=
  matched_iff check_ef5c8663406c_42 e
example : tests check_ef5c8663406c_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第六十三条（节选）　旗县级以上人民政府应当落实生态保护红线主体责任，
同一记录办理事项核对
-/
def check_32c322bcd58d_63 : Rule :=
  ⟨"旗县级以上人民政府应当", false, .actImplement, "生态保护红线主体责任"⟩
theorem rule_32c322bcd58d_63 (e : Evidence) :
    review check_32c322bcd58d_63 e = .matched ↔ backed check_32c322bcd58d_63 e :=
  matched_iff check_32c322bcd58d_63 e
example : tests check_32c322bcd58d_63 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第二十三条（节选）　新兵起运时，旗县级人民政府应当组织欢送，
同一记录办理事项核对
-/
def check_d6f02c8458f9_23 : Rule :=
  ⟨"新兵起运时，旗县级人民政府应当", false, .actOrganize, "欢送"⟩
theorem rule_d6f02c8458f9_23 (e : Evidence) :
    review check_d6f02c8458f9_23 e = .matched ↔ backed check_d6f02c8458f9_23 e :=
  matched_iff check_d6f02c8458f9_23 e
example : tests check_d6f02c8458f9_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第三十五条（节选）　学校应当建立学生体质监测制度，
同一记录办理事项核对
-/
def check_b3f9693070ff_35 : Rule :=
  ⟨"学校应当", false, .actBuild, "学生体质监测制度"⟩
theorem rule_b3f9693070ff_35 (e : Evidence) :
    review check_b3f9693070ff_35 e = .matched ↔ backed check_b3f9693070ff_35 e :=
  matched_iff check_b3f9693070ff_35 e
example : tests check_b3f9693070ff_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第三条（节选）　发展数字经济应当遵循创新引领、融合发展，
同一记录办理事项核对
-/
def check_dcd531c30732_3 : Rule :=
  ⟨"发展数字经济应当", false, .actFollow, "创新引领、融合发展"⟩
theorem rule_dcd531c30732_3 (e : Evidence) :
    review check_dcd531c30732_3 e = .matched ↔ backed check_dcd531c30732_3 e :=
  matched_iff check_dcd531c30732_3 e
example : tests check_dcd531c30732_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第五十九条（节选）　任何组织、个人收集、存储、使用、加工、传输、提供、公开数据资源，应当遵守国家有关法律、法规，
同一记录办理事项核对
-/
def check_dcd531c30732_59 : Rule :=
  ⟨"任何组织、个人收集、存储、使用、加工、传输、提供、公开数据资源，应当", false, .actObserve, "国家有关法律、法规"⟩
theorem rule_dcd531c30732_59 (e : Evidence) :
    review check_dcd531c30732_59 e = .matched ↔ backed check_dcd531c30732_59 e :=
  matched_iff check_dcd531c30732_59 e
example : tests check_dcd531c30732_59 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第四十一条（节选）　导游人员、景区讲解人员提供讲解服务时，应当遵守职业道德，
同一记录办理事项核对
-/
def check_0a3696357db0_41 : Rule :=
  ⟨"导游人员、景区讲解人员提供讲解服务时，应当", false, .actObserve, "职业道德"⟩
theorem rule_0a3696357db0_41 (e : Evidence) :
    review check_0a3696357db0_41 e = .matched ↔ backed check_0a3696357db0_41 e :=
  matched_iff check_0a3696357db0_41 e
example : tests check_0a3696357db0_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第十四条（节选）　对列入常务委员会会议议程的议案，提议案的机关、有关的专门委员会、常务委员会有关工作部门应当提供有关的资料。
同一记录办理事项核对
-/
def check_875b7914b391_14 : Rule :=
  ⟨"对列入常务委员会会议议程的议案，提议案的机关、有关的专门委员会、常务委员会有关工作部门应当", false, .actSupply, "有关的资料"⟩
theorem rule_875b7914b391_14 (e : Evidence) :
    review check_875b7914b391_14 e = .matched ↔ backed check_875b7914b391_14 e :=
  matched_iff check_875b7914b391_14 e
example : tests check_875b7914b391_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第十八条（节选）　大型公共建筑应当配备无障碍电梯；
同一记录办理事项核对
-/
def check_98fb0441b9e6_18 : Rule :=
  ⟨"大型公共建筑应当", false, .actEquip, "无障碍电梯"⟩
theorem rule_98fb0441b9e6_18 (e : Evidence) :
    review check_98fb0441b9e6_18 e = .matched ↔ backed check_98fb0441b9e6_18 e :=
  matched_iff check_98fb0441b9e6_18 e
example : tests check_98fb0441b9e6_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第三十三条（节选）　旗县级以上人民政府及其有关部门、残疾人联合会，应当开展无障碍环境理念的宣传，
同一记录办理事项核对
-/
def check_98fb0441b9e6_33 : Rule :=
  ⟨"旗县级以上人民政府及其有关部门、残疾人联合会，应当", false, .actCarryOut, "无障碍环境理念的宣传"⟩
theorem rule_98fb0441b9e6_33 (e : Evidence) :
    review check_98fb0441b9e6_33 e = .matched ↔ backed check_98fb0441b9e6_33 e :=
  matched_iff check_98fb0441b9e6_33 e
example : tests check_98fb0441b9e6_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第三十八条（节选）　广播、电视、报刊、网络等新闻媒体应当开展保护未成年人宣传报道，
同一记录办理事项核对
-/
def check_061993441a02_38 : Rule :=
  ⟨"广播、电视、报刊、网络等新闻媒体应当", false, .actCarryOut, "保护未成年人宣传报道"⟩
theorem rule_061993441a02_38 (e : Evidence) :
    review check_061993441a02_38 e = .matched ↔ backed check_061993441a02_38 e :=
  matched_iff check_061993441a02_38 e
example : tests check_061993441a02_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fd55ff1d72f8
原文节选
第十一条（节选）　各级机关应当执行办公用房配置标准，
同一记录办理事项核对
-/
def check_aee5d3896f66_11 : Rule :=
  ⟨"各级机关应当", false, .actExecute, "办公用房配置标准"⟩
theorem rule_aee5d3896f66_11 (e : Evidence) :
    review check_aee5d3896f66_11 e = .matched ↔ backed check_aee5d3896f66_11 e :=
  matched_iff check_aee5d3896f66_11 e
example : tests check_aee5d3896f66_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第四十八条（节选）　森林草原火灾扑灭后，所在地人民政府森林草原防火指挥机构应当组织火灾扑救队伍对火灾现场进行全面检查，
同一记录办理事项核对
-/
def check_462d6246078b_48 : Rule :=
  ⟨"森林草原火灾扑灭后，所在地人民政府森林草原防火指挥机构应当", false, .actOrganize, "火灾扑救队伍对火灾现场进行全面检查"⟩
theorem rule_462d6246078b_48 (e : Evidence) :
    review check_462d6246078b_48 e = .matched ↔ backed check_462d6246078b_48 e :=
  matched_iff check_462d6246078b_48 e
example : tests check_462d6246078b_48 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第八条（节选）　旗县级以上人民政府应当安排民用建筑节能资金，
同一记录办理事项核对
-/
def check_10b765ff0dd5_8 : Rule :=
  ⟨"旗县级以上人民政府应当", false, .actArrange, "民用建筑节能资金"⟩
theorem rule_10b765ff0dd5_8 (e : Evidence) :
    review check_10b765ff0dd5_8 e = .matched ↔ backed check_10b765ff0dd5_8 e :=
  matched_iff check_10b765ff0dd5_8 e
example : tests check_10b765ff0dd5_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第二十五条（节选）　建设单位、设计单位、施工单位、监理单位以及建筑物所有权人、使用权人或者运行管理单位应当遵守民用建筑节能标准。
同一记录办理事项核对
-/
def check_10b765ff0dd5_25 : Rule :=
  ⟨"建设单位、设计单位、施工单位、监理单位以及建筑物所有权人、使用权人或者运行管理单位应当", false, .actObserve, "民用建筑节能标准"⟩
theorem rule_10b765ff0dd5_25 (e : Evidence) :
    review check_10b765ff0dd5_25 e = .matched ↔ backed check_10b765ff0dd5_25 e :=
  matched_iff check_10b765ff0dd5_25 e
example : tests check_10b765ff0dd5_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第五十一条（节选）　查封、扣押、冻结涉案财物，应当遵守法定权限、条件和程序，
同一记录办理事项核对
-/
def check_0905180b55ea_51 : Rule :=
  ⟨"查封、扣押、冻结涉案财物，应当", false, .actObserve, "法定权限、条件和程序"⟩
theorem rule_0905180b55ea_51 (e : Evidence) :
    review check_0905180b55ea_51 e = .matched ↔ backed check_0905180b55ea_51 e :=
  matched_iff check_0905180b55ea_51 e
example : tests check_0905180b55ea_51 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
原文节选
第四条（节选）　其他有关部门所属的气象台站，应当接受同级气象主管机构对其气象工作的指导、监督和行业管理。
同一记录办理事项核对
-/
def check_eb56db333575_4 : Rule :=
  ⟨"其他有关部门所属的气象台站，应当", false, .actUndergo, "同级气象主管机构对其气象工作的指导、监督和行业管理"⟩
theorem rule_eb56db333575_4 (e : Evidence) :
    review check_eb56db333575_4 e = .matched ↔ backed check_eb56db333575_4 e :=
  matched_iff check_eb56db333575_4 e
example : tests check_eb56db333575_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
原文节选
第二十二条（节选）　依法应当编制水土保持方案的生产建设项目，
同一记录办理事项核对
-/
def check_5119914f213f_22 : Rule :=
  ⟨"依法应当", false, .actPrepare, "水土保持方案的生产建设项目"⟩
theorem rule_5119914f213f_22 (e : Evidence) :
    review check_5119914f213f_22 e = .matched ↔ backed check_5119914f213f_22 e :=
  matched_iff check_5119914f213f_22 e
example : tests check_5119914f213f_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
原文节选
第二十四条（节选）　依法应当编制水土保持方案的生产建设项目中的水土保持设施，
同一记录办理事项核对
-/
def check_5119914f213f_24 : Rule :=
  ⟨"依法应当", false, .actPrepare, "水土保持方案的生产建设项目中的水土保持设施"⟩
theorem rule_5119914f213f_24 (e : Evidence) :
    review check_5119914f213f_24 e = .matched ↔ backed check_5119914f213f_24 e :=
  matched_iff check_5119914f213f_24 e
example : tests check_5119914f213f_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区水工程管理保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd8f461c58
原文节选
第六条（节选）　水工程应当划定必要的管理范围和保护范围。
同一记录办理事项核对
-/
def check_8611bd47808c_6 : Rule :=
  ⟨"水工程应当", false, .actDemarcate, "必要的管理范围和保护范围"⟩
theorem rule_8611bd47808c_6 (e : Evidence) :
    review check_8611bd47808c_6 e = .matched ↔ backed check_8611bd47808c_6 e :=
  matched_iff check_8611bd47808c_6 e
example : tests check_8611bd47808c_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第二十四条（节选）　涉重金属的企业事业单位和其他生产经营者，应当落实重金属安全防控措施，
同一记录办理事项核对
-/
def check_1e405dbf05f4_24 : Rule :=
  ⟨"涉重金属的企业事业单位和其他生产经营者，应当", false, .actImplement, "重金属安全防控措施"⟩
theorem rule_1e405dbf05f4_24 (e : Evidence) :
    review check_1e405dbf05f4_24 e = .matched ↔ backed check_1e405dbf05f4_24 e :=
  matched_iff check_1e405dbf05f4_24 e
example : tests check_1e405dbf05f4_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第六条（节选）　经国家批准的外国的组织或者个人在自治区行政区域内从事测绘活动，应当接受自治区人民政府测绘行政主管部门的监督。
同一记录办理事项核对
-/
def check_4b2772e0d3f8_6 : Rule :=
  ⟨"经国家批准的外国的组织或者个人在自治区行政区域内从事测绘活动，应当", false, .actUndergo, "自治区人民政府测绘行政主管部门的监督"⟩
theorem rule_4b2772e0d3f8_6 (e : Evidence) :
    review check_4b2772e0d3f8_6 e = .matched ↔ backed check_4b2772e0d3f8_6 e :=
  matched_iff check_4b2772e0d3f8_6 e
example : tests check_4b2772e0d3f8_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第二十七条（节选）　在春节、清明等节假日，农作物收获季节，森林草原防火期以及其他火灾多发季节，各级人民政府以及嘎查村民委员会、居民委员会应当开展消防宣传教育，
同一记录办理事项核对
-/
def check_f1006d1b24f5_27 : Rule :=
  ⟨"在春节、清明等节假日，农作物收获季节，森林草原防火期以及其他火灾多发季节，各级人民政府以及嘎查村民委员会、居民委员会应当", false, .actCarryOut, "消防宣传教育"⟩
theorem rule_f1006d1b24f5_27 (e : Evidence) :
    review check_f1006d1b24f5_27 e = .matched ↔ backed check_f1006d1b24f5_27 e :=
  matched_iff check_f1006d1b24f5_27 e
example : tests check_f1006d1b24f5_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第十七条（节选）　煤矿企业、煤炭用户应当落实煤炭储备能力要求。
同一记录办理事项核对
-/
def check_907ec407a9dd_17 : Rule :=
  ⟨"煤矿企业、煤炭用户应当", false, .actImplement, "煤炭储备能力要求"⟩
theorem rule_907ec407a9dd_17 (e : Evidence) :
    review check_907ec407a9dd_17 e = .matched ↔ backed check_907ec407a9dd_17 e :=
  matched_iff check_907ec407a9dd_17 e
example : tests check_907ec407a9dd_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第二十六条（节选）　管道燃气经营者应当履行普遍服务的义务，
同一记录办理事项核对
-/
def check_ef5ac17367ca_26 : Rule :=
  ⟨"管道燃气经营者应当", false, .actFulfill, "普遍服务的义务"⟩
theorem rule_ef5ac17367ca_26 (e : Evidence) :
    review check_ef5ac17367ca_26 e = .matched ↔ backed check_ef5ac17367ca_26 e :=
  matched_iff check_ef5ac17367ca_26 e
example : tests check_ef5ac17367ca_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第十九条（节选）　建设单位和物业服务人应当配合协助筹备组开展工作。
同一记录办理事项核对
-/
def check_3a4804a65aff_19 : Rule :=
  ⟨"建设单位和物业服务人应当", false, .actAssist, "协助筹备组开展工作"⟩
theorem rule_3a4804a65aff_19 (e : Evidence) :
    review check_3a4804a65aff_19 e = .matched ↔ backed check_3a4804a65aff_19 e :=
  matched_iff check_3a4804a65aff_19 e
example : tests check_3a4804a65aff_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第五十九条（节选）　物业服务收费应当遵循合理、公开以及费用与服务水平相适应的原则，
同一记录办理事项核对
-/
def check_3a4804a65aff_59 : Rule :=
  ⟨"物业服务收费应当", false, .actFollow, "合理、公开以及费用与服务水平相适应的原则"⟩
theorem rule_3a4804a65aff_59 (e : Evidence) :
    review check_3a4804a65aff_59 e = .matched ↔ backed check_3a4804a65aff_59 e :=
  matched_iff check_3a4804a65aff_59 e
example : tests check_3a4804a65aff_59 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第二十二条（节选）　建筑物内的信号盲区或者弱区，应当设置通信网络室内覆盖系统。
同一记录办理事项核对
-/
def check_4ec95f7c3ceb_22 : Rule :=
  ⟨"建筑物内的信号盲区或者弱区，应当", false, .actSetUp, "通信网络室内覆盖系统"⟩
theorem rule_4ec95f7c3ceb_22 (e : Evidence) :
    review check_4ec95f7c3ceb_22 e = .matched ↔ backed check_4ec95f7c3ceb_22 e :=
  matched_iff check_4ec95f7c3ceb_22 e
example : tests check_4ec95f7c3ceb_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第二十二条（节选）　各级人民政府和旗县级以上人民政府有关部门应当建立健全本行政机关的政府信息公开工作制度，
同一记录办理事项核对
-/
def check_e2f459ca545e_22 : Rule :=
  ⟨"各级人民政府和旗县级以上人民政府有关部门应当", false, .actBuildAndImprove, "本行政机关的政府信息公开工作制度"⟩
theorem rule_e2f459ca545e_22 (e : Evidence) :
    review check_e2f459ca545e_22 e = .matched ↔ backed check_e2f459ca545e_22 e :=
  matched_iff check_e2f459ca545e_22 e
example : tests check_e2f459ca545e_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第十三条（节选）　广播、电视、报刊等媒体以及提供互联网、公共显示屏等服务的单位，应当开展禁毒公益宣传教育，
同一记录办理事项核对
-/
def check_ebdd3694c9a4_13 : Rule :=
  ⟨"广播、电视、报刊等媒体以及提供互联网、公共显示屏等服务的单位，应当", false, .actCarryOut, "禁毒公益宣传教育"⟩
theorem rule_ebdd3694c9a4_13 (e : Evidence) :
    review check_ebdd3694c9a4_13 e = .matched ↔ backed check_ebdd3694c9a4_13 e :=
  matched_iff check_ebdd3694c9a4_13 e
example : tests check_ebdd3694c9a4_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第二十条（节选）　广播、电视、报刊、互联网等媒体应当开展精神卫生知识的公益宣传，
同一记录办理事项核对
-/
def check_b498fa8ea938_20 : Rule :=
  ⟨"广播、电视、报刊、互联网等媒体应当", false, .actCarryOut, "精神卫生知识的公益宣传"⟩
theorem rule_b498fa8ea938_20 (e : Evidence) :
    review check_b498fa8ea938_20 e = .matched ↔ backed check_b498fa8ea938_20 e :=
  matched_iff check_b498fa8ea938_20 e
example : tests check_b498fa8ea938_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e98e8b9746ef
原文节选
第四条（节选）　保障老年人合法权益、发展老龄事业应当遵循政府主导、社会参与、全民行动的原则，
同一记录办理事项核对
-/
def check_bbafc62abd6b_4 : Rule :=
  ⟨"保障老年人合法权益、发展老龄事业应当", false, .actFollow, "政府主导、社会参与、全民行动的原则"⟩
theorem rule_bbafc62abd6b_4 (e : Evidence) :
    review check_bbafc62abd6b_4 e = .matched ↔ backed check_bbafc62abd6b_4 e :=
  matched_iff check_bbafc62abd6b_4 e
example : tests check_bbafc62abd6b_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第二十六条（节选）　已经划定的基本草原，旗县级人民政府应当建立档案，
同一记录办理事项核对
-/
def check_0a9b6a3c3d84_26 : Rule :=
  ⟨"已经划定的基本草原，旗县级人民政府应当", false, .actBuild, "档案"⟩
theorem rule_0a9b6a3c3d84_26 (e : Evidence) :
    review check_0a9b6a3c3d84_26 e = .matched ↔ backed check_0a9b6a3c3d84_26 e :=
  matched_iff check_0a9b6a3c3d84_26 e
example : tests check_0a9b6a3c3d84_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第九条（节选）　旗县级以上人民代表大会财政经济委员会、常务委员会预算工作机构和苏木乡级人民代表大会主席团开展预算审查监督相关工作时，应当邀请本级人民代表大会代表参加，
同一记录办理事项核对
-/
def check_2d1d29bf5950_9 : Rule :=
  ⟨"旗县级以上人民代表大会财政经济委员会、常务委员会预算工作机构和苏木乡级人民代表大会主席团开展预算审查监督相关工作时，应当", false, .actInvite, "本级人民代表大会代表参加"⟩
theorem rule_2d1d29bf5950_9 (e : Evidence) :
    review check_2d1d29bf5950_9 e = .matched ↔ backed check_2d1d29bf5950_9 e :=
  matched_iff check_2d1d29bf5950_9 e
example : tests check_2d1d29bf5950_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第十一条（节选）　广播、电视、报刊、网络等新闻媒体应当开展食品安全法律、法规以及食品安全标准和知识的公益宣传，
同一记录办理事项核对
-/
def check_0c1b0e5c5225_11 : Rule :=
  ⟨"广播、电视、报刊、网络等新闻媒体应当", false, .actCarryOut, "食品安全法律、法规以及食品安全标准和知识的公益宣传"⟩
theorem rule_0c1b0e5c5225_11 (e : Evidence) :
    review check_0c1b0e5c5225_11 e = .matched ↔ backed check_0c1b0e5c5225_11 e :=
  matched_iff check_0c1b0e5c5225_11 e
example : tests check_0c1b0e5c5225_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第十六条（节选）　网络食品交易第三方平台提供者和入网食品生产经营者应当履行法律、法规规定的食品安全义务。
同一记录办理事项核对
-/
def check_0c1b0e5c5225_16 : Rule :=
  ⟨"网络食品交易第三方平台提供者和入网食品生产经营者应当", false, .actFulfill, "法律、法规规定的食品安全义务"⟩
theorem rule_0c1b0e5c5225_16 (e : Evidence) :
    review check_0c1b0e5c5225_16 e = .matched ↔ backed check_0c1b0e5c5225_16 e :=
  matched_iff check_0c1b0e5c5225_16 e
example : tests check_0c1b0e5c5225_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《内蒙古自治区黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a
原文节选
第四十八条（节选）　黑土地承包权人、经营权人应当遵守土地承包合同、土地经营权流转合同的约定，
同一记录办理事项核对
-/
def check_25dcaf5699e7_48 : Rule :=
  ⟨"黑土地承包权人、经营权人应当", false, .actObserve, "土地承包合同、土地经营权流转合同的约定"⟩
theorem rule_25dcaf5699e7_48 (e : Evidence) :
    review check_25dcaf5699e7_48 e = .matched ↔ backed check_25dcaf5699e7_48 e :=
  matched_iff check_25dcaf5699e7_48 e
example : tests check_25dcaf5699e7_48 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
