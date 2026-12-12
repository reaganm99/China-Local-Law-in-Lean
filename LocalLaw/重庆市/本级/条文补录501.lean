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

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第二十条（节选）　中医诊所医务人员上岗工作时，应当佩带载有本诊所名称、本人姓名、职务、职称等真实执业信息的标牌。
阶段义务
-/
def check_d630eb2dfddc_20 : Clause := .duty "中医诊所医务人员上岗工作时" "" "佩带载有本诊所名称、本人姓名、职务、职称等真实执业信息的标牌"
theorem rule_d630eb2dfddc_20 (f : Key → Fact) :
    evaluate check_d630eb2dfddc_20 f = .opposed ↔ Opposed check_d630eb2dfddc_20 f :=
  opposed_iff _ _
example : probes check_d630eb2dfddc_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第二十二条（节选）　质量技术监督部门、工商行政管理部门在编制监督检查计划时，应当征求企业、行业主管部门、行业协会和社会公众的意见。
阶段义务
-/
def check_0dd2d8b7571c_22 : Clause := .duty "质量技术监督部门、工商行政管理部门在编制监督检查计划时" "" "征求企业、行业主管部门、行业协会和社会公众的意见"
theorem rule_0dd2d8b7571c_22 (f : Key → Fact) :
    evaluate check_0dd2d8b7571c_22 f = .opposed ↔ Opposed check_0dd2d8b7571c_22 f :=
  opposed_iff _ _
example : probes check_0dd2d8b7571c_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第二十三条（节选）　符合法律法规规定生育的女职工产假期间，男方所在单位应当给予男方护理假二十天。
阶段义务
-/
def check_300e74380f35_23 : Clause := .duty "符合法律法规规定生育的女职工产假期间" "男方所在单位" "给予男方护理假二十天"
theorem rule_300e74380f35_23 (f : Key → Fact) :
    evaluate check_300e74380f35_23 f = .opposed ↔ Opposed check_300e74380f35_23 f :=
  opposed_iff _ _
example : probes check_300e74380f35_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第二十三条（节选）　承办单位书面答复代表时，应当附上重庆市人大代表建议、批评和意见答复函回执。
阶段义务
-/
def check_4dde4c1cf394_23 : Clause := .duty "承办单位书面答复代表时" "" "附上重庆市人大代表建议、批评和意见答复函回执"
theorem rule_4dde4c1cf394_23 (f : Key → Fact) :
    evaluate check_4dde4c1cf394_23 f = .opposed ↔ Opposed check_4dde4c1cf394_23 f :=
  opposed_iff _ _
example : probes check_4dde4c1cf394_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第十三条（节选）　常委会举行会议时，市人民政府、市监察委员会、市高级人民法院、市人民检察院应当有一名负责人列席会议。
阶段义务
-/
def check_e4757f3902c2_13 : Clause := .duty "常委会举行会议时" "市人民政府、市监察委员会、市高级人民法院、市人民检察院" "有一名负责人列席会议"
theorem rule_e4757f3902c2_13 (f : Key → Fact) :
    evaluate check_e4757f3902c2_13 f = .opposed ↔ Opposed check_e4757f3902c2_13 f :=
  opposed_iff _ _
example : probes check_e4757f3902c2_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第三十九条（节选）　财政经济委员会进行初步审查时，应当邀请代表参加。
阶段义务
-/
def check_d51fe30272d4_39 : Clause := .duty "财政经济委员会进行初步审查时" "" "邀请代表参加"
theorem rule_d51fe30272d4_39 (f : Key → Fact) :
    evaluate check_d51fe30272d4_39 f = .opposed ↔ Opposed check_d51fe30272d4_39 f :=
  opposed_iff _ _
example : probes check_d51fe30272d4_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第二十八条（节选）　出现紧急情况时，应当及时向有关部门反映。
阶段义务
-/
def check_d7c2c61d3d90_28 : Clause := .duty "出现紧急情况时" "" "及时向有关部门反映"
theorem rule_d7c2c61d3d90_28 (f : Key → Fact) :
    evaluate check_d7c2c61d3d90_28 f = .opposed ↔ Opposed check_d7c2c61d3d90_28 f :=
  opposed_iff _ _
example : probes check_d7c2c61d3d90_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286962b12800
原文节选
第二十一条（节选）　未经原审批部门同意，任何单位和个人不得擅自改变设计。
批准或同意等前提
-/
def check_5bd3ef40f0e4_21 : Clause := .ban "未经原审批部门同意" "任何单位和个人" "擅自改变设计"
theorem rule_5bd3ef40f0e4_21 (f : Key → Fact) :
    evaluate check_5bd3ef40f0e4_21 f = .opposed ↔ Opposed check_5bd3ef40f0e4_21 f :=
  opposed_iff _ _
example : probes check_5bd3ef40f0e4_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第七十条（节选）　企业破产过程中，税务机关应当按照有关规定自动解除或者经破产管理人申请解除破产企业非正常户认定状态。
阶段义务
-/
def check_f5a18c8da102_70 : Clause := .duty "企业破产过程中" "税务机关" "按照有关规定自动解除或者经破产管理人申请解除破产企业非正常户认定状态"
theorem rule_f5a18c8da102_70 (f : Key → Fact) :
    evaluate check_f5a18c8da102_70 f = .opposed ↔ Opposed check_f5a18c8da102_70 f :=
  opposed_iff _ _
example : probes check_f5a18c8da102_70 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5c6f1b590e16
原文节选
第四十条（节选）　公安机关赔偿损失后，应当责令有故意或者重大过失的辅警依法承担全部或者部分赔偿费用。
阶段义务
-/
def check_bbf1aaed97cc_40 : Clause := .duty "公安机关赔偿损失后" "" "责令有故意或者重大过失的辅警依法承担全部或者部分赔偿费用"
theorem rule_bbf1aaed97cc_40 (f : Key → Fact) :
    evaluate check_bbf1aaed97cc_40 f = .opposed ↔ Opposed check_bbf1aaed97cc_40 f :=
  opposed_iff _ _
example : probes check_bbf1aaed97cc_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第四十七条（节选）　公路突发事件发生后，市、区县（自治县）人民政府应当立即开展应急处置。
阶段义务
-/
def check_bd6e978d743a_47 : Clause := .duty "公路突发事件发生后" "市、区县（自治县）人民政府" "立即开展应急处置"
theorem rule_bd6e978d743a_47 (f : Key → Fact) :
    evaluate check_bd6e978d743a_47 f = .opposed ↔ Opposed check_bd6e978d743a_47 f :=
  opposed_iff _ _
example : probes check_bd6e978d743a_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第五十二条（节选）　机动车发生交通事故或者故障确需在应急车道内临时停车时，应当按照规定使用灯光、设置故障车警告标志。
阶段义务
-/
def check_bd6e978d743a_52 : Clause := .duty "机动车发生交通事故或者故障确需在应急车道内临时停车时" "" "按照规定使用灯光、设置故障车警告标志"
theorem rule_bd6e978d743a_52 (f : Key → Fact) :
    evaluate check_bd6e978d743a_52 f = .opposed ↔ Opposed check_bd6e978d743a_52 f :=
  opposed_iff _ _
example : probes check_bd6e978d743a_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第五十六条（节选）　公路监督检查人员依法进行监督检查时，公路服务区经营者应当为监督检查提供必要的协助。
阶段义务
-/
def check_bd6e978d743a_56 : Clause := .duty "公路监督检查人员依法进行监督检查时" "公路服务区经营者" "为监督检查提供必要的协助"
theorem rule_bd6e978d743a_56 (f : Key → Fact) :
    evaluate check_bd6e978d743a_56 f = .opposed ↔ Opposed check_bd6e978d743a_56 f :=
  opposed_iff _ _
example : probes check_bd6e978d743a_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第四条（节选）　市农业农村主管部门编制农业农村发展规划时，应当明确农业机械化发展的目标任务、科研开发与推广应用、扶持措施等。
阶段义务
-/
def check_546193f402a3_4 : Clause := .duty "市农业农村主管部门编制农业农村发展规划时" "" "明确农业机械化发展的目标任务、科研开发与推广应用、扶持措施等"
theorem rule_546193f402a3_4 (f : Key → Fact) :
    evaluate check_546193f402a3_4 f = .opposed ↔ Opposed check_546193f402a3_4 f :=
  opposed_iff _ _
example : probes check_546193f402a3_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第十二条（节选）　有关行政部门审查用人单位承接投资、参加政府采购等申请时，应当将用人单位三年内是否存在重大劳动保障违法记录作为参考。
阶段义务
-/
def check_4a656ddb1a62_12 : Clause := .duty "有关行政部门审查用人单位承接投资、参加政府采购等申请时" "" "将用人单位三年内是否存在重大劳动保障违法记录作为参考"
theorem rule_4a656ddb1a62_12 (f : Key → Fact) :
    evaluate check_4a656ddb1a62_12 f = .opposed ↔ Opposed check_4a656ddb1a62_12 f :=
  opposed_iff _ _
example : probes check_4a656ddb1a62_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第七条（节选）　发生医疗纠纷时，应当按照法律法规和有关规定妥善处理。
阶段义务
-/
def check_7f757487f8e1_7 : Clause := .duty "发生医疗纠纷时" "" "按照法律法规和有关规定妥善处理"
theorem rule_7f757487f8e1_7 (f : Key → Fact) :
    evaluate check_7f757487f8e1_7 f = .opposed ↔ Opposed check_7f757487f8e1_7 f :=
  opposed_iff _ _
example : probes check_7f757487f8e1_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第十七条（节选）　申请人在取得《设置医疗机构批准书》后，应当在规定的有效期内设置医疗机构。
阶段义务
-/
def check_7f757487f8e1_17 : Clause := .duty "申请人在取得《设置医疗机构批准书》后" "" "在规定的有效期内设置医疗机构"
theorem rule_7f757487f8e1_17 (f : Key → Fact) :
    evaluate check_7f757487f8e1_17 f = .opposed ↔ Opposed check_7f757487f8e1_17 f :=
  opposed_iff _ _
