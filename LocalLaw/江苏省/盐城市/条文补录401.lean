import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第二十九条（节选）　数据主管部门应当会同有关部门编制政务服务事项标准化工作流程和办事指南，并建立动态调整机制。
并列义务
-/
def check_6933ba02e798_29 : Clause := .both "数据主管部门" "会同有关部门编制政务服务事项标准化工作流程和办事指南" "建立动态调整机制"
theorem rule_6933ba02e798_29 (f : Key → Fact) :
    evaluate check_6933ba02e798_29 f = .opposed ↔ Opposed check_6933ba02e798_29 f :=
  opposed_iff _ _
example : probes check_6933ba02e798_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第五十八条（节选）　对经营主体及其经营者违法行为依法需要实施行政处罚或者采取其他措施的，应当与违法行为的事实、性质、情节以及社会危害程度相当。
条件义务
-/
def check_6933ba02e798_58 : Clause := .duty "对经营主体及其经营者违法行为依法需要实施行政处罚或者采取其他措施的" "" "与违法行为的事实、性质、情节以及社会危害程度相当"
theorem rule_6933ba02e798_58 (f : Key → Fact) :
    evaluate check_6933ba02e798_58 f = .opposed ↔ Opposed check_6933ba02e798_58 f :=
  opposed_iff _ _
example : probes check_6933ba02e798_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第六十五条（节选）　发现存在违法情形的，应当依法提出抗诉、纠正意见、检察建议。
条件义务
-/
def check_6933ba02e798_65 : Clause := .duty "发现存在违法情形的" "" "依法提出抗诉、纠正意见、检察建议"
theorem rule_6933ba02e798_65 (f : Key → Fact) :
    evaluate check_6933ba02e798_65 f = .opposed ↔ Opposed check_6933ba02e798_65 f :=
  opposed_iff _ _
example : probes check_6933ba02e798_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第十条（节选）　优先使用无障碍停车位的，应当在显著位置放置残疾人车辆专用标志或者提供残疾人证。
条件义务
-/
def check_03b784ddc9c4_10 : Clause := .duty "优先使用无障碍停车位的" "" "在显著位置放置残疾人车辆专用标志或者提供残疾人证"
theorem rule_03b784ddc9c4_10 (f : Key → Fact) :
    evaluate check_03b784ddc9c4_10 f = .opposed ↔ Opposed check_03b784ddc9c4_10 f :=
  opposed_iff _ _
example : probes check_03b784ddc9c4_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文节选
第十八条（节选）　携带外地犬只进入本市的，应当持有有效犬只免疫、检疫证明。
条件义务
-/
def check_4fa7f10b09c5_18 : Clause := .duty "携带外地犬只进入本市的" "" "持有有效犬只免疫、检疫证明"
theorem rule_4fa7f10b09c5_18 (f : Key → Fact) :
    evaluate check_4fa7f10b09c5_18 f = .opposed ↔ Opposed check_4fa7f10b09c5_18 f :=
  opposed_iff _ _
example : probes check_4fa7f10b09c5_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当统筹规划建设动物和动物产品无害化处理场所，并向社会公布。
并列义务
-/
def check_4fa7f10b09c5_29 : Clause := .both "市、县（市、区）人民政府" "统筹规划建设动物和动物产品无害化处理场所" "向社会公布"
theorem rule_4fa7f10b09c5_29 (f : Key → Fact) :
    evaluate check_4fa7f10b09c5_29 f = .opposed ↔ Opposed check_4fa7f10b09c5_29 f :=
  opposed_iff _ _
example : probes check_4fa7f10b09c5_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第三十五条（节选）　养老机构暂停或者终止养老服务的，应当按照安置方案妥善安置收住老年人。
条件义务
-/
def check_b2f8fe3a0bd9_35 : Clause := .duty "养老机构暂停或者终止养老服务的" "" "按照安置方案妥善安置收住老年人"
theorem rule_b2f8fe3a0bd9_35 (f : Key → Fact) :
    evaluate check_b2f8fe3a0bd9_35 f = .opposed ↔ Opposed check_b2f8fe3a0bd9_35 f :=
  opposed_iff _ _
