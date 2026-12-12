import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第二十条（节选）　公用企事业服务单位不得将工程规划审批和施工审批作为办理供水、供电、供气、排水、热力、通信的前置条件，不得设置与技术规范无关的前置条件。
两项禁止
-/
def check_ee3cb8939a94_20 : Branch := ⟨.bb, "", "公用企事业服务单位", "将工程规划审批和施工审批作为办理供水、供电、供气、排水、热力、通信的前置条件", "设置与技术规范无关的前置条件"⟩
theorem rule_ee3cb8939a94_20 (e) :
    evaluate check_ee3cb8939a94_20 e = .opposed ↔ Violated check_ee3cb8939a94_20 e :=
  conflict_iff _ _
example : tests check_ee3cb8939a94_20 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第二十一条（节选）　因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法对市场主体因此受到的损失予以补偿。
条件下的两项义务
-/
def check_ee3cb8939a94_21 : Branch := ⟨.dd, "因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "依法对市场主体因此受到的损失予以补偿"⟩
theorem rule_ee3cb8939a94_21 (e) :
    evaluate check_ee3cb8939a94_21 e = .opposed ↔ Violated check_ee3cb8939a94_21 e :=
  conflict_iff _ _
example : tests check_ee3cb8939a94_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第二十二条（节选）　工业和信息化、财政、住房和城乡建设等有关部门、公共资源交易服务机构应当推广以金融机构保函、保证保险等替代现金缴纳涉企保证金，不得限制市场主体依照规定自主选择缴纳涉企保证金方式。
义务与禁止
-/
def check_ee3cb8939a94_22 : Branch := ⟨.db, "", "工业和信息化、财政、住房和城乡建设等有关部门、公共资源交易服务机构", "推广以金融机构保函、保证保险等替代现金缴纳涉企保证金", "限制市场主体依照规定自主选择缴纳涉企保证金方式"⟩
theorem rule_ee3cb8939a94_22 (e) :
    evaluate check_ee3cb8939a94_22 e = .opposed ↔ Violated check_ee3cb8939a94_22 e :=
  conflict_iff _ _
example : tests check_ee3cb8939a94_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第四十二条（节选）　司法机关在办理涉企案件时，应当严格区分经济犯罪与民商事纠纷界限，不得将民商事纠纷作为经济犯罪处理。
条件下的义务与禁止
-/
def check_ee3cb8939a94_42 : Branch := ⟨.db, "司法机关在办理涉企案件时", "", "严格区分经济犯罪与民商事纠纷界限", "将民商事纠纷作为经济犯罪处理"⟩
theorem rule_ee3cb8939a94_42 (e) :
    evaluate check_ee3cb8939a94_42 e = .opposed ↔ Violated check_ee3cb8939a94_42 e :=
  conflict_iff _ _
example : tests check_ee3cb8939a94_42 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第五十五条（节选）　任何单位和个人不得捏造虚假信息或者歪曲事实进行不实报道，不得利用新闻报道向市场主体索取财物或者牟取其他利益。
两项禁止
-/
def check_ee3cb8939a94_55 : Branch := ⟨.bb, "", "任何单位和个人", "捏造虚假信息或者歪曲事实进行不实报道", "利用新闻报道向市场主体索取财物或者牟取其他利益"⟩
theorem rule_ee3cb8939a94_55 (e) :
    evaluate check_ee3cb8939a94_55 e = .opposed ↔ Violated check_ee3cb8939a94_55 e :=
  conflict_iff _ _
example : tests check_ee3cb8939a94_55 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第十八条（节选）　任何单位和个人不得擅自改变养老服务设施建设用地用途或者养老服务设施用途，不得侵占、损害或者擅自拆除养老服务设施。
两项禁止
-/
def check_fa42ff21b7f9_18 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变养老服务设施建设用地用途或者养老服务设施用途", "侵占、损害或者擅自拆除养老服务设施"⟩
theorem rule_fa42ff21b7f9_18 (e) :
    evaluate check_fa42ff21b7f9_18 e = .opposed ↔ Violated check_fa42ff21b7f9_18 e :=
  conflict_iff _ _