example : probes check_7f757487f8e1_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第二十六条（节选）　行政机关和法律、法规授权的具有管理公共事务职能的组织制定涉及市场主体经济活动的公共政策措施时，应当进行公平竞争审查。
阶段义务
-/
def check_1e0c451093a7_26 : Clause := .duty "行政机关和法律、法规授权的具有管理公共事务职能的组织制定涉及市场主体经济活动的公共政策措施时" "" "进行公平竞争审查"
theorem rule_1e0c451093a7_26 (f : Key → Fact) :
    evaluate check_1e0c451093a7_26 f = .opposed ↔ Opposed check_1e0c451093a7_26 f :=
  opposed_iff _ _
example : probes check_1e0c451093a7_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第四十四条（节选）　根据审查要求、审查建议进行的规范性文件审查工作结束后，备案审查工作机构应当将审查结论书面或者口头反馈审查要求、审查建议提起人。
阶段义务
-/
def check_db50c4654fe3_44 : Clause := .duty "根据审查要求、审查建议进行的规范性文件审查工作结束后" "备案审查工作机构" "将审查结论书面或者口头反馈审查要求、审查建议提起人"
theorem rule_db50c4654fe3_44 (f : Key → Fact) :
    evaluate check_db50c4654fe3_44 f = .opposed ↔ Opposed check_db50c4654fe3_44 f :=
  opposed_iff _ _
example : probes check_db50c4654fe3_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第二十条（节选）　区县（自治县）人民政府作出房屋征收决定前，应当按照有关规定进行社会稳定风险评估。
阶段义务
-/
def check_5ece454ddfa6_20 : Clause := .duty "区县（自治县）人民政府作出房屋征收决定前" "" "按照有关规定进行社会稳定风险评估"
theorem rule_5ece454ddfa6_20 (f : Key → Fact) :
    evaluate check_5ece454ddfa6_20 f = .opposed ↔ Opposed check_5ece454ddfa6_20 f :=
  opposed_iff _ _
example : probes check_5ece454ddfa6_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第二十一条（节选）　区县（自治县）人民政府作出房屋征收决定前，应当落实征收补偿费用和产权调换房屋。
阶段义务
-/
def check_5ece454ddfa6_21 : Clause := .duty "区县（自治县）人民政府作出房屋征收决定前" "" "落实征收补偿费用和产权调换房屋"
theorem rule_5ece454ddfa6_21 (f : Key → Fact) :
    evaluate check_5ece454ddfa6_21 f = .opposed ↔ Opposed check_5ece454ddfa6_21 f :=
  opposed_iff _ _
example : probes check_5ece454ddfa6_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第三十一条（节选）　房屋征收决定公告后，区县（自治县）房屋征收部门应当将分户的初步评估结果在征收范围内向被征收人公示七个工作日。
阶段义务
-/
def check_5ece454ddfa6_31 : Clause := .duty "房屋征收决定公告后" "区县（自治县）房屋征收部门" "将分户的初步评估结果在征收范围内向被征收人公示七个工作日"
theorem rule_5ece454ddfa6_31 (f : Key → Fact) :
    evaluate check_5ece454ddfa6_31 f = .opposed ↔ Opposed check_5ece454ddfa6_31 f :=
  opposed_iff _ _
example : probes check_5ece454ddfa6_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文节选
第二十条（节选）　市、区县（自治县）人民政府有关部门对列入目录的建设项目进行审批、核准和重要产品设计定型时，应当按照国家有关规定征求军事机关的意见。
阶段义务
-/
def check_b2f111a027c4_20 : Clause := .duty "市、区县（自治县）人民政府有关部门对列入目录的建设项目进行审批、核准和重要产品设计定型时" "" "按照国家有关规定征求军事机关的意见"
theorem rule_b2f111a027c4_20 (f : Key → Fact) :
    evaluate check_b2f111a027c4_20 f = .opposed ↔ Opposed check_b2f111a027c4_20 f :=
  opposed_iff _ _
example : probes check_b2f111a027c4_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文节选
第二十六条（节选）　市、区县（自治县）人民政府将被征用的民用资源交付使用单位时，应当按照规定办理交接手续。
阶段义务
-/
def check_b2f111a027c4_26 : Clause := .duty "市、区县（自治县）人民政府将被征用的民用资源交付使用单位时" "" "按照规定办理交接手续"
theorem rule_b2f111a027c4_26 (f : Key → Fact) :
    evaluate check_b2f111a027c4_26 f = .opposed ↔ Opposed check_b2f111a027c4_26 f :=
  opposed_iff _ _
example : probes check_b2f111a027c4_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第二十八条（节选）　登记机构换发不动产权属证书、不动产登记证明前，应当收回注销原不动产权属证书、不动产登记证明。
阶段义务
-/
def check_093e81c0475a_28 : Clause := .duty "登记机构换发不动产权属证书、不动产登记证明前" "" "收回注销原不动产权属证书、不动产登记证明"
theorem rule_093e81c0475a_28 (f : Key → Fact) :
    evaluate check_093e81c0475a_28 f = .opposed ↔ Opposed check_093e81c0475a_28 f :=
  opposed_iff _ _
example : probes check_093e81c0475a_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第四十三条（节选）　供役地和需役地分属不同登记机构登记时，申请人应当先向供役地的登记机构提出登记申请。
阶段义务
-/
def check_093e81c0475a_43 : Clause := .duty "供役地和需役地分属不同登记机构登记时" "申请人" "先向供役地的登记机构提出登记申请"
theorem rule_093e81c0475a_43 (f : Key → Fact) :
    evaluate check_093e81c0475a_43 f = .opposed ↔ Opposed check_093e81c0475a_43 f :=
  opposed_iff _ _
example : probes check_093e81c0475a_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第二十条（节选）　永久基本农田经依法划定后，任何单位和个人不得擅自占用或者改变其用途。
阶段禁止
-/
def check_22e4e7aa1373_20 : Clause := .ban "永久基本农田经依法划定后" "任何单位和个人" "擅自占用或者改变其用途"
theorem rule_22e4e7aa1373_20 (f : Key → Fact) :
    evaluate check_22e4e7aa1373_20 f = .opposed ↔ Opposed check_22e4e7aa1373_20 f :=
  opposed_iff _ _
example : probes check_22e4e7aa1373_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文节选
第十二条（节选）　民政部门或者其他部门收到地名命名、更名的申请后，应当对申请材料进行核实。
阶段义务
-/
def check_57ba35863e8a_12 : Clause := .duty "民政部门或者其他部门收到地名命名、更名的申请后" "" "对申请材料进行核实"
theorem rule_57ba35863e8a_12 (f : Key → Fact) :
    evaluate check_57ba35863e8a_12 f = .opposed ↔ Opposed check_57ba35863e8a_12 f :=
  opposed_iff _ _
example : probes check_57ba35863e8a_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第十八条（节选）　年度立法计划公布后，起草单位、提案单位、调研单位应当遵照执行。
阶段义务
-/
def check_6e1533977beb_18 : Clause := .duty "年度立法计划公布后" "起草单位、提案单位、调研单位" "遵照执行"
theorem rule_6e1533977beb_18 (f : Key → Fact) :
    evaluate check_6e1533977beb_18 f = .opposed ↔ Opposed check_6e1533977beb_18 f :=
  opposed_iff _ _
example : probes check_6e1533977beb_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第三十五条（节选）　区县（自治县）人民政府或者应急主管部门、规划自然资源主管部门接到特大型或者大型地质灾害灾情或者险情报告后，应当在一小时之内报告市人民政府或者市应急主管部门、市规划自然资源主管部门。
阶段义务
-/
def check_f7dc296989df_35 : Clause := .duty "区县（自治县）人民政府或者应急主管部门、规划自然资源主管部门接到特大型或者大型地质灾害灾情或者险情报告后" "" "在一小时之内报告市人民政府或者市应急主管部门、市规划自然资源主管部门"
theorem rule_f7dc296989df_35 (f : Key → Fact) :
    evaluate check_f7dc296989df_35 f = .opposed ↔ Opposed check_f7dc296989df_35 f :=
  opposed_iff _ _
example : probes check_f7dc296989df_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第三十七条（节选）　发生特大型或者大型地质灾害灾情时，市人民政府应当成立地质灾害抢险救灾指挥机构。
阶段义务
-/
def check_f7dc296989df_37 : Clause := .duty "发生特大型或者大型地质灾害灾情时" "市人民政府" "成立地质灾害抢险救灾指挥机构"
theorem rule_f7dc296989df_37 (f : Key → Fact) :
    evaluate check_f7dc296989df_37 f = .opposed ↔ Opposed check_f7dc296989df_37 f :=
  opposed_iff _ _
example : probes check_f7dc296989df_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第三十九条（节选）　发生地质灾害时，市、区县（自治县）人民政府及其应急、卫生健康等部门应当依法做好受灾群众的避险转移、医疗救护、卫生防疫、救灾物资发放和灾情调查评估等工作。
阶段义务
-/
def check_f7dc296989df_39 : Clause := .duty "发生地质灾害时" "市、区县（自治县）人民政府及其应急、卫生健康等部门" "依法做好受灾群众的避险转移、医疗救护、卫生防疫、救灾物资发放和灾情调查评估等工作"
theorem rule_f7dc296989df_39 (f : Key → Fact) :
    evaluate check_f7dc296989df_39 f = .opposed ↔ Opposed check_f7dc296989df_39 f :=
  opposed_iff _ _