example : probes check_b2f8fe3a0bd9_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第十六条（节选）　立法规划、立法计划在执行过程中作出调整的，应当及时书面报送省人民代表大会常务委员会。
条件义务
-/
def check_3cc0e546483a_16 : Clause := .duty "立法规划、立法计划在执行过程中作出调整的" "" "及时书面报送省人民代表大会常务委员会"
theorem rule_3cc0e546483a_16 (f : Key → Fact) :
    evaluate check_3cc0e546483a_16 f = .opposed ↔ Opposed check_3cc0e546483a_16 f :=
  opposed_iff _ _
example : probes check_3cc0e546483a_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第二十四条（节选）　不列入常务委员会会议议程的，应当在两个月内向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_3cc0e546483a_24 : Clause := .duty "不列入常务委员会会议议程的" "" "在两个月内向常务委员会会议报告或者向提案人说明"
theorem rule_3cc0e546483a_24 (f : Key → Fact) :
    evaluate check_3cc0e546483a_24 f = .opposed ↔ Opposed check_3cc0e546483a_24 f :=
  opposed_iff _ _
example : probes check_3cc0e546483a_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第四十三条（节选）　对有关专门委员会或者常务委员会工作机构的重要意见没有采纳的，应当向有关专门委员会或者常务委员会工作机构反馈。
条件义务
-/
def check_3cc0e546483a_43 : Clause := .duty "对有关专门委员会或者常务委员会工作机构的重要意见没有采纳的" "" "向有关专门委员会或者常务委员会工作机构反馈"
theorem rule_3cc0e546483a_43 (f : Key → Fact) :
    evaluate check_3cc0e546483a_43 f = .opposed ↔ Opposed check_3cc0e546483a_43 f :=
  opposed_iff _ _
example : probes check_3cc0e546483a_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第二十六条（节选）　需要编制建设项目修建性详细规划的，城乡规划主管部门应当在核发建设用地规划许可证时告知建设单位或者个人。
条件义务
-/
def check_28c886dec12c_26 : Clause := .duty "需要编制建设项目修建性详细规划的" "城乡规划主管部门" "在核发建设用地规划许可证时告知建设单位或者个人"
theorem rule_28c886dec12c_26 (f : Key → Fact) :
    evaluate check_28c886dec12c_26 f = .opposed ↔ Opposed check_28c886dec12c_26 f :=
  opposed_iff _ _
example : probes check_28c886dec12c_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第二十九条（节选）　因建设工程设计方案调整对利害关系人合法权益造成损失的，建设单位或者个人应当依法给予补偿。
条件义务
-/
def check_28c886dec12c_29 : Clause := .duty "因建设工程设计方案调整对利害关系人合法权益造成损失的" "建设单位或者个人" "依法给予补偿"
theorem rule_28c886dec12c_29 (f : Key → Fact) :
    evaluate check_28c886dec12c_29 f = .opposed ↔ Opposed check_28c886dec12c_29 f :=
  opposed_iff _ _
example : probes check_28c886dec12c_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第二条（节选）　实行排污许可管理的，应当遵守有关法律、法规的规定。
条件义务
-/
def check_3f62efd9da1e_2 : Clause := .duty "实行排污许可管理的" "" "遵守有关法律、法规的规定"
theorem rule_3f62efd9da1e_2 (f : Key → Fact) :
    evaluate check_3f62efd9da1e_2 f = .opposed ↔ Opposed check_3f62efd9da1e_2 f :=
  opposed_iff _ _
example : probes check_3f62efd9da1e_2 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第十一条（节选）　市、县（市、区）人民政府应当编制内涝防治规划，并纳入本行政区域的排水规划。
并列义务
-/
def check_3f62efd9da1e_11 : Clause := .both "市、县（市、区）人民政府" "编制内涝防治规划" "纳入本行政区域的排水规划"
theorem rule_3f62efd9da1e_11 (f : Key → Fact) :
    evaluate check_3f62efd9da1e_11 f = .opposed ↔ Opposed check_3f62efd9da1e_11 f :=
  opposed_iff _ _