example : tests check_fa42ff21b7f9_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第二十三条（节选）　老年人决定通过诉讼解决的，法律援助机构应当按照规定及时提供法律援助。
分句条件义务
-/
def check_fa42ff21b7f9_23 : Branch := ⟨.d, "老年人决定通过诉讼解决的", "法律援助机构", "按照规定及时提供法律援助", ""⟩
theorem rule_fa42ff21b7f9_23 (e) :
    evaluate check_fa42ff21b7f9_23 e = .opposed ↔ Violated check_fa42ff21b7f9_23 e :=
  conflict_iff _ _
example : tests check_fa42ff21b7f9_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第四十二条（节选）　医疗机构设立养老服务机构的，应当依法办理登记手续，并向民政行政主管部门备案。
条件下的两项义务
-/
def check_fa42ff21b7f9_42 : Branch := ⟨.dd, "医疗机构设立养老服务机构的", "", "依法办理登记手续", "向民政行政主管部门备案"⟩
theorem rule_fa42ff21b7f9_42 (e) :
    evaluate check_fa42ff21b7f9_42 e = .opposed ↔ Violated check_fa42ff21b7f9_42 e :=
  conflict_iff _ _
example : tests check_fa42ff21b7f9_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第十五条（节选）　提出立法计划项目建议的，应当报送项目建议书和地方性法规建议稿。
分句条件义务
-/
def check_f3d48d5c2350_15 : Branch := ⟨.d, "提出立法计划项目建议的", "", "报送项目建议书和地方性法规建议稿", ""⟩
theorem rule_f3d48d5c2350_15 (e) :
    evaluate check_f3d48d5c2350_15 e = .opposed ↔ Violated check_f3d48d5c2350_15 e :=
  conflict_iff _ _
example : tests check_f3d48d5c2350_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第五十一条（节选）　涉及老年人、妇女、未成年人和残疾人等法律特殊保护群体权益的，应当专门听取有关群体和组织的意见。
分句条件义务
-/
def check_f3d48d5c2350_51 : Branch := ⟨.d, "涉及老年人、妇女、未成年人和残疾人等法律特殊保护群体权益的", "", "专门听取有关群体和组织的意见", ""⟩
theorem rule_f3d48d5c2350_51 (e) :
    evaluate check_f3d48d5c2350_51 e = .opposed ↔ Violated check_f3d48d5c2350_51 e :=
  conflict_iff _ _
example : tests check_f3d48d5c2350_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第十五条（节选）　出现污迹、锈蚀、破损的，应当及时修复或者更换。
分句条件义务
-/
def check_0159163edfa0_15 : Branch := ⟨.d, "出现污迹、锈蚀、破损的", "", "及时修复或者更换", ""⟩
theorem rule_0159163edfa0_15 (e) :
    evaluate check_0159163edfa0_15 e = .opposed ↔ Violated check_0159163edfa0_15 e :=
  conflict_iff _ _
example : tests check_0159163edfa0_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第二十三条（节选）　任何单位和个人不得擅自占用道路、公共广场、人行过街桥、人行地下通道等公共场地摆摊设点，不得擅自占用道路在货运车辆上兜售物品。
两项禁止
-/
def check_0159163edfa0_23 : Branch := ⟨.bb, "", "任何单位和个人", "擅自占用道路、公共广场、人行过街桥、人行地下通道等公共场地摆摊设点", "擅自占用道路在货运车辆上兜售物品"⟩
theorem rule_0159163edfa0_23 (e) :
    evaluate check_0159163edfa0_23 e = .opposed ↔ Violated check_0159163edfa0_23 e :=
  conflict_iff _ _
example : tests check_0159163edfa0_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第二十四条（节选）　属于违法行为的，应当及时告知有关行政执法部门。
分句条件义务
-/
def check_f27d0c44ca15_24 : Branch := ⟨.d, "属于违法行为的", "", "及时告知有关行政执法部门", ""⟩
theorem rule_f27d0c44ca15_24 (e) :
    evaluate check_f27d0c44ca15_24 e = .opposed ↔ Violated check_f27d0c44ca15_24 e :=
  conflict_iff _ _
example : tests check_f27d0c44ca15_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第三十九条（节选）　未取得质量标准等级的，不得使用质量等级标识进行经营活动，不得使用与质量等级标识相似的文字、符号进行虚假宣传。
条件下的两项禁止
-/
def check_1f5b34e1be37_39 : Branch := ⟨.bb, "未取得质量标准等级的", "", "使用质量等级标识进行经营活动", "使用与质量等级标识相似的文字、符号进行虚假宣传"⟩
theorem rule_1f5b34e1be37_39 (e) :
    evaluate check_1f5b34e1be37_39 e = .opposed ↔ Violated check_1f5b34e1be37_39 e :=
  conflict_iff _ _