example : probes check_f7dc296989df_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第四十五条（节选）　地质灾害治理工程竣工后，应当依照国家和本市有关规定组织竣工验收。
阶段义务
-/
def check_f7dc296989df_45 : Clause := .duty "地质灾害治理工程竣工后" "" "依照国家和本市有关规定组织竣工验收"
theorem rule_f7dc296989df_45 (f : Key → Fact) :
    evaluate check_f7dc296989df_45 f = .opposed ↔ Opposed check_f7dc296989df_45 f :=
  opposed_iff _ _
example : probes check_f7dc296989df_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第十八条（节选）　组织编制机关上报审批时，应当将审议意见和根据审议意见修改规划的情况一并报送。
阶段义务
-/
def check_be7bfb6ca5d0_18 : Clause := .duty "组织编制机关上报审批时" "" "将审议意见和根据审议意见修改规划的情况一并报送"
theorem rule_be7bfb6ca5d0_18 (f : Key → Fact) :
    evaluate check_be7bfb6ca5d0_18 f = .opposed ↔ Opposed check_be7bfb6ca5d0_18 f :=
  opposed_iff _ _
example : probes check_be7bfb6ca5d0_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第三十条（节选）　市和区县（自治县）人民政府在组织编制城乡规划过程中和批准城乡规划前，应当要求本级城乡规划主管部门组织专家和有关部门审查。
阶段义务
-/
def check_be7bfb6ca5d0_30 : Clause := .duty "市和区县（自治县）人民政府在组织编制城乡规划过程中和批准城乡规划前" "" "要求本级城乡规划主管部门组织专家和有关部门审查"
theorem rule_be7bfb6ca5d0_30 (f : Key → Fact) :
    evaluate check_be7bfb6ca5d0_30 f = .opposed ↔ Opposed check_be7bfb6ca5d0_30 f :=
  opposed_iff _ _
example : probes check_be7bfb6ca5d0_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第三十六条（节选）　市、区县（自治县）人民政府在新区建设、旧城改造和市政基础设施建设时，应当按照相关规定配套建设雨水利用和再生水利用设施。
阶段义务
-/
def check_53c41b5a7915_36 : Clause := .duty "市、区县（自治县）人民政府在新区建设、旧城改造和市政基础设施建设时" "" "按照相关规定配套建设雨水利用和再生水利用设施"
theorem rule_53c41b5a7915_36 (f : Key → Fact) :
    evaluate check_53c41b5a7915_36 f = .opposed ↔ Opposed check_53c41b5a7915_36 f :=
  opposed_iff _ _
example : probes check_53c41b5a7915_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第二十五条（节选）　建设项目按照基本建设程序审批时，应当有城市园林绿化主管部门参加审查附属园林绿化工程设计方案。
阶段义务
-/
def check_11d468cecb90_25 : Clause := .duty "建设项目按照基本建设程序审批时" "" "有城市园林绿化主管部门参加审查附属园林绿化工程设计方案"
theorem rule_11d468cecb90_25 (f : Key → Fact) :
    evaluate check_11d468cecb90_25 f = .opposed ↔ Opposed check_11d468cecb90_25 f :=
  opposed_iff _ _
example : probes check_11d468cecb90_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文节选
第二十九条（节选）　房地产开发企业在商品房交付使用时，应当向购买人提供由市住房城乡建设主管部门统一监制的商品房使用说明书和商品房质量保证书。
阶段义务
-/
def check_3f74a22250d8_29 : Clause := .duty "房地产开发企业在商品房交付使用时" "" "向购买人提供由市住房城乡建设主管部门统一监制的商品房使用说明书和商品房质量保证书"
theorem rule_3f74a22250d8_29 (f : Key → Fact) :
    evaluate check_3f74a22250d8_29 f = .opposed ↔ Opposed check_3f74a22250d8_29 f :=
  opposed_iff _ _
example : probes check_3f74a22250d8_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第十三条（节选）　交易当事人发生面积纠纷时，应当以套内建筑面积和套内建筑面积价格作为处理纠纷的计价依据。
阶段义务
-/
def check_5ac1555f3637_13 : Clause := .duty "交易当事人发生面积纠纷时" "" "以套内建筑面积和套内建筑面积价格作为处理纠纷的计价依据"
theorem rule_5ac1555f3637_13 (f : Key → Fact) :
    evaluate check_5ac1555f3637_13 f = .opposed ↔ Opposed check_5ac1555f3637_13 f :=
  opposed_iff _ _
example : probes check_5ac1555f3637_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第十八条（节选）　生态环境主管部门或者其他负有环境保护监督管理职责的部门接到大气污染违法行为举报后，应当按照规定进行登记、核实并处理。
阶段义务
-/
def check_01c5111672d9_18 : Clause := .duty "生态环境主管部门或者其他负有环境保护监督管理职责的部门接到大气污染违法行为举报后" "" "按照规定进行登记、核实并处理"
theorem rule_01c5111672d9_18 (f : Key → Fact) :
    evaluate check_01c5111672d9_18 f = .opposed ↔ Opposed check_01c5111672d9_18 f :=
  opposed_iff _ _
example : probes check_01c5111672d9_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第十五条（节选）　天然气管理部门发现可能发生天然气供应严重短缺、供应中断等突发事件时，应当提请本级人民政府及时发布预警信息。
阶段义务
-/
def check_bb459f0b56b4_15 : Clause := .duty "天然气管理部门发现可能发生天然气供应严重短缺、供应中断等突发事件时" "" "提请本级人民政府及时发布预警信息"
theorem rule_bb459f0b56b4_15 (f : Key → Fact) :
    evaluate check_bb459f0b56b4_15 f = .opposed ↔ Opposed check_bb459f0b56b4_15 f :=
  opposed_iff _ _
example : probes check_bb459f0b56b4_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第十条（节选）　制定涉及妇女权益的地方性法规、规章、政策、经济和社会发展规划时，应当听取妇女联合会的意见。
阶段义务
-/
def check_9d665c54bbbc_10 : Clause := .duty "制定涉及妇女权益的地方性法规、规章、政策、经济和社会发展规划时" "" "听取妇女联合会的意见"
theorem rule_9d665c54bbbc_10 (f : Key → Fact) :
    evaluate check_9d665c54bbbc_10 f = .opposed ↔ Opposed check_9d665c54bbbc_10 f :=
  opposed_iff _ _
example : probes check_9d665c54bbbc_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第十五条（节选）　国家机关、国有企业事业单位、社会团体及干部管理部门在选拔领导干部时，应当听取妇女联合会的推荐意见。
阶段义务
-/
def check_9d665c54bbbc_15 : Clause := .duty "国家机关、国有企业事业单位、社会团体及干部管理部门在选拔领导干部时" "" "听取妇女联合会的推荐意见"
theorem rule_9d665c54bbbc_15 (f : Key → Fact) :
    evaluate check_9d665c54bbbc_15 f = .opposed ↔ Opposed check_9d665c54bbbc_15 f :=
  opposed_iff _ _
example : probes check_9d665c54bbbc_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第二十八条（节选）　在确定劳动定额和报酬标准时，不得附加歧视妇女的条件。
阶段禁止
-/
def check_9d665c54bbbc_28 : Clause := .ban "在确定劳动定额和报酬标准时" "" "附加歧视妇女的条件"
theorem rule_9d665c54bbbc_28 (f : Key → Fact) :
    evaluate check_9d665c54bbbc_28 f = .opposed ↔ Opposed check_9d665c54bbbc_28 f :=
  opposed_iff _ _
example : probes check_9d665c54bbbc_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第三十四条（节选）　编制国土空间、应急管理、防灾减灾等规划时，应当综合考虑城市运行安全保障。
阶段义务
-/
def check_a76a38920ba6_34 : Clause := .duty "编制国土空间、应急管理、防灾减灾等规划时" "" "综合考虑城市运行安全保障"
theorem rule_a76a38920ba6_34 (f : Key → Fact) :
    evaluate check_a76a38920ba6_34 f = .opposed ↔ Opposed check_a76a38920ba6_34 f :=
  opposed_iff _ _
example : probes check_a76a38920ba6_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第五十五条（节选）　负有安全生产监督管理职责的部门接到事故报告后，应当立即按照国家有关规定上报事故情况。
阶段义务
-/
def check_a76a38920ba6_55 : Clause := .duty "负有安全生产监督管理职责的部门接到事故报告后" "" "立即按照国家有关规定上报事故情况"
theorem rule_a76a38920ba6_55 (f : Key → Fact) :
    evaluate check_a76a38920ba6_55 f = .opposed ↔ Opposed check_a76a38920ba6_55 f :=
  opposed_iff _ _
example : probes check_a76a38920ba6_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第三十条（节选）　代表因故不能参加代表活动时，应当履行请假手续。
阶段义务
-/
def check_a75e051f3c19_30 : Clause := .duty "代表因故不能参加代表活动时" "" "履行请假手续"
theorem rule_a75e051f3c19_30 (f : Key → Fact) :
    evaluate check_a75e051f3c19_30 f = .opposed ↔ Opposed check_a75e051f3c19_30 f :=
  opposed_iff _ _
example : probes check_a75e051f3c19_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第六十一条（节选）　代表收到书面答复后，应当在一个月内对承办单位的办理情况作出评价。
阶段义务
-/
def check_a75e051f3c19_61 : Clause := .duty "代表收到书面答复后" "" "在一个月内对承办单位的办理情况作出评价"
theorem rule_a75e051f3c19_61 (f : Key → Fact) :
    evaluate check_a75e051f3c19_61 f = .opposed ↔ Opposed check_a75e051f3c19_61 f :=
  opposed_iff _ _
example : probes check_a75e051f3c19_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第六十二条（节选）　有关机关、组织在办理代表建议、批评和意见时，应当建立办理工作台账。
阶段义务
-/
def check_a75e051f3c19_62 : Clause := .duty "有关机关、组织在办理代表建议、批评和意见时" "" "建立办理工作台账"
theorem rule_a75e051f3c19_62 (f : Key → Fact) :
    evaluate check_a75e051f3c19_62 f = .opposed ↔ Opposed check_a75e051f3c19_62 f :=
  opposed_iff _ _