example : probes check_3f62efd9da1e_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第十九条（节选）　公共排水设施验收合格的，建设单位应当与排水主管部门办理移交手续。
条件义务
-/
def check_3f62efd9da1e_19 : Clause := .duty "公共排水设施验收合格的" "建设单位" "与排水主管部门办理移交手续"
theorem rule_3f62efd9da1e_19 (f : Key → Fact) :
    evaluate check_3f62efd9da1e_19 f = .opposed ↔ Opposed check_3f62efd9da1e_19 f :=
  opposed_iff _ _
example : probes check_3f62efd9da1e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第二十条（节选）　市、县（市、区）精神文明建设工作机构和有关部门应当开展道德模范、身边好人、最美人物、优秀志愿者等道德先进人物推选活动，并给予道德先进人物表扬奖励。
并列义务
-/
def check_cee220edd7db_20 : Clause := .both "市、县（市、区）精神文明建设工作机构和有关部门" "开展道德模范、身边好人、最美人物、优秀志愿者等道德先进人物推选活动" "给予道德先进人物表扬奖励"
theorem rule_cee220edd7db_20 (f : Key → Fact) :
    evaluate check_cee220edd7db_20 f = .opposed ↔ Opposed check_cee220edd7db_20 f :=
  opposed_iff _ _
example : probes check_cee220edd7db_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第二十二条（节选）　国家机关、人民团体、企业事业单位、社会组织应当制定文明行为规范引导措施和行业文明行为标准，并将文明行为培训纳入任职培训、岗位培训内容。
并列义务
-/
def check_cee220edd7db_22 : Clause := .both "国家机关、人民团体、企业事业单位、社会组织" "制定文明行为规范引导措施和行业文明行为标准" "将文明行为培训纳入任职培训、岗位培训内容"
theorem rule_cee220edd7db_22 (f : Key → Fact) :
    evaluate check_cee220edd7db_22 f = .opposed ↔ Opposed check_cee220edd7db_22 f :=
  opposed_iff _ _
example : probes check_cee220edd7db_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第十五条（节选）　利用历史、文化等人文资源开发旅游项目的，应当保持其传统格局和历史风貌。
条件义务
-/
def check_823df23ae0bf_15 : Clause := .duty "利用历史、文化等人文资源开发旅游项目的" "" "保持其传统格局和历史风貌"
theorem rule_823df23ae0bf_15 (f : Key → Fact) :
    evaluate check_823df23ae0bf_15 f = .opposed ↔ Opposed check_823df23ae0bf_15 f :=
  opposed_iff _ _
example : probes check_823df23ae0bf_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第四十二条（节选）　旅游行业组织应当依据法律、法规和章程对其会员进行诚信等级评定，并向社会公布。
并列义务
-/
def check_823df23ae0bf_42 : Clause := .both "旅游行业组织" "依据法律、法规和章程对其会员进行诚信等级评定" "向社会公布"
theorem rule_823df23ae0bf_42 (f : Key → Fact) :
    evaluate check_823df23ae0bf_42 f = .opposed ↔ Opposed check_823df23ae0bf_42 f :=
  opposed_iff _ _
example : probes check_823df23ae0bf_42 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第二十八条（节选）　国家机关、事业单位、国有企业安排残疾人就业未达到规定比例的，应当按照相关规定采取预留岗位、定向招录等方式安置残疾人就业。
条件义务
-/
def check_2b8fd40a3316_28 : Clause := .duty "国家机关、事业单位、国有企业安排残疾人就业未达到规定比例的" "" "按照相关规定采取预留岗位、定向招录等方式安置残疾人就业"
theorem rule_2b8fd40a3316_28 (f : Key → Fact) :
    evaluate check_2b8fd40a3316_28 f = .opposed ↔ Opposed check_2b8fd40a3316_28 f :=
  opposed_iff _ _
example : probes check_2b8fd40a3316_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第二十九条（节选）　国家机关、社会团体、企业事业单位、民办非企业单位等各类用人单位安排残疾人就业未达到规定比例的，应当缴纳残疾人就业保障金。
条件义务
-/
def check_2b8fd40a3316_29 : Clause := .duty "国家机关、社会团体、企业事业单位、民办非企业单位等各类用人单位安排残疾人就业未达到规定比例的" "" "缴纳残疾人就业保障金"
theorem rule_2b8fd40a3316_29 (f : Key → Fact) :
    evaluate check_2b8fd40a3316_29 f = .opposed ↔ Opposed check_2b8fd40a3316_29 f :=
  opposed_iff _ _