example : tests check_1f5b34e1be37_39 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第三十三条（节选）　残疾人携带辅助器具以及盲人携带导盲犬出入公共场所、搭乘公共交通工具的，管理者、经营者应当给予便利，不得对辅助器具和导盲犬收费。
条件下的义务与禁止
-/
def check_7040f54ed273_33 : Branch := ⟨.db, "残疾人携带辅助器具以及盲人携带导盲犬出入公共场所、搭乘公共交通工具的", "管理者、经营者", "给予便利", "对辅助器具和导盲犬收费"⟩
theorem rule_7040f54ed273_33 (e) :
    evaluate check_7040f54ed273_33 e = .opposed ↔ Violated check_7040f54ed273_33 e :=
  conflict_iff _ _
example : tests check_7040f54ed273_33 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第二十二条（节选）　超出职责范围的，应当及时向本级总河长和上一级河长报告。
分句条件义务
-/
def check_57a5cf561ff8_22 : Branch := ⟨.d, "超出职责范围的", "", "及时向本级总河长和上一级河长报告", ""⟩
theorem rule_57a5cf561ff8_22 (e) :
    evaluate check_57a5cf561ff8_22 e = .opposed ↔ Violated check_57a5cf561ff8_22 e :=
  conflict_iff _ _
example : tests check_57a5cf561ff8_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文节选
第十一条（节选）　海岛及其周边海域生态环境已经受损的，应当包括生态修复的主要措施。
分句条件义务
-/
def check_6cff3ba4926c_11 : Branch := ⟨.d, "海岛及其周边海域生态环境已经受损的", "", "包括生态修复的主要措施", ""⟩
theorem rule_6cff3ba4926c_11 (e) :
    evaluate check_6cff3ba4926c_11 e = .opposed ↔ Violated check_6cff3ba4926c_11 e :=
  conflict_iff _ _
example : tests check_6cff3ba4926c_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第二十一条（节选）　既有建筑未设置消防车通道、消防车登高操作场地标识的，建筑物所有人或者物业服务企业应当按照相关规定进行设置，并确保其完好有效。
条件下的两项义务
-/
def check_e341f0e8bb79_21 : Branch := ⟨.dd, "既有建筑未设置消防车通道、消防车登高操作场地标识的", "建筑物所有人或者物业服务企业", "按照相关规定进行设置", "确保其完好有效"⟩
theorem rule_e341f0e8bb79_21 (e) :
    evaluate check_e341f0e8bb79_21 e = .opposed ↔ Violated check_e341f0e8bb79_21 e :=
  conflict_iff _ _
example : tests check_e341f0e8bb79_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第二十六条（节选）　任何单位和个人不得在疏散通道、安全出口、楼梯间、消防车通道及其两侧等影响通行的区域停放电动自行车，不得违反用电安全要求为电动自行车充电。
两项禁止
-/
def check_e341f0e8bb79_26 : Branch := ⟨.bb, "", "任何单位和个人", "在疏散通道、安全出口、楼梯间、消防车通道及其两侧等影响通行的区域停放电动自行车", "违反用电安全要求为电动自行车充电"⟩
theorem rule_e341f0e8bb79_26 (e) :
    evaluate check_e341f0e8bb79_26 e = .opposed ↔ Violated check_e341f0e8bb79_26 e :=
  conflict_iff _ _
example : tests check_e341f0e8bb79_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第十七条（节选）　任何单位和个人不得破坏、涂改或者擅自移动滨海湿地保护标志，不得破坏滨海湿地监测设施、设备。
两项禁止
-/
def check_d34e704fd617_17 : Branch := ⟨.bb, "", "任何单位和个人", "破坏、涂改或者擅自移动滨海湿地保护标志", "破坏滨海湿地监测设施、设备"⟩
theorem rule_d34e704fd617_17 (e) :
    evaluate check_d34e704fd617_17 e = .opposed ↔ Violated check_d34e704fd617_17 e :=
  conflict_iff _ _