example : probes check_a75e051f3c19_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第六十五条（节选）　少数民族代表执行代表职务时，有关部门应当在语言文字、生活习惯等方面给予必要的帮助和照顾。
阶段义务
-/
def check_a75e051f3c19_65 : Clause := .duty "少数民族代表执行代表职务时" "有关部门" "在语言文字、生活习惯等方面给予必要的帮助和照顾"
theorem rule_a75e051f3c19_65 (f : Key → Fact) :
    evaluate check_a75e051f3c19_65 f = .opposed ↔ Opposed check_a75e051f3c19_65 f :=
  opposed_iff _ _
example : probes check_a75e051f3c19_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第六十六条（节选）　身体残疾或者其他行动不便的代表执行代表职务时，有关部门应当根据需要给予必要的帮助和照顾。
阶段义务
-/
def check_a75e051f3c19_66 : Clause := .duty "身体残疾或者其他行动不便的代表执行代表职务时" "有关部门" "根据需要给予必要的帮助和照顾"
theorem rule_a75e051f3c19_66 (f : Key → Fact) :
    evaluate check_a75e051f3c19_66 f = .opposed ↔ Opposed check_a75e051f3c19_66 f :=
  opposed_iff _ _
example : probes check_a75e051f3c19_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第十六条（节选）　在评定职称时，应当将他们从事农业技术推广工作的实绩和接受专业教育的情况作为考核的重要内容。
阶段义务
-/
def check_103868b70616_16 : Clause := .duty "在评定职称时" "" "将他们从事农业技术推广工作的实绩和接受专业教育的情况作为考核的重要内容"
theorem rule_103868b70616_16 (f : Key → Fact) :
    evaluate check_103868b70616_16 f = .opposed ↔ Opposed check_103868b70616_16 f :=
  opposed_iff _ _
example : probes check_103868b70616_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第二十四条（节选）　询问未成年受害人时，应当通知其未实施家庭暴力行为的法定代理人到场。
阶段义务
-/
def check_dc0456dfb0b0_24 : Clause := .duty "询问未成年受害人时" "" "通知其未实施家庭暴力行为的法定代理人到场"
theorem rule_dc0456dfb0b0_24 (f : Key → Fact) :
    evaluate check_dc0456dfb0b0_24 f = .opposed ↔ Opposed check_dc0456dfb0b0_24 f :=
  opposed_iff _ _
example : probes check_dc0456dfb0b0_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea
原文节选
第十五条（节选）　文物保护工程竣工后，应当按照国家有关规定组织验收。
阶段义务
-/
def check_03ddb6e88d9a_15 : Clause := .duty "文物保护工程竣工后" "" "按照国家有关规定组织验收"
theorem rule_03ddb6e88d9a_15 (f : Key → Fact) :
    evaluate check_03ddb6e88d9a_15 f = .opposed ↔ Opposed check_03ddb6e88d9a_15 f :=
  opposed_iff _ _
example : probes check_03ddb6e88d9a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f41b5f3428
原文节选
第三十八条（节选）　民族自治地方录用公务员时，应当依照法律和有关规定对少数民族人员给予适当照顾。
阶段义务
-/
def check_637354c87c7d_38 : Clause := .duty "民族自治地方录用公务员时" "" "依照法律和有关规定对少数民族人员给予适当照顾"
theorem rule_637354c87c7d_38 (f : Key → Fact) :
    evaluate check_637354c87c7d_38 f = .opposed ↔ Opposed check_637354c87c7d_38 f :=
  opposed_iff _ _
example : probes check_637354c87c7d_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第二十六条（节选）　未经市人民政府渔业行政主管部门批准，任何单位或者个人不得在市级水产种质资源保护区内从事捕捞活动或其他有害于水产种质资源的活动。
批准或同意等前提
-/
def check_d8770e9b5b00_26 : Clause := .ban "未经市人民政府渔业行政主管部门批准" "任何单位或者个人" "在市级水产种质资源保护区内从事捕捞活动或其他有害于水产种质资源的活动"
theorem rule_d8770e9b5b00_26 (f : Key → Fact) :
    evaluate check_d8770e9b5b00_26 f = .opposed ↔ Opposed check_d8770e9b5b00_26 f :=
  opposed_iff _ _
example : probes check_d8770e9b5b00_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286608f124db
原文节选
第十八条（节选）　人民警察接到报告后，应当予以制止。
阶段义务
-/
def check_bdcd4dad9c90_18 : Clause := .duty "人民警察接到报告后" "" "予以制止"
theorem rule_bdcd4dad9c90_18 (f : Key → Fact) :
    evaluate check_bdcd4dad9c90_18 f = .opposed ↔ Opposed check_bdcd4dad9c90_18 f :=
  opposed_iff _ _
example : probes check_bdcd4dad9c90_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第三十条（节选）　在未完成企业生产和生活迁建任务并形成相应生产能力前，任何部门和企业不得用移民补偿资金归还企业集资和各种贷款。
阶段禁止
-/
def check_540e00300e52_30 : Clause := .ban "在未完成企业生产和生活迁建任务并形成相应生产能力前" "任何部门和企业" "用移民补偿资金归还企业集资和各种贷款"
theorem rule_540e00300e52_30 (f : Key → Fact) :
    evaluate check_540e00300e52_30 f = .opposed ↔ Opposed check_540e00300e52_30 f :=
  opposed_iff _ _
example : probes check_540e00300e52_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第二十三条（节选）　审计机关编制审计项目计划时，应当征求本级人民代表大会有关专门委员会或者常务委员会有关工作机构、相关单位的意见。
阶段义务
-/
def check_81c1be8200d1_23 : Clause := .duty "审计机关编制审计项目计划时" "" "征求本级人民代表大会有关专门委员会或者常务委员会有关工作机构、相关单位的意见"
theorem rule_81c1be8200d1_23 (f : Key → Fact) :
    evaluate check_81c1be8200d1_23 f = .opposed ↔ Opposed check_81c1be8200d1_23 f :=
  opposed_iff _ _
example : probes check_81c1be8200d1_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第三十条（节选）　审计机关向有关金融机构查询账户、存款时，应当出具协助查询通知书。
阶段义务
-/
def check_81c1be8200d1_30 : Clause := .duty "审计机关向有关金融机构查询账户、存款时" "" "出具协助查询通知书"
theorem rule_81c1be8200d1_30 (f : Key → Fact) :
    evaluate check_81c1be8200d1_30 f = .opposed ↔ Opposed check_81c1be8200d1_30 f :=
  opposed_iff _ _
example : probes check_81c1be8200d1_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第二十五条（节选）　办理结婚、离婚登记时，婚姻登记机构应当对申请人进行家庭教育宣传指导。
阶段义务
-/
def check_c88e19429304_25 : Clause := .duty "办理结婚、离婚登记时" "婚姻登记机构" "对申请人进行家庭教育宣传指导"
theorem rule_c88e19429304_25 (f : Key → Fact) :
    evaluate check_c88e19429304_25 f = .opposed ↔ Opposed check_c88e19429304_25 f :=
  opposed_iff _ _
example : probes check_c88e19429304_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第二十四条（节选）　用人单位起草劳动合同文本时，应当征求工会的意见。
阶段义务
-/
def check_bbaa37f8d789_24 : Clause := .duty "用人单位起草劳动合同文本时" "" "征求工会的意见"
theorem rule_bbaa37f8d789_24 (f : Key → Fact) :
    evaluate check_bbaa37f8d789_24 f = .opposed ↔ Opposed check_bbaa37f8d789_24 f :=
  opposed_iff _ _
example : probes check_bbaa37f8d789_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第七条（节选）　编制控制性详细规划时，应当书面征求城市管理主管部门的意见。
阶段义务
-/
def check_c13323a40263_7 : Clause := .duty "编制控制性详细规划时" "" "书面征求城市管理主管部门的意见"
theorem rule_c13323a40263_7 (f : Key → Fact) :
    evaluate check_c13323a40263_7 f = .opposed ↔ Opposed check_c13323a40263_7 f :=
  opposed_iff _ _
example : probes check_c13323a40263_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第五十二条（节选）　工程竣工后，应当恢复建成符合国家标准的城市功能性照明设施。
阶段义务
-/
def check_c13323a40263_52 : Clause := .duty "工程竣工后" "" "恢复建成符合国家标准的城市功能性照明设施"
theorem rule_c13323a40263_52 (f : Key → Fact) :
    evaluate check_c13323a40263_52 f = .opposed ↔ Opposed check_c13323a40263_52 f :=
  opposed_iff _ _
example : probes check_c13323a40263_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第七条（节选）　建筑工程开工前，建设单位应当向住房城乡建设主管部门申请领取建筑工程施工许可证。
阶段义务
-/
def check_9502480e74c6_7 : Clause := .duty "建筑工程开工前" "建设单位" "向住房城乡建设主管部门申请领取建筑工程施工许可证"
theorem rule_9502480e74c6_7 (f : Key → Fact) :
    evaluate check_9502480e74c6_7 f = .opposed ↔ Opposed check_9502480e74c6_7 f :=
  opposed_iff _ _
example : probes check_9502480e74c6_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第十二条（节选）　建筑工程项目进行方案设计或规划自然资源主管部门对方案设计进行审查时，应当在建筑的布局、体形、朝向、采光、通风和绿化等方面综合考虑能源利用和建筑节能的要求。
阶段义务
-/
def check_16d9b2888cc0_12 : Clause := .duty "建筑工程项目进行方案设计或规划自然资源主管部门对方案设计进行审查时" "" "在建筑的布局、体形、朝向、采光、通风和绿化等方面综合考虑能源利用和建筑节能的要求"
theorem rule_16d9b2888cc0_12 (f : Key → Fact) :
    evaluate check_16d9b2888cc0_12 f = .opposed ↔ Opposed check_16d9b2888cc0_12 f :=
  opposed_iff _ _