example : probes check_2b8fd40a3316_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第四十八条（节选）　市、县（市、区）人民政府及其发展改革、自然资源和规划、住房和城乡建设等部门应当组织编制、实施无障碍环境建设发展规划，并将其纳入国民经济和社会发展规划以及国土空间规划。
并列义务
-/
def check_2b8fd40a3316_48 : Clause := .both "市、县（市、区）人民政府及其发展改革、自然资源和规划、住房和城乡建设等部门" "组织编制、实施无障碍环境建设发展规划" "将其纳入国民经济和社会发展规划以及国土空间规划"
theorem rule_2b8fd40a3316_48 (f : Key → Fact) :
    evaluate check_2b8fd40a3316_48 f = .opposed ↔ Opposed check_2b8fd40a3316_48 f :=
  opposed_iff _ _
example : probes check_2b8fd40a3316_48 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第四十一条（节选）　消防救援部门在消防监督管理中发现不属于本部门职责范围内的问题或者违法线索的，应当及时移送并形成记录备查。
条件义务
-/
def check_95551916b0be_41 : Clause := .duty "消防救援部门在消防监督管理中发现不属于本部门职责范围内的问题或者违法线索的" "" "及时移送并形成记录备查"
theorem rule_95551916b0be_41 (f : Key → Fact) :
    evaluate check_95551916b0be_41 f = .opposed ↔ Opposed check_95551916b0be_41 f :=
  opposed_iff _ _
example : probes check_95551916b0be_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第二十五条（节选）　业主或者其他利害关系人对业主委员会履行职责有意见、建议的，应当通过合法、合理的渠道和方式提出。
条件义务
-/
def check_f185a5f37f86_25 : Clause := .duty "业主或者其他利害关系人对业主委员会履行职责有意见、建议的" "" "通过合法、合理的渠道和方式提出"
theorem rule_f185a5f37f86_25 (f : Key → Fact) :
    evaluate check_f185a5f37f86_25 f = .opposed ↔ Opposed check_f185a5f37f86_25 f :=
  opposed_iff _ _
example : probes check_f185a5f37f86_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第三十三条（节选）　更换项目负责人的，应当及时告知业主并在物业管理区域内显著位置进行公示。
条件义务
-/
def check_f185a5f37f86_33 : Clause := .duty "更换项目负责人的" "" "及时告知业主并在物业管理区域内显著位置进行公示"
theorem rule_f185a5f37f86_33 (f : Key → Fact) :
    evaluate check_f185a5f37f86_33 f = .opposed ↔ Opposed check_f185a5f37f86_33 f :=
  opposed_iff _ _
example : probes check_f185a5f37f86_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第三十九条（节选）　物业服务人应当将承接查验有关的文件、资料和记录建立档案，并妥善保管。
并列义务
-/
def check_f185a5f37f86_39 : Clause := .both "物业服务人" "将承接查验有关的文件、资料和记录建立档案" "妥善保管"
theorem rule_f185a5f37f86_39 (f : Key → Fact) :
    evaluate check_f185a5f37f86_39 f = .opposed ↔ Opposed check_f185a5f37f86_39 f :=
  opposed_iff _ _
example : probes check_f185a5f37f86_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第十一条（节选）　市、县（市、区）人民政府应当每五年进行一次革命遗址和纪念设施普查，并根据普查结果及时调整革命遗址和纪念设施数据库、保护名录。
并列义务
-/
def check_5af94f86c7f5_11 : Clause := .both "市、县（市、区）人民政府" "每五年进行一次革命遗址和纪念设施普查" "根据普查结果及时调整革命遗址和纪念设施数据库、保护名录"
theorem rule_5af94f86c7f5_11 (f : Key → Fact) :
    evaluate check_5af94f86c7f5_11 f = .opposed ↔ Opposed check_5af94f86c7f5_11 f :=
  opposed_iff _ _