example : tests check_d34e704fd617_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第二十四条（节选）　在列入名录的滨海湿地内从事生态旅游、科普教育、生产经营等活动的，应当符合滨海湿地保护规划，不得超出滨海湿地承载能力、改变滨海湿地生态系统基本功能或者破坏野生生物生存环境。
条件下的义务与禁止
-/
def check_d34e704fd617_24 : Branch := ⟨.db, "在列入名录的滨海湿地内从事生态旅游、科普教育、生产经营等活动的", "", "符合滨海湿地保护规划", "超出滨海湿地承载能力、改变滨海湿地生态系统基本功能或者破坏野生生物生存环境"⟩
theorem rule_d34e704fd617_24 (e) :
    evaluate check_d34e704fd617_24 e = .opposed ↔ Violated check_d34e704fd617_24 e :=
  conflict_iff _ _
example : tests check_d34e704fd617_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文节选
第二十二条（节选）　血站在采集血液前，应当按照国家有关规定对献血者履行告知义务，免费进行必要的健康检查；
分句条件义务
-/
def check_2a7c3c549887_22 : Branch := ⟨.d, "血站在采集血液前", "", "按照国家有关规定对献血者履行告知义务，免费进行必要的健康检查", ""⟩
theorem rule_2a7c3c549887_22 (e) :
    evaluate check_2a7c3c549887_22 e = .opposed ↔ Violated check_2a7c3c549887_22 e :=
  conflict_iff _ _
example : tests check_2a7c3c549887_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第十三条（节选）　城市住宅区、农村居住区未按照标准和规范建设生活垃圾分类收集设施的，应当逐步完成补建；
分句条件义务
-/
def check_27144837d422_13 : Branch := ⟨.d, "城市住宅区、农村居住区未按照标准和规范建设生活垃圾分类收集设施的", "", "逐步完成补建", ""⟩
theorem rule_27144837d422_13 (e) :
    evaluate check_27144837d422_13 e = .opposed ↔ Violated check_27144837d422_13 e :=
  conflict_iff _ _
example : tests check_27144837d422_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第三十七条（节选）　社会监督员发现生活垃圾分类工作存在问题向市、县（区）有关主管部门反映的，有关主管部门应当及时处理，并反馈处理情况。
条件下的两项义务
-/
def check_27144837d422_37 : Branch := ⟨.dd, "社会监督员发现生活垃圾分类工作存在问题向市、县（区）有关主管部门反映的", "有关主管部门", "及时处理", "反馈处理情况"⟩
theorem rule_27144837d422_37 (e) :
    evaluate check_27144837d422_37 e = .opposed ↔ Violated check_27144837d422_37 e :=
  conflict_iff _ _
example : tests check_27144837d422_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文节选
第八条（节选）　业主交纳的电梯费用中包含保险费用的，物业服务企业应当投保电梯安全责任保险，并公示相关信息。
条件下的两项义务
-/
def check_27f5de6fba15_8 : Branch := ⟨.dd, "业主交纳的电梯费用中包含保险费用的", "物业服务企业", "投保电梯安全责任保险", "公示相关信息"⟩
theorem rule_27f5de6fba15_8 (e) :
    evaluate check_27f5de6fba15_8 e = .opposed ↔ Violated check_27f5de6fba15_8 e :=
  conflict_iff _ _
example : tests check_27f5de6fba15_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第二十四条（节选）　向用户提供人工智能生成内容的，应当按照国家和省有关规定作出标识，提示相关内容由人工智能生成。
分句条件义务
-/
def check_6a915530506b_24 : Branch := ⟨.d, "向用户提供人工智能生成内容的", "", "按照国家和省有关规定作出标识，提示相关内容由人工智能生成", ""⟩
theorem rule_6a915530506b_24 (e) :
    evaluate check_6a915530506b_24 e = .opposed ↔ Violated check_6a915530506b_24 e :=
  conflict_iff _ _
example : tests check_6a915530506b_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第二十六条（节选）　发现涉嫌侵犯知识产权行为的，应当及时采取制止措施，并向市场监督管理（知识产权）部门报告。
条件下的两项义务
-/
def check_6a915530506b_26 : Branch := ⟨.dd, "发现涉嫌侵犯知识产权行为的", "", "及时采取制止措施", "向市场监督管理（知识产权）部门报告"⟩
theorem rule_6a915530506b_26 (e) :
    evaluate check_6a915530506b_26 e = .opposed ↔ Violated check_6a915530506b_26 e :=
  conflict_iff _ _
example : tests check_6a915530506b_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