example : probes check_16d9b2888cc0_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第三十条（节选）　住房城乡建设主管部门或交通、水利等主管部门审批初步设计之前，应当征求相关部门的意见或组织有关专家进行技术评审。
阶段义务
-/
def check_5bd4a108cdc1_30 : Clause := .duty "住房城乡建设主管部门或交通、水利等主管部门审批初步设计之前" "" "征求相关部门的意见或组织有关专家进行技术评审"
theorem rule_5bd4a108cdc1_30 (f : Key → Fact) :
    evaluate check_5bd4a108cdc1_30 f = .opposed ↔ Opposed check_5bd4a108cdc1_30 f :=
  opposed_iff _ _
example : probes check_5bd4a108cdc1_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第四十六条（节选）　依法作出对单位处十万元以上、对个人处一万元以上罚款的行政处罚前，住房城乡建设主管部门或交通、水利等主管部门应当告知当事人有要求听证的权利。
阶段义务
-/
def check_5bd4a108cdc1_46 : Clause := .duty "依法作出对单位处十万元以上、对个人处一万元以上罚款的行政处罚前" "住房城乡建设主管部门或交通、水利等主管部门" "告知当事人有要求听证的权利"
theorem rule_5bd4a108cdc1_46 (f : Key → Fact) :
    evaluate check_5bd4a108cdc1_46 f = .opposed ↔ Opposed check_5bd4a108cdc1_46 f :=
  opposed_iff _ _
example : probes check_5bd4a108cdc1_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第十条（节选）　志愿者注册时，应当如实填报个人基本信息。
阶段义务
-/
def check_b0e86174e2ee_10 : Clause := .duty "志愿者注册时" "" "如实填报个人基本信息"
theorem rule_b0e86174e2ee_10 (f : Key → Fact) :
    evaluate check_b0e86174e2ee_10 f = .opposed ↔ Opposed check_b0e86174e2ee_10 f :=
  opposed_iff _ _
example : probes check_b0e86174e2ee_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第十六条（节选）　志愿服务组织招募志愿者时，应当公告志愿服务项目和志愿者的条件、数量、服务内容、保障和风险等信息。
阶段义务
-/
def check_b0e86174e2ee_16 : Clause := .duty "志愿服务组织招募志愿者时" "" "公告志愿服务项目和志愿者的条件、数量、服务内容、保障和风险等信息"
theorem rule_b0e86174e2ee_16 (f : Key → Fact) :
    evaluate check_b0e86174e2ee_16 f = .opposed ↔ Opposed check_b0e86174e2ee_16 f :=
  opposed_iff _ _
example : probes check_b0e86174e2ee_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第十一条（节选）　受助款物达到求助上限、求助目的已经实现或者受助情况发生变化不再需要救助时，求助人或者相关人员应当及时发布不再接受捐赠的信息。
阶段义务
-/
def check_ebebb7db639a_11 : Clause := .duty "受助款物达到求助上限、求助目的已经实现或者受助情况发生变化不再需要救助时" "求助人或者相关人员" "及时发布不再接受捐赠的信息"
theorem rule_ebebb7db639a_11 (f : Key → Fact) :
    evaluate check_ebebb7db639a_11 f = .opposed ↔ Opposed check_ebebb7db639a_11 f :=
  opposed_iff _ _
example : probes check_ebebb7db639a_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第二十一条（节选）　对跨区县（自治县）且适宜进行整体利用的旅游资源进行利用时，应当由市人民政府组织编制或者由区县（自治县）人民政府协商编制统一的旅游发展规划。
阶段义务
-/
def check_f9de6045d20c_21 : Clause := .duty "对跨区县（自治县）且适宜进行整体利用的旅游资源进行利用时" "" "由市人民政府组织编制或者由区县（自治县）人民政府协商编制统一的旅游发展规划"
theorem rule_f9de6045d20c_21 (f : Key → Fact) :
    evaluate check_f9de6045d20c_21 f = .opposed ↔ Opposed check_f9de6045d20c_21 f :=
  opposed_iff _ _
example : probes check_f9de6045d20c_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第四条（节选）　未经村民会议同意，任何组织或者个人不得罢免村民委员会成员。
批准或同意等前提
-/
def check_8932e57a0540_4 : Clause := .ban "未经村民会议同意" "任何组织或者个人" "罢免村民委员会成员"
theorem rule_8932e57a0540_4 (f : Key → Fact) :
    evaluate check_8932e57a0540_4 f = .opposed ↔ Opposed check_8932e57a0540_4 f :=
  opposed_iff _ _
example : probes check_8932e57a0540_4 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第四十条（节选）　村镇供水水价确定后，应当向社会公示。
阶段义务
-/
def check_c4c5ea623b58_40 : Clause := .duty "村镇供水水价确定后" "" "向社会公示"
theorem rule_c4c5ea623b58_40 (f : Key → Fact) :
    evaluate check_c4c5ea623b58_40 f = .opposed ↔ Opposed check_c4c5ea623b58_40 f :=
  opposed_iff _ _
example : probes check_c4c5ea623b58_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第十一条（节选）　镇总体规划在上报审批前，应当经镇人民代表大会审议。
阶段义务
-/
def check_1130839cb8ba_11 : Clause := .duty "镇总体规划在上报审批前" "" "经镇人民代表大会审议"
theorem rule_1130839cb8ba_11 (f : Key → Fact) :
    evaluate check_1130839cb8ba_11 f = .opposed ↔ Opposed check_1130839cb8ba_11 f :=
  opposed_iff _ _
example : probes check_1130839cb8ba_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第十四条（节选）　村用地布局规划和乡村建设规划上报审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_1130839cb8ba_14 : Clause := .duty "村用地布局规划和乡村建设规划上报审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_1130839cb8ba_14 (f : Key → Fact) :
    evaluate check_1130839cb8ba_14 f = .opposed ↔ Opposed check_1130839cb8ba_14 f :=
  opposed_iff _ _
example : probes check_1130839cb8ba_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第二十五条（节选）　村镇建设生产安全事故发生后，事故现场有关人员应当立即报告所在地人民政府。
阶段义务
-/
def check_1130839cb8ba_25 : Clause := .duty "村镇建设生产安全事故发生后" "事故现场有关人员" "立即报告所在地人民政府"
theorem rule_1130839cb8ba_25 (f : Key → Fact) :
    evaluate check_1130839cb8ba_25 f = .opposed ↔ Opposed check_1130839cb8ba_25 f :=
  opposed_iff _ _
example : probes check_1130839cb8ba_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第三十条（节选）　规划建设乡（镇）新区、农民新村和旧区改建时，应当同步规划建设相应的基础设施和公共服务设施。
阶段义务
-/
def check_1130839cb8ba_30 : Clause := .duty "规划建设乡（镇）新区、农民新村和旧区改建时" "" "同步规划建设相应的基础设施和公共服务设施"
theorem rule_1130839cb8ba_30 (f : Key → Fact) :
    evaluate check_1130839cb8ba_30 f = .opposed ↔ Opposed check_1130839cb8ba_30 f :=
  opposed_iff _ _
example : probes check_1130839cb8ba_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第十二条（节选）　地方标准制定过程中，应当按照便捷有效原则采取多种方式广泛征求利益相关方和社会公众意见。
阶段义务
-/
def check_3439c55e06f6_12 : Clause := .duty "地方标准制定过程中" "" "按照便捷有效原则采取多种方式广泛征求利益相关方和社会公众意见"
theorem rule_3439c55e06f6_12 (f : Key → Fact) :
    evaluate check_3439c55e06f6_12 f = .opposed ↔ Opposed check_3439c55e06f6_12 f :=
  opposed_iff _ _
example : probes check_3439c55e06f6_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第二十六条（节选）　通用机场建设项目法人在编制通用机场总体规划时，应当征求有关军事机关、主要驻场单位、通用机场所在地区县（自治县）人民政府的意见。
阶段义务
-/
def check_aeaff8dfa986_26 : Clause := .duty "通用机场建设项目法人在编制通用机场总体规划时" "" "征求有关军事机关、主要驻场单位、通用机场所在地区县（自治县）人民政府的意见"
theorem rule_aeaff8dfa986_26 (f : Key → Fact) :
    evaluate check_aeaff8dfa986_26 f = .opposed ↔ Opposed check_aeaff8dfa986_26 f :=
  opposed_iff _ _
example : probes check_aeaff8dfa986_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第二十八条（节选）　通用机场可行性研究报告或者核准报告编制完成后，通用机场建设项目法人应当向市投资主管部门申请批准或者核准。
阶段义务
-/
def check_aeaff8dfa986_28 : Clause := .duty "通用机场可行性研究报告或者核准报告编制完成后" "通用机场建设项目法人" "向市投资主管部门申请批准或者核准"
theorem rule_aeaff8dfa986_28 (f : Key → Fact) :
    evaluate check_aeaff8dfa986_28 f = .opposed ↔ Opposed check_aeaff8dfa986_28 f :=
  opposed_iff _ _
example : probes check_aeaff8dfa986_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第三十五条（节选）　城乡规划部门在审批民用机场净空保护区域内的建设项目时，应当书面征求民用航空管理部门的意见。
阶段义务
-/
def check_aeaff8dfa986_35 : Clause := .duty "城乡规划部门在审批民用机场净空保护区域内的建设项目时" "" "书面征求民用航空管理部门的意见"
theorem rule_aeaff8dfa986_35 (f : Key → Fact) :
    evaluate check_aeaff8dfa986_35 f = .opposed ↔ Opposed check_aeaff8dfa986_35 f :=
  opposed_iff _ _