example : probes check_5af94f86c7f5_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第二十五条（节选）　革命遗址和纪念设施已全部毁坏的，应当实施遗址保护。
条件义务
-/
def check_5af94f86c7f5_25 : Clause := .duty "革命遗址和纪念设施已全部毁坏的" "" "实施遗址保护"
theorem rule_5af94f86c7f5_25 (f : Key → Fact) :
    evaluate check_5af94f86c7f5_25 f = .opposed ↔ Opposed check_5af94f86c7f5_25 f :=
  opposed_iff _ _
example : probes check_5af94f86c7f5_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第十六条（节选）　饮用水工程未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_10e8fa9cbdc0_16 : Clause := .ban "饮用水工程未经验收或者验收不合格的" "" "投入使用"
theorem rule_10e8fa9cbdc0_16 (f : Key → Fact) :
    evaluate check_10e8fa9cbdc0_16 f = .opposed ↔ Opposed check_10e8fa9cbdc0_16 f :=
  opposed_iff _ _
example : probes check_10e8fa9cbdc0_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第二十条（节选）　生态环境部门应当建立饮用水水源地水质实时监测和预警机制，并向供水主管部门和供水单位提供水质监测数据。
并列义务
-/
def check_10e8fa9cbdc0_20 : Clause := .both "生态环境部门" "建立饮用水水源地水质实时监测和预警机制" "向供水主管部门和供水单位提供水质监测数据"
theorem rule_10e8fa9cbdc0_20 (f : Key → Fact) :
    evaluate check_10e8fa9cbdc0_20 f = .opposed ↔ Opposed check_10e8fa9cbdc0_20 f :=
  opposed_iff _ _
example : probes check_10e8fa9cbdc0_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第二十七条（节选）　水量、水压不能保障消防用水的，供水单位应当及时告知消防救援机构。
条件义务
-/
def check_10e8fa9cbdc0_27 : Clause := .duty "水量、水压不能保障消防用水的" "供水单位" "及时告知消防救援机构"
theorem rule_10e8fa9cbdc0_27 (f : Key → Fact) :
    evaluate check_10e8fa9cbdc0_27 f = .opposed ↔ Opposed check_10e8fa9cbdc0_27 f :=
  opposed_iff _ _
example : probes check_10e8fa9cbdc0_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当在饮用水水源保护区边界设置界桩、警示标志以及隔离设施，并依法明确管理、维护的责任主体。
并列义务
-/
def check_10e8fa9cbdc0_29 : Clause := .both "市、县（市、区）人民政府" "在饮用水水源保护区边界设置界桩、警示标志以及隔离设施" "依法明确管理、维护的责任主体"
theorem rule_10e8fa9cbdc0_29 (f : Key → Fact) :
    evaluate check_10e8fa9cbdc0_29 f = .opposed ↔ Opposed check_10e8fa9cbdc0_29 f :=
  opposed_iff _ _
example : probes check_10e8fa9cbdc0_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第十二条（节选）　确需修改、调整的，应当按照原编制程序重新报批、公布和备案。
条件义务
-/
def check_621d53efe274_12 : Clause := .duty "确需修改、调整的" "" "按照原编制程序重新报批、公布和备案"
theorem rule_621d53efe274_12 (f : Key → Fact) :
    evaluate check_621d53efe274_12 f = .opposed ↔ Opposed check_621d53efe274_12 f :=
  opposed_iff _ _
example : probes check_621d53efe274_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第三十四条（节选）　发现黄海湿地面积减少、水土污染、生态功能退化、生物种群变化明显等情况的，市或者县（市、区）人民政府应当及时组织有关部门、单位采取措施予以恢复、修复。
条件义务
-/
def check_621d53efe274_34 : Clause := .duty "发现黄海湿地面积减少、水土污染、生态功能退化、生物种群变化明显等情况的" "市或者县（市、区）人民政府" "及时组织有关部门、单位采取措施予以恢复、修复"
theorem rule_621d53efe274_34 (f : Key → Fact) :
    evaluate check_621d53efe274_34 f = .opposed ↔ Opposed check_621d53efe274_34 f :=
  opposed_iff _ _
example : probes check_621d53efe274_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