example : probes check_aeaff8dfa986_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第十七条（节选）　各级气象台站监测到灾害性天气或者气象灾害可能发生时，应当立即报告有关气象主管机构。
阶段义务
-/
def check_655ed2704514_17 : Clause := .duty "各级气象台站监测到灾害性天气或者气象灾害可能发生时" "" "立即报告有关气象主管机构"
theorem rule_655ed2704514_17 (f : Key → Fact) :
    evaluate check_655ed2704514_17 f = .opposed ↔ Opposed check_655ed2704514_17 f :=
  opposed_iff _ _
example : probes check_655ed2704514_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第二十九条（节选）　扣押情形消除后，公安机关应当立即解除扣押。
阶段义务
-/
def check_52985f94780a_29 : Clause := .duty "扣押情形消除后" "公安机关" "立即解除扣押"
theorem rule_52985f94780a_29 (f : Key → Fact) :
    evaluate check_52985f94780a_29 f = .opposed ↔ Opposed check_52985f94780a_29 f :=
  opposed_iff _ _
example : probes check_52985f94780a_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第十六条（节选）　未经批准，不得中止水文监测。
批准或同意等前提
-/
def check_0a720ed8e961_16 : Clause := .ban "未经批准" "" "中止水文监测"
theorem rule_0a720ed8e961_16 (f : Key → Fact) :
    evaluate check_0a720ed8e961_16 f = .opposed ↔ Opposed check_0a720ed8e961_16 f :=
  opposed_iff _ _
example : probes check_0a720ed8e961_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第三十三条（节选）　在通航河道中或者桥上进行水文监测作业时，应当设置警示标志。
阶段义务
-/
def check_0a720ed8e961_33 : Clause := .duty "在通航河道中或者桥上进行水文监测作业时" "" "设置警示标志"
theorem rule_0a720ed8e961_33 (f : Key → Fact) :
    evaluate check_0a720ed8e961_33 f = .opposed ↔ Opposed check_0a720ed8e961_33 f :=
  opposed_iff _ _
example : probes check_0a720ed8e961_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第十条（节选）　有关部门在编制上述规划时，应当征求水行政主管部门的意见。
阶段义务
-/
def check_d67616795869_10 : Clause := .duty "有关部门在编制上述规划时" "" "征求水行政主管部门的意见"
theorem rule_d67616795869_10 (f : Key → Fact) :
    evaluate check_d67616795869_10 f = .opposed ↔ Opposed check_d67616795869_10 f :=
  opposed_iff _ _
example : probes check_d67616795869_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第二十七条（节选）　测绘人员进行测绘地理信息活动时，应当持有测绘作业证。
阶段义务
-/
def check_df27ece25c7e_27 : Clause := .duty "测绘人员进行测绘地理信息活动时" "" "持有测绘作业证"
theorem rule_df27ece25c7e_27 (f : Key → Fact) :
    evaluate check_df27ece25c7e_27 f = .opposed ↔ Opposed check_df27ece25c7e_27 f :=
  opposed_iff _ _
example : probes check_df27ece25c7e_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第二十七条（节选）　特殊建设工程竣工验收后，建设单位应当向住房城乡建设部门申请消防验收。
阶段义务
-/
def check_e044c29a15fc_27 : Clause := .duty "特殊建设工程竣工验收后" "建设单位" "向住房城乡建设部门申请消防验收"
theorem rule_e044c29a15fc_27 (f : Key → Fact) :
    evaluate check_e044c29a15fc_27 f = .opposed ↔ Opposed check_e044c29a15fc_27 f :=
  opposed_iff _ _
example : probes check_e044c29a15fc_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文节选
第十条（节选）　液化气储配站和瓶装供应站（点）建设工程竣工后，应当按照国家有关规定进行验收。
阶段义务
-/
def check_cd55c1200222_10 : Clause := .duty "液化气储配站和瓶装供应站（点）建设工程竣工后" "" "按照国家有关规定进行验收"
theorem rule_cd55c1200222_10 (f : Key → Fact) :
    evaluate check_cd55c1200222_10 f = .opposed ↔ Opposed check_cd55c1200222_10 f :=
  opposed_iff _ _
example : probes check_cd55c1200222_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文节选
第二十八条（节选）　有关行政执法人员依法进行监督检查时，应当出示执法证件。
阶段义务
-/
def check_cd55c1200222_28 : Clause := .duty "有关行政执法人员依法进行监督检查时" "" "出示执法证件"
theorem rule_cd55c1200222_28 (f : Key → Fact) :
    evaluate check_cd55c1200222_28 f = .opposed ↔ Opposed check_cd55c1200222_28 f :=
  opposed_iff _ _
example : probes check_cd55c1200222_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第十三条（节选）　未经批准，任何单位或个人不得生产烟草制品。
批准或同意等前提
-/
def check_a833291cc530_13 : Clause := .ban "未经批准" "任何单位或个人" "生产烟草制品"
theorem rule_a833291cc530_13 (f : Key → Fact) :
    evaluate check_a833291cc530_13 f = .opposed ↔ Opposed check_a833291cc530_13 f :=
  opposed_iff _ _
example : probes check_a833291cc530_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第十七条（节选）　未经国务院烟草专卖行政主管部门审查批准，任何单位或个人不得设立烟草专卖品集中交易市场。
批准或同意等前提
-/
def check_a833291cc530_17 : Clause := .ban "未经国务院烟草专卖行政主管部门审查批准" "任何单位或个人" "设立烟草专卖品集中交易市场"
theorem rule_a833291cc530_17 (f : Key → Fact) :
    evaluate check_a833291cc530_17 f = .opposed ↔ Opposed check_a833291cc530_17 f :=
  opposed_iff _ _
example : probes check_a833291cc530_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad1f12f4f01
原文节选
第十三条（节选）　未经许可，不得经营烟花爆竹。
批准或同意等前提
-/
def check_2ec2ddb23cfc_13 : Clause := .ban "未经许可" "" "经营烟花爆竹"
theorem rule_2ec2ddb23cfc_13 (f : Key → Fact) :
    evaluate check_2ec2ddb23cfc_13 f = .opposed ↔ Opposed check_2ec2ddb23cfc_13 f :=
  opposed_iff _ _
example : probes check_2ec2ddb23cfc_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad1f12f4f01
原文节选
第十五条（节选）　未经许可，不得运输。
批准或同意等前提
-/
def check_2ec2ddb23cfc_15 : Clause := .ban "未经许可" "" "运输"
theorem rule_2ec2ddb23cfc_15 (f : Key → Fact) :
    evaluate check_2ec2ddb23cfc_15 f = .opposed ↔ Opposed check_2ec2ddb23cfc_15 f :=
  opposed_iff _ _
example : probes check_2ec2ddb23cfc_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第十七条（节选）　城市房屋拆除前，建设单位必须按国家和市的相关标准进行灭杀老鼠、苍蝇、蚊子、蟑螂。
阶段义务
-/
def check_bd80839530a4_17 : Clause := .duty "城市房屋拆除前" "建设单位" "按国家和市的相关标准进行灭杀老鼠、苍蝇、蚊子、蟑螂"
theorem rule_bd80839530a4_17 (f : Key → Fact) :
    evaluate check_bd80839530a4_17 f = .opposed ↔ Opposed check_bd80839530a4_17 f :=
  opposed_iff _ _
example : probes check_bd80839530a4_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第二十三条（节选）　爱国卫生监督员在具体实施指导和监督时，应当主动出示证件。
阶段义务
-/
def check_bd80839530a4_23 : Clause := .duty "爱国卫生监督员在具体实施指导和监督时" "" "主动出示证件"
theorem rule_bd80839530a4_23 (f : Key → Fact) :
    evaluate check_bd80839530a4_23 f = .opposed ↔ Opposed check_bd80839530a4_23 f :=
  opposed_iff _ _
example : probes check_bd80839530a4_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第三十一条（节选）　三分之一以上委员要求召开时，应当及时组织召开。
阶段义务
-/
def check_53b44a05d5c7_31 : Clause := .duty "三分之一以上委员要求召开时" "" "及时组织召开"
theorem rule_53b44a05d5c7_31 (f : Key → Fact) :
    evaluate check_53b44a05d5c7_31 f = .opposed ↔ Opposed check_53b44a05d5c7_31 f :=
  opposed_iff _ _
example : probes check_53b44a05d5c7_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第五十一条（节选）　规划自然资源部门在规划许可、竣工验收过程中，应当对物业服务用房建筑面积、位置等进行审查验收。
阶段义务
-/
def check_53b44a05d5c7_51 : Clause := .duty "规划自然资源部门在规划许可、竣工验收过程中" "" "对物业服务用房建筑面积、位置等进行审查验收"
theorem rule_53b44a05d5c7_51 (f : Key → Fact) :
    evaluate check_53b44a05d5c7_51 f = .opposed ↔ Opposed check_53b44a05d5c7_51 f :=
  opposed_iff _ _
example : probes check_53b44a05d5c7_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第五十二条（节选）　前期物业服务合同签订后、房屋交付使用前，建设单位应当向物业服务企业和物业所在地的街道办事处、乡（镇）人民政府移交物业档案。
阶段义务
-/
def check_53b44a05d5c7_52 : Clause := .duty "前期物业服务合同签订后、房屋交付使用前" "建设单位" "向物业服务企业和物业所在地的街道办事处、乡（镇）人民政府移交物业档案"
theorem rule_53b44a05d5c7_52 (f : Key → Fact) :
    evaluate check_53b44a05d5c7_52 f = .opposed ↔ Opposed check_53b44a05d5c7_52 f :=
  opposed_iff _ _
example : probes check_53b44a05d5c7_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第七十六条（节选）　业主、物业使用人对物业进行装饰装修前，应当将装饰装修的时间、范围、方式等书面告知物业服务企业。
阶段义务
-/
def check_53b44a05d5c7_76 : Clause := .duty "业主、物业使用人对物业进行装饰装修前" "" "将装饰装修的时间、范围、方式等书面告知物业服务企业"
theorem rule_53b44a05d5c7_76 (f : Key → Fact) :
    evaluate check_53b44a05d5c7_76 f = .opposed ↔ Opposed check_53b44a05d5c7_76 f :=
  opposed_iff _ _
example : probes check_53b44a05d5c7_76 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第七十九条（节选）　物业专有部分出现危害或者可能危害公共安全、公共利益及他人合法权益的情形时，专有部分所有人应当及时修缮或者采取防范措施。
阶段义务
-/
def check_53b44a05d5c7_79 : Clause := .duty "物业专有部分出现危害或者可能危害公共安全、公共利益及他人合法权益的情形时" "专有部分所有人" "及时修缮或者采取防范措施"
theorem rule_53b44a05d5c7_79 (f : Key → Fact) :
    evaluate check_53b44a05d5c7_79 f = .opposed ↔ Opposed check_53b44a05d5c7_79 f :=
  opposed_iff _ _
example : probes check_53b44a05d5c7_79 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文节选
第三十七条（节选）　市、区县（自治县）卫生计生行政部门、血站、医疗机构接到投诉后，应当及时处理并向投诉人反馈处理情况。
阶段义务
-/
def check_fb96d22bf72a_37 : Clause := .duty "市、区县（自治县）卫生计生行政部门、血站、医疗机构接到投诉后" "" "及时处理并向投诉人反馈处理情况"
theorem rule_fb96d22bf72a_37 (f : Key → Fact) :
    evaluate check_fb96d22bf72a_37 f = .opposed ↔ Opposed check_fb96d22bf72a_37 f :=
  opposed_iff _ _
example : probes check_fb96d22bf72a_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第五十七条（节选）　土地使用权人在转产或者搬迁前，应当清除遗留的有毒、有害原料或者排放的有毒、有害物质。
阶段义务
-/
def check_35b3ceb95a12_57 : Clause := .duty "土地使用权人在转产或者搬迁前" "" "清除遗留的有毒、有害原料或者排放的有毒、有害物质"
theorem rule_35b3ceb95a12_57 (f : Key → Fact) :
    evaluate check_35b3ceb95a12_57 f = .opposed ↔ Opposed check_35b3ceb95a12_57 f :=
  opposed_iff _ _
example : probes check_35b3ceb95a12_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第八十六条（节选）　公安、交通、农业农村、商务、卫生健康、应急管理、海事、铁路等有关部门和单位在制定突发公共事件和安全事故应急预案时，应当纳入预防诱发生态环境污染事故和辐射事故相关内容。
阶段义务
-/
def check_35b3ceb95a12_86 : Clause := .duty "公安、交通、农业农村、商务、卫生健康、应急管理、海事、铁路等有关部门和单位在制定突发公共事件和安全事故应急预案时" "" "纳入预防诱发生态环境污染事故和辐射事故相关内容"
theorem rule_35b3ceb95a12_86 (f : Key → Fact) :
    evaluate check_35b3ceb95a12_86 f = .opposed ↔ Opposed check_35b3ceb95a12_86 f :=
  opposed_iff _ _
example : probes check_35b3ceb95a12_86 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第八十七条（节选）　在处置结束后，应当详细报告事件处置结果、危害与损失评估、潜在或者间接危害、处理后的遗留问题等。
阶段义务
-/
def check_35b3ceb95a12_87 : Clause := .duty "在处置结束后" "" "详细报告事件处置结果、危害与损失评估、潜在或者间接危害、处理后的遗留问题等"
theorem rule_35b3ceb95a12_87 (f : Key → Fact) :
    evaluate check_35b3ceb95a12_87 f = .opposed ↔ Opposed check_35b3ceb95a12_87 f :=
  opposed_iff _ _
example : probes check_35b3ceb95a12_87 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市生态文明宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b
原文节选
第三十二条（节选）　市、区县（自治县）人民政府每年向本级人民代表大会或者人民代表大会常务委员会报告生态文明建设情况或者报告生态环境状况和生态环境保护目标完成情况时，应当将生态文明宣传教育工作纳入报告内容。
阶段义务
-/
def check_37dd5b3ab33a_32 : Clause := .duty "市、区县（自治县）人民政府每年向本级人民代表大会或者人民代表大会常务委员会报告生态文明建设情况或者报告生态环境状况和生态环境保护目标完成情况时" "" "将生态文明宣传教育工作纳入报告内容"
theorem rule_37dd5b3ab33a_32 (f : Key → Fact) :
    evaluate check_37dd5b3ab33a_32 f = .opposed ↔ Opposed check_37dd5b3ab33a_32 f :=
  opposed_iff _ _
example : probes check_37dd5b3ab33a_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第十八条（节选）　未经批准，不得压覆重要矿产资源。
批准或同意等前提
-/
def check_6a8481b08d26_18 : Clause := .ban "未经批准" "" "压覆重要矿产资源"
theorem rule_6a8481b08d26_18 (f : Key → Fact) :
    evaluate check_6a8481b08d26_18 f = .opposed ↔ Opposed check_6a8481b08d26_18 f :=
  opposed_iff _ _
example : probes check_6a8481b08d26_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第四十二条（节选）　异议处理完毕后，公共信用服务机构应当立即取消异议标注。
阶段义务
-/
def check_380fb232551f_42 : Clause := .duty "异议处理完毕后" "公共信用服务机构" "立即取消异议标注"
theorem rule_380fb232551f_42 (f : Key → Fact) :
    evaluate check_380fb232551f_42 f = .opposed ↔ Opposed check_380fb232551f_42 f :=
  opposed_iff _ _
example : probes check_380fb232551f_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第四十五条（节选）　严重失信主体的信用修复后，应当移除其关联责任人的失信记录、终止共用相关失信信息。
阶段义务
-/
def check_380fb232551f_45 : Clause := .duty "严重失信主体的信用修复后" "" "移除其关联责任人的失信记录、终止共用相关失信信息"
theorem rule_380fb232551f_45 (f : Key → Fact) :
    evaluate check_380fb232551f_45 f = .opposed ↔ Opposed check_380fb232551f_45 f :=
  opposed_iff _ _
example : probes check_380fb232551f_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第五十五条（节选）　未经履行统一领导职责的人民政府批准，任何单位和个人不得进入划定的警戒区。
批准或同意等前提
-/
def check_423c1931157d_55 : Clause := .ban "未经履行统一领导职责的人民政府批准" "任何单位和个人" "进入划定的警戒区"
theorem rule_423c1931157d_55 (f : Key → Fact) :
    evaluate check_423c1931157d_55 f = .opposed ↔ Opposed check_423c1931157d_55 f :=
  opposed_iff _ _
example : probes check_423c1931157d_55 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第二十六条（节选）　自然灾害威胁消除后，区县（自治县）人民政府应当组织有关部门开展风险研判。
阶段义务
-/
def check_7204e72cd1df_26 : Clause := .duty "自然灾害威胁消除后" "区县（自治县）人民政府" "组织有关部门开展风险研判"
theorem rule_7204e72cd1df_26 (f : Key → Fact) :
    evaluate check_7204e72cd1df_26 f = .opposed ↔ Opposed check_7204e72cd1df_26 f :=
  opposed_iff _ _
example : probes check_7204e72cd1df_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第十九条（节选）　有关区县（自治县）人民政府、乡（镇）人民政府、街道办事处和航道机构、交通运输综合行政执法机构接到相关水情信息后，应当立即采取措施。
阶段义务
-/
def check_01b1d183b832_19 : Clause := .duty "有关区县（自治县）人民政府、乡（镇）人民政府、街道办事处和航道机构、交通运输综合行政执法机构接到相关水情信息后" "" "立即采取措施"
theorem rule_01b1d183b832_19 (f : Key → Fact) :
    evaluate check_01b1d183b832_19 f = .opposed ↔ Opposed check_01b1d183b832_19 f :=
  opposed_iff _ _
example : probes check_01b1d183b832_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第三十五条（节选）　市蚕种质量检验员依法执行公务时，应当出示蚕种质量检验员证。
阶段义务
-/
def check_bc4b0a915e8e_35 : Clause := .duty "市蚕种质量检验员依法执行公务时" "" "出示蚕种质量检验员证"
theorem rule_bc4b0a915e8e_35 (f : Key → Fact) :
    evaluate check_bc4b0a915e8e_35 f = .opposed ↔ Opposed check_bc4b0a915e8e_35 f :=
  opposed_iff _ _
example : probes check_bc4b0a915e8e_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875e49733c7
原文节选
第八条（节选）　新颁布的法律、法规在施行一年后，行政主管部门应当向本级人民政府法制工作机构和本系统上一级行政主管部门报告执行情况。
阶段义务
-/
def check_aef139b56dc8_8 : Clause := .duty "新颁布的法律、法规在施行一年后" "行政主管部门" "向本级人民政府法制工作机构和本系统上一级行政主管部门报告执行情况"
theorem rule_aef139b56dc8_8 (f : Key → Fact) :
    evaluate check_aef139b56dc8_8 f = .opposed ↔ Opposed check_aef139b56dc8_8 f :=
  opposed_iff _ _
example : probes check_aef139b56dc8_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文节选
第二十三条（节选）　规范性文件在提请集体讨论决定前，制定机关应当对规范性文件以及相关材料进行完备性审核。
阶段义务
-/
def check_4b078fa4f571_23 : Clause := .duty "规范性文件在提请集体讨论决定前" "制定机关" "对规范性文件以及相关材料进行完备性审核"
theorem rule_4b078fa4f571_23 (f : Key → Fact) :
    evaluate check_4b078fa4f571_23 f = .opposed ↔ Opposed check_4b078fa4f571_23 f :=
  opposed_iff _ _
example : probes check_4b078fa4f571_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第十六条（节选）　建设单位报送初步设计审查时，应当提交经专家论证的风险评估报告。
阶段义务
-/
def check_ffbbccced29c_16 : Clause := .duty "建设单位报送初步设计审查时" "" "提交经专家论证的风险评估报告"
theorem rule_ffbbccced29c_16 (f : Key → Fact) :
    evaluate check_ffbbccced29c_16 f = .opposed ↔ Opposed check_ffbbccced29c_16 f :=
  opposed_iff _ _
example : probes check_ffbbccced29c_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第二十八条（节选）　城市新建、改建、扩建的大（中）型公共建筑、商业街区、居住区等重大建设项目进行可行性论证时，应当进行道路交通影响评价。
阶段义务
-/
def check_01e10a361e8c_28 : Clause := .duty "城市新建、改建、扩建的大（中）型公共建筑、商业街区、居住区等重大建设项目进行可行性论证时" "" "进行道路交通影响评价"
theorem rule_01e10a361e8c_28 (f : Key → Fact) :
    evaluate check_01e10a361e8c_28 f = .opposed ↔ Opposed check_01e10a361e8c_28 f :=
  opposed_iff _ _
example : probes check_01e10a361e8c_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第四十条（节选）　机动车转弯、变更车道、超车、掉头、靠路边停车时，应当提前三十米开启转向灯。
阶段义务
-/
def check_01e10a361e8c_40 : Clause := .duty "机动车转弯、变更车道、超车、掉头、靠路边停车时" "" "提前三十米开启转向灯"
theorem rule_01e10a361e8c_40 (f : Key → Fact) :
    evaluate check_01e10a361e8c_40 f = .opposed ↔ Opposed check_01e10a361e8c_40 f :=
  opposed_iff _ _
example : probes check_01e10a361e8c_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第十二条（节选）　登记机构完成登记后，应当向捐献人颁发志愿捐献卡。
阶段义务
-/
def check_68808a260b78_12 : Clause := .duty "登记机构完成登记后" "" "向捐献人颁发志愿捐献卡"
theorem rule_68808a260b78_12 (f : Key → Fact) :
    evaluate check_68808a260b78_12 f = .opposed ↔ Opposed check_68808a260b78_12 f :=
  opposed_iff _ _
example : probes check_68808a260b78_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第十四条（节选）　生前明确表示不同意捐献遗体或者人体器官的自然人死亡后，任何组织或者个人不得捐献其遗体或者人体器官。
阶段禁止
-/
def check_68808a260b78_14 : Clause := .ban "生前明确表示不同意捐献遗体或者人体器官的自然人死亡后" "任何组织或者个人" "捐献其遗体或者人体器官"
theorem rule_68808a260b78_14 (f : Key → Fact) :
    evaluate check_68808a260b78_14 f = .opposed ↔ Opposed check_68808a260b78_14 f :=
  opposed_iff _ _
example : probes check_68808a260b78_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第三十条（节选）　人体器官获取组织获取人体器官时，应当有两名以上人体器官捐献协调员在场见证。
阶段义务
-/
def check_68808a260b78_30 : Clause := .duty "人体器官获取组织获取人体器官时" "" "有两名以上人体器官捐献协调员在场见证"
theorem rule_68808a260b78_30 (f : Key → Fact) :
    evaluate check_68808a260b78_30 f = .opposed ↔ Opposed check_68808a260b78_30 f :=
  opposed_iff _ _
example : probes check_68808a260b78_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第四十五条（节选）　经营快递业务的企业寄递快件的专用车辆经邮政管理部门核定后，应当喷涂企业统一标志。
阶段义务
-/
def check_579a902cfc87_45 : Clause := .duty "经营快递业务的企业寄递快件的专用车辆经邮政管理部门核定后" "" "喷涂企业统一标志"
theorem rule_579a902cfc87_45 (f : Key → Fact) :
    evaluate check_579a902cfc87_45 f = .opposed ↔ Opposed check_579a902cfc87_45 f :=
  opposed_iff _ _
example : probes check_579a902cfc87_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文节选
第十六条（节选）　在合法猎捕活动中，应当采取措施避免误捕、误伤野生动物或者破坏其生存环境。
阶段义务
-/
def check_697194218e5e_16 : Clause := .duty "在合法猎捕活动中" "" "采取措施避免误捕、误伤野生动物或者破坏其生存环境"
theorem rule_697194218e5e_16 (f : Key → Fact) :
    evaluate check_697194218e5e_16 f = .opposed ↔ Opposed check_697194218e5e_16 f :=
  opposed_iff _ _
example : probes check_697194218e5e_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第二十二条（节选）　情况特殊时，市人民政府防汛抗旱指挥机构应当决定提前进入汛期或者延长汛期。
阶段义务
-/
def check_fc6ab9ce9327_22 : Clause := .duty "情况特殊时" "市人民政府防汛抗旱指挥机构" "决定提前进入汛期或者延长汛期"
theorem rule_fc6ab9ce9327_22 (f : Key → Fact) :
    evaluate check_fc6ab9ce9327_22 f = .opposed ↔ Opposed check_fc6ab9ce9327_22 f :=
  opposed_iff _ _
example : probes check_fc6ab9ce9327_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第三十七条（节选）　洪旱灾害发生后，当地人民政府应当及时协调相关保险公司依法做好理赔工作。
阶段义务
-/
def check_fc6ab9ce9327_37 : Clause := .duty "洪旱灾害发生后" "当地人民政府" "及时协调相关保险公司依法做好理赔工作"
theorem rule_fc6ab9ce9327_37 (f : Key → Fact) :
    evaluate check_fc6ab9ce9327_37 f = .opposed ↔ Opposed check_fc6ab9ce9327_37 f :=
  opposed_iff _ _
example : probes check_fc6ab9ce9327_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文节选
第十四条（节选）　地震监测台网正式运行后，不得擅自中止或者终止运行。
阶段禁止
-/
def check_552d0ab6a9d8_14 : Clause := .ban "地震监测台网正式运行后" "" "擅自中止或者终止运行"
theorem rule_552d0ab6a9d8_14 (f : Key → Fact) :
    evaluate check_552d0ab6a9d8_14 f = .opposed ↔ Opposed check_552d0ab6a9d8_14 f :=
  opposed_iff _ _
example : probes check_552d0ab6a9d8_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第五十一条（节选）　在授予用人单位或者经营者荣誉称号、评定用人单位信用等级时，应当将用人单位是否建立集体协商制度、履行集体合同的情况作为重要依据。
阶段义务
-/
def check_eb6d09f35f2d_51 : Clause := .duty "在授予用人单位或者经营者荣誉称号、评定用人单位信用等级时" "" "将用人单位是否建立集体协商制度、履行集体合同的情况作为重要依据"
theorem rule_eb6d09f35f2d_51 (f : Key → Fact) :
    evaluate check_eb6d09f35f2d_51 f = .opposed ↔ Opposed check_eb6d09f35f2d_51 f :=
  opposed_iff _ _
example : probes check_eb6d09f35f2d_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第八条（节选）　市、区县（自治县）政府在出台财税政策后，应当及时报送本级人大常委会备案。
阶段义务
-/
def check_cba3fcc5f6a4_8 : Clause := .duty "市、区县（自治县）政府在出台财税政策后" "" "及时报送本级人大常委会备案"
theorem rule_cba3fcc5f6a4_8 (f : Key → Fact) :
    evaluate check_cba3fcc5f6a4_8 f = .opposed ↔ Opposed check_cba3fcc5f6a4_8 f :=
  opposed_iff _ _
example : probes check_cba3fcc5f6a4_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第十九条（节选）　本级预算草案表决前，应当先对修正案草案进行表决。
阶段义务
-/
def check_cba3fcc5f6a4_19 : Clause := .duty "本级预算草案表决前" "" "先对修正案草案进行表决"
theorem rule_cba3fcc5f6a4_19 (f : Key → Fact) :
    evaluate check_cba3fcc5f6a4_19 f = .opposed ↔ Opposed check_cba3fcc5f6a4_19 f :=
  opposed_iff _ _
example : probes check_cba3fcc5f6a4_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第三十条（节选）　预算调整方案表决前，应当先对修正案草案进行表决。
阶段义务
-/
def check_cba3fcc5f6a4_30 : Clause := .duty "预算调整方案表决前" "" "先对修正案草案进行表决"
theorem rule_cba3fcc5f6a4_30 (f : Key → Fact) :
    evaluate check_cba3fcc5f6a4_30 f = .opposed ↔ Opposed check_cba3fcc5f6a4_30 f :=
  opposed_iff _ _
example : probes check_cba3fcc5f6a4_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第二十条（节选）　食品小作坊在销售食品前，应当查验食品安全状况。
阶段义务
-/
def check_979be1d2888f_20 : Clause := .duty "食品小作坊在销售食品前" "" "查验食品安全状况"
theorem rule_979be1d2888f_20 (f : Key → Fact) :
    evaluate check_979be1d2888f_20 f = .opposed ↔ Opposed check_979be1d2888f_20 f :=
  opposed_iff _ _
example : probes check_979be1d2888f_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市高等级公路管线工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878272635ff
原文节选
第九条（节选）　安排列入高等级公路同步建设的管线工程项目经审批后，任何单位和个人不得随意更改。
阶段禁止
-/
def check_6a3a61f06dc8_9 : Clause := .ban "安排列入高等级公路同步建设的管线工程项目经审批后" "任何单位和个人" "随意更改"
theorem rule_6a3a61f06dc8_9 (f : Key → Fact) :
    evaluate check_6a3a61f06dc8_9 f = .opposed ↔ Opposed check_6a3a61f06dc8_9 f :=
  opposed_iff _ _
example : probes check_6a3a61f06dc8_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
