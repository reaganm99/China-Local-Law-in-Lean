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

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第十八条（节选）　申请人书面承诺按照规定期限补交容缺的申请材料的，应当当场作出行政许可决定。
分句条件义务
-/
def check_908c937e56f6_18 : Branch := ⟨.d, "申请人书面承诺按照规定期限补交容缺的申请材料的", "", "当场作出行政许可决定", ""⟩
theorem rule_908c937e56f6_18 (e) :
    evaluate check_908c937e56f6_18 e = .opposed ↔ Violated check_908c937e56f6_18 e :=
  conflict_iff _ _
example : tests check_908c937e56f6_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第十条（节选）　确定为民生实事项目的，应当按照规定组织实施和监督落实。
分句条件义务
-/
def check_d8a1775960fc_10 : Branch := ⟨.d, "确定为民生实事项目的", "", "按照规定组织实施和监督落实", ""⟩
theorem rule_d8a1775960fc_10 (e) :
    evaluate check_d8a1775960fc_10 e = .opposed ↔ Violated check_d8a1775960fc_10 e :=
  conflict_iff _ _
example : tests check_d8a1775960fc_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第三十三条（节选）　发现假冒专利或者专利侵权行为的，应当及时采取措施予以制止。
分句条件义务
-/
def check_22d3c53fcb99_33 : Branch := ⟨.d, "发现假冒专利或者专利侵权行为的", "", "及时采取措施予以制止", ""⟩
theorem rule_22d3c53fcb99_33 (e) :
    evaluate check_22d3c53fcb99_33 e = .opposed ↔ Violated check_22d3c53fcb99_33 e :=
  conflict_iff _ _
example : tests check_22d3c53fcb99_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第三十五条（节选）　对不能提供有效证明的，不得允许其以专利产品、专利技术的名义参展。
分句条件禁止
-/
def check_22d3c53fcb99_35 : Branch := ⟨.b, "对不能提供有效证明的", "", "允许其以专利产品、专利技术的名义参展", ""⟩
theorem rule_22d3c53fcb99_35 (e) :
    evaluate check_22d3c53fcb99_35 e = .opposed ↔ Violated check_22d3c53fcb99_35 e :=
  conflict_iff _ _
example : tests check_22d3c53fcb99_35 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文节选
第十条（节选）　学校不得举行或者变相举行与入学相关的考试、测试，不得将各种竞赛成绩、奖励和各类考级证书作为入学的条件和依据。
两项禁止
-/
def check_741d521c1464_10 : Branch := ⟨.bb, "", "学校", "举行或者变相举行与入学相关的考试、测试", "将各种竞赛成绩、奖励和各类考级证书作为入学的条件和依据"⟩
theorem rule_741d521c1464_10 (e) :
    evaluate check_741d521c1464_10 e = .opposed ↔ Violated check_741d521c1464_10 e :=
  conflict_iff _ _
example : tests check_741d521c1464_10 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文节选
第十五条（节选）　自行实施义务教育的，应当报送办学规模、办学条件、师资和经费保障、课程设置以及教学计划等，并经县级人民政府教育主管部门批准。
条件下的两项义务
-/
def check_741d521c1464_15 : Branch := ⟨.dd, "自行实施义务教育的", "", "报送办学规模、办学条件、师资和经费保障、课程设置以及教学计划等", "经县级人民政府教育主管部门批准"⟩
theorem rule_741d521c1464_15 (e) :
    evaluate check_741d521c1464_15 e = .opposed ↔ Violated check_741d521c1464_15 e :=
  conflict_iff _ _
example : tests check_741d521c1464_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文节选
第三十二条（节选）　经培训仍不能胜任教育教学工作的，应当调离教师岗位。
分句条件义务
-/
def check_741d521c1464_32 : Branch := ⟨.d, "经培训仍不能胜任教育教学工作的", "", "调离教师岗位", ""⟩
theorem rule_741d521c1464_32 (e) :
    evaluate check_741d521c1464_32 e = .opposed ↔ Violated check_741d521c1464_32 e :=
  conflict_iff _ _
example : tests check_741d521c1464_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文节选
第四十三条（节选）　任何单位和个人不得侵占、截留、挪用义务教育经费，不得向学校非法收取或者摊派费用。
两项禁止
-/
def check_741d521c1464_43 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、截留、挪用义务教育经费", "向学校非法收取或者摊派费用"⟩
theorem rule_741d521c1464_43 (e) :
    evaluate check_741d521c1464_43 e = .opposed ↔ Violated check_741d521c1464_43 e :=
  conflict_iff _ _
example : tests check_741d521c1464_43 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第七条（节选）　登记内容发生变化的，应当及时办理变更登记。
分句条件义务
-/
def check_a0174035763a_7 : Branch := ⟨.d, "登记内容发生变化的", "", "及时办理变更登记", ""⟩
theorem rule_a0174035763a_7 (e) :
    evaluate check_a0174035763a_7 e = .opposed ↔ Violated check_a0174035763a_7 e :=
  conflict_iff _ _
example : tests check_a0174035763a_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第十三条（节选）　任何单位和个人不得任意压缩国家和省规定的工程勘察、设计周期，不得任意压缩初步设计批复确定或者合同约定的工期。
两项禁止
-/
def check_a0174035763a_13 : Branch := ⟨.bb, "", "任何单位和个人", "任意压缩国家和省规定的工程勘察、设计周期", "任意压缩初步设计批复确定或者合同约定的工期"⟩
theorem rule_a0174035763a_13 (e) :
    evaluate check_a0174035763a_13 e = .opposed ↔ Violated check_a0174035763a_13 e :=
  conflict_iff _ _
example : tests check_a0174035763a_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第十九条（节选）　采用新材料、新工艺、新技术、新设备和特殊结构以及应用专利技术的，应当在设计文件中注明；
分句条件义务
-/
def check_a0174035763a_19 : Branch := ⟨.d, "采用新材料、新工艺、新技术、新设备和特殊结构以及应用专利技术的", "", "在设计文件中注明", ""⟩
theorem rule_a0174035763a_19 (e) :
    evaluate check_a0174035763a_19 e = .opposed ↔ Violated check_a0174035763a_19 e :=
  conflict_iff _ _
example : tests check_a0174035763a_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第三十一条（节选）　对实名举报和投诉的，应当及时答复；
分句条件义务
-/
def check_a0174035763a_31 : Branch := ⟨.d, "对实名举报和投诉的", "", "及时答复", ""⟩
theorem rule_a0174035763a_31 (e) :
    evaluate check_a0174035763a_31 e = .opposed ↔ Violated check_a0174035763a_31 e :=
  conflict_iff _ _
example : tests check_a0174035763a_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第十五条（节选）　产品已经售出的，应当采取修理、更换、退货等有效措施消除该缺陷。
分句条件义务
-/
def check_1987789056d3_15 : Branch := ⟨.d, "产品已经售出的", "", "采取修理、更换、退货等有效措施消除该缺陷", ""⟩
theorem rule_1987789056d3_15 (e) :
    evaluate check_1987789056d3_15 e = .opposed ↔ Violated check_1987789056d3_15 e :=
  conflict_iff _ _
example : tests check_1987789056d3_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第二十三条（节选）　查封、扣押期限届满或者经调查核实没有违法行为的，采取查封、扣押措施的机关应当及时解除查封、扣押，并通知当事人在规定的期限内认领。
条件下的两项义务
-/
def check_1987789056d3_23 : Branch := ⟨.dd, "查封、扣押期限届满或者经调查核实没有违法行为的", "采取查封、扣押措施的机关", "及时解除查封、扣押", "通知当事人在规定的期限内认领"⟩
theorem rule_1987789056d3_23 (e) :
    evaluate check_1987789056d3_23 e = .opposed ↔ Violated check_1987789056d3_23 e :=
  conflict_iff _ _
example : tests check_1987789056d3_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第二十五条（节选）　采取查封、扣押措施的机关应当妥善保管被查封、扣押的物品，不得使用或者损毁。
义务与禁止
-/
def check_1987789056d3_25 : Branch := ⟨.db, "", "采取查封、扣押措施的机关", "妥善保管被查封、扣押的物品", "使用或者损毁"⟩
theorem rule_1987789056d3_25 (e) :
    evaluate check_1987789056d3_25 e = .opposed ↔ Violated check_1987789056d3_25 e :=
  conflict_iff _ _
example : tests check_1987789056d3_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文节选
第二十八条（节选）　所提问题在本年度内能够基本解决的，应当明确答复代表并尽快解决；
分句条件义务
-/
def check_79caa0aa885c_28 : Branch := ⟨.d, "所提问题在本年度内能够基本解决的", "", "明确答复代表并尽快解决", ""⟩
theorem rule_79caa0aa885c_28 (e) :
    evaluate check_79caa0aa885c_28 e = .opposed ↔ Violated check_79caa0aa885c_28 e :=
  conflict_iff _ _
example : tests check_79caa0aa885c_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文节选
第二十九条（节选）　承办单位答复代表所提问题在本年度内能够基本解决的，应当在解决后及时向代表通报，并按照要求录入代表建议、批评和意见数字化应用系统。
条件下的两项义务
-/
def check_79caa0aa885c_29 : Branch := ⟨.dd, "承办单位答复代表所提问题在本年度内能够基本解决的", "", "在解决后及时向代表通报", "按照要求录入代表建议、批评和意见数字化应用系统"⟩
theorem rule_79caa0aa885c_29 (e) :
    evaluate check_79caa0aa885c_29 e = .opposed ↔ Violated check_79caa0aa885c_29 e :=
  conflict_iff _ _
example : tests check_79caa0aa885c_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdf31a3f09
原文节选
第二十一条（节选）　省人民代表大会常务委员会举行会议时，应当根据会议议程，邀请提出议案的相关代表列席会议参与审议。
分句条件义务
-/
def check_e3cb0d9b003f_21 : Branch := ⟨.d, "省人民代表大会常务委员会举行会议时", "", "根据会议议程，邀请提出议案的相关代表列席会议参与审议", ""⟩
theorem rule_e3cb0d9b003f_21 (e) :
    evaluate check_e3cb0d9b003f_21 e = .opposed ↔ Violated check_e3cb0d9b003f_21 e :=
  conflict_iff _ _
example : tests check_e3cb0d9b003f_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第十七条（节选）　不提请常务委员会会议审议的，应当向提案人说明或者向常务委员会报告。
分句条件义务
-/
def check_47248d851c8c_17 : Branch := ⟨.d, "不提请常务委员会会议审议的", "", "向提案人说明或者向常务委员会报告", ""⟩
theorem rule_47248d851c8c_17 (e) :
    evaluate check_47248d851c8c_17 e = .opposed ↔ Violated check_47248d851c8c_17 e :=
  conflict_iff _ _
example : tests check_47248d851c8c_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第三十六条（节选）　质询案以口头形式答复的，应当由受质询机关的负责人在常务委员会会议或者有关的专门委员会会议上答复；
分句条件义务
-/
def check_47248d851c8c_36 : Branch := ⟨.d, "质询案以口头形式答复的", "", "由受质询机关的负责人在常务委员会会议或者有关的专门委员会会议上答复", ""⟩
theorem rule_47248d851c8c_36 (e) :
    evaluate check_47248d851c8c_36 e = .opposed ↔ Violated check_47248d851c8c_36 e :=
  conflict_iff _ _
example : tests check_47248d851c8c_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第八十九条（节选）　经审查符合立案条件的，应当及时立案侦查，并依法查封、扣押、冻结涉案财物。
条件下的两项义务
-/
def check_fd3f4ddfd8a6_89 : Branch := ⟨.dd, "经审查符合立案条件的", "", "及时立案侦查", "依法查封、扣押、冻结涉案财物"⟩
theorem rule_fd3f4ddfd8a6_89 (e) :
    evaluate check_fd3f4ddfd8a6_89 e = .opposed ↔ Violated check_fd3f4ddfd8a6_89 e :=
  conflict_iff _ _
example : tests check_fd3f4ddfd8a6_89 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第四十条（节选）　以作价投资方式转化科技成果的，应当在股权登记或者变更时完成股权奖励。
分句条件义务
-/
def check_5ba7229fe39b_40 : Branch := ⟨.d, "以作价投资方式转化科技成果的", "", "在股权登记或者变更时完成股权奖励", ""⟩
theorem rule_5ba7229fe39b_40 (e) :
    evaluate check_5ba7229fe39b_40 e = .opposed ↔ Violated check_5ba7229fe39b_40 e :=
  conflict_iff _ _
example : tests check_5ba7229fe39b_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第三十九条（节选）　从事专业性强、技术要求高、危险性大的体育健身经营活动的，应当配备相应资质的职业社会体育指导员；
分句条件义务
-/
def check_b7d210d21da6_39 : Branch := ⟨.d, "从事专业性强、技术要求高、危险性大的体育健身经营活动的", "", "配备相应资质的职业社会体育指导员", ""⟩
theorem rule_b7d210d21da6_39 (e) :
    evaluate check_b7d210d21da6_39 e = .opposed ↔ Violated check_b7d210d21da6_39 e :=
  conflict_iff _ _
example : tests check_b7d210d21da6_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文节选
第二十八条（节选）　决定对列入严重失信名单的信息主体采取惩戒措施的，应当告知理由、依据和救济途径以及解除惩戒措施的条件。
分句条件义务
-/
def check_9254a041d75b_28 : Branch := ⟨.d, "决定对列入严重失信名单的信息主体采取惩戒措施的", "", "告知理由、依据和救济途径以及解除惩戒措施的条件", ""⟩
theorem rule_9254a041d75b_28 (e) :
    evaluate check_9254a041d75b_28 e = .opposed ↔ Violated check_9254a041d75b_28 e :=
  conflict_iff _ _
example : tests check_9254a041d75b_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第二十三条（节选）　列入受限共享数据的，应当说明理由并明确共享条件；
分句条件义务
-/
def check_45e0a4ea979f_23 : Branch := ⟨.d, "列入受限共享数据的", "", "说明理由并明确共享条件", ""⟩
theorem rule_45e0a4ea979f_23 (e) :
    evaluate check_45e0a4ea979f_23 e = .opposed ↔ Violated check_45e0a4ea979f_23 e :=
  conflict_iff _ _
example : tests check_45e0a4ea979f_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第四十三条（节选）　公共数据主管部门、公共管理和服务机构依法委托第三方服务机构开展平台（系统）建设以及运行维护的，应当按照国家和省有关规定对服务提供方进行安全审查；
分句条件义务
-/
def check_45e0a4ea979f_43 : Branch := ⟨.d, "公共数据主管部门、公共管理和服务机构依法委托第三方服务机构开展平台（系统）建设以及运行维护的", "", "按照国家和省有关规定对服务提供方进行安全审查", ""⟩
theorem rule_45e0a4ea979f_43 (e) :
    evaluate check_45e0a4ea979f_43 e = .opposed ↔ Violated check_45e0a4ea979f_43 e :=
  conflict_iff _ _
example : tests check_45e0a4ea979f_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第四十四条（节选）　公共管理和服务机构在日常监督管理过程中发现开放的公共数据存在安全风险的，应当立即中止开放，并在消除安全风险后开放。
条件下的两项义务
-/
def check_45e0a4ea979f_44 : Branch := ⟨.dd, "公共管理和服务机构在日常监督管理过程中发现开放的公共数据存在安全风险的", "", "立即中止开放", "在消除安全风险后开放"⟩
theorem rule_45e0a4ea979f_44 (e) :
    evaluate check_45e0a4ea979f_44 e = .opposed ↔ Violated check_45e0a4ea979f_44 e :=
  conflict_iff _ _
example : tests check_45e0a4ea979f_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第十七条（节选）　因工作原因需要跨县域交流使用的，应当征得辅警本人同意。
分句条件义务
-/
def check_27ae4f0e088d_17 : Branch := ⟨.d, "因工作原因需要跨县域交流使用的", "", "征得辅警本人同意", ""⟩
theorem rule_27ae4f0e088d_17 (e) :
    evaluate check_27ae4f0e088d_17 e = .opposed ↔ Violated check_27ae4f0e088d_17 e :=
  conflict_iff _ _
example : tests check_27ae4f0e088d_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第三十一条（节选）　投诉、举报不实的，公安机关应当通过适当形式在一定范围内澄清事实，消除影响；
分句条件义务
-/
def check_27ae4f0e088d_31 : Branch := ⟨.d, "投诉、举报不实的", "公安机关", "通过适当形式在一定范围内澄清事实，消除影响", ""⟩
theorem rule_27ae4f0e088d_31 (e) :
    evaluate check_27ae4f0e088d_31 e = .opposed ↔ Violated check_27ae4f0e088d_31 e :=
  conflict_iff _ _
example : tests check_27ae4f0e088d_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省公益林和森林公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9
原文节选
第七条（节选）　确需改变公益林建设规模的，应当经原批准机关批准。
分句条件义务
-/
def check_2aee70f4b30d_7 : Branch := ⟨.d, "确需改变公益林建设规模的", "", "经原批准机关批准", ""⟩
theorem rule_2aee70f4b30d_7 (e) :
    evaluate check_2aee70f4b30d_7 e = .opposed ↔ Violated check_2aee70f4b30d_7 e :=
  conflict_iff _ _
example : tests check_2aee70f4b30d_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省公益林和森林公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9
原文节选
第十二条（节选）　确需改变的，应当按照公益林变更调整的规定办理，同时终止或者变更公益林保护管理协议。
分句条件义务
-/
def check_2aee70f4b30d_12 : Branch := ⟨.d, "确需改变的", "", "按照公益林变更调整的规定办理，同时终止或者变更公益林保护管理协议", ""⟩
theorem rule_2aee70f4b30d_12 (e) :
    evaluate check_2aee70f4b30d_12 e = .opposed ↔ Violated check_2aee70f4b30d_12 e :=
  conflict_iff _ _
example : tests check_2aee70f4b30d_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第三十二条（节选）　维护管理单位发现公路标志、标线损毁或者灭失的，应当在发现后及时予以修复、更换；
分句条件义务
-/
def check_d18ec3078464_32 : Branch := ⟨.d, "维护管理单位发现公路标志、标线损毁或者灭失的", "", "在发现后及时予以修复、更换", ""⟩
theorem rule_d18ec3078464_32 (e) :
    evaluate check_d18ec3078464_32 e = .opposed ↔ Violated check_d18ec3078464_32 e :=
  conflict_iff _ _
example : tests check_d18ec3078464_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第三十九条（节选）　货运车辆行经超限运输检测技术监控区域时，应当按照交通标志、标线行驶，不得故意采取超低速行驶、急刹车、多车辆并排、首尾紧随等方式逃避检测。
条件下的义务与禁止
-/
def check_d18ec3078464_39 : Branch := ⟨.db, "货运车辆行经超限运输检测技术监控区域时", "", "按照交通标志、标线行驶", "故意采取超低速行驶、急刹车、多车辆并排、首尾紧随等方式逃避检测"⟩
theorem rule_d18ec3078464_39 (e) :
    evaluate check_d18ec3078464_39 e = .opposed ↔ Violated check_d18ec3078464_39 e :=
  conflict_iff _ _
example : tests check_d18ec3078464_39 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文节选
第二十七条（节选）　给农业机械使用者造成农业生产损失或者其他损失的，应当依法承担民事责任。
分句条件义务
-/
def check_a49a5e793ab8_27 : Branch := ⟨.d, "给农业机械使用者造成农业生产损失或者其他损失的", "", "依法承担民事责任", ""⟩
theorem rule_a49a5e793ab8_27 (e) :
    evaluate check_a49a5e793ab8_27 e = .opposed ↔ Violated check_a49a5e793ab8_27 e :=
  conflict_iff _ _
example : tests check_a49a5e793ab8_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文节选
第二十条（节选）　未检测或者检测不符合农产品质量安全标准的，不得销售。
分句条件禁止
-/
def check_4523d33a27a3_20 : Branch := ⟨.b, "未检测或者检测不符合农产品质量安全标准的", "", "销售", ""⟩
theorem rule_4523d33a27a3_20 (e) :
    evaluate check_4523d33a27a3_20 e = .opposed ↔ Violated check_4523d33a27a3_20 e :=
  conflict_iff _ _
example : tests check_4523d33a27a3_20 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文节选
第二十一条（节选）　发现不符合食品安全标准的，应当要求销售者立即停止销售，并向市场监督管理部门报告。
条件下的两项义务
-/
def check_4523d33a27a3_21 : Branch := ⟨.dd, "发现不符合食品安全标准的", "", "要求销售者立即停止销售", "向市场监督管理部门报告"⟩
theorem rule_4523d33a27a3_21 (e) :
    evaluate check_4523d33a27a3_21 e = .opposed ↔ Violated check_4523d33a27a3_21 e :=
  conflict_iff _ _
example : tests check_4523d33a27a3_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863b09d22b6
原文节选
第十二条（节选）　社员要求退社的，应当在财务年度终了的三个月前向理事长或者理事会提出；
分句条件义务
-/
def check_8f538e7242cf_12 : Branch := ⟨.d, "社员要求退社的", "", "在财务年度终了的三个月前向理事长或者理事会提出", ""⟩
theorem rule_8f538e7242cf_12 (e) :
    evaluate check_8f538e7242cf_12 e = .opposed ↔ Violated check_8f538e7242cf_12 e :=
  conflict_iff _ _
example : tests check_8f538e7242cf_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文节选
第十五条（节选）　检测不合格的，应当按照国家和省规定处理。
分句条件义务
-/
def check_9948e00ffb02_15 : Branch := ⟨.d, "检测不合格的", "", "按照国家和省规定处理", ""⟩
theorem rule_9948e00ffb02_15 (e) :
    evaluate check_9948e00ffb02_15 e = .opposed ↔ Violated check_9948e00ffb02_15 e :=
  conflict_iff _ _
example : tests check_9948e00ffb02_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第十九条（节选）　收取代理服务费的，劳动人事争议仲裁委员会应当终止其代理资格。
分句条件义务
-/
def check_ab03911eb670_19 : Branch := ⟨.d, "收取代理服务费的", "劳动人事争议仲裁委员会", "终止其代理资格", ""⟩
theorem rule_ab03911eb670_19 (e) :
    evaluate check_ab03911eb670_19 e = .opposed ↔ Violated check_ab03911eb670_19 e :=
  conflict_iff _ _
example : tests check_ab03911eb670_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第二十二条（节选）　调解不成的，应当及时作出裁决。
分句条件义务
-/
def check_ab03911eb670_22 : Branch := ⟨.d, "调解不成的", "", "及时作出裁决", ""⟩
theorem rule_ab03911eb670_22 (e) :
    evaluate check_ab03911eb670_22 e = .opposed ↔ Violated check_ab03911eb670_22 e :=
  conflict_iff _ _
example : tests check_ab03911eb670_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第二十三条（节选）　与争议事项有关的证据属于用人单位掌握管理的，用人单位应当提供；
分句条件义务
-/
def check_ab03911eb670_23 : Branch := ⟨.d, "与争议事项有关的证据属于用人单位掌握管理的", "用人单位", "提供", ""⟩
theorem rule_ab03911eb670_23 (e) :
    evaluate check_ab03911eb670_23 e = .opposed ↔ Violated check_ab03911eb670_23 e :=
  conflict_iff _ _
example : tests check_ab03911eb670_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第二十五条（节选）　当事人逾期提供证据的，应当说明理由；
分句条件义务
-/
def check_ab03911eb670_25 : Branch := ⟨.d, "当事人逾期提供证据的", "", "说明理由", ""⟩
theorem rule_ab03911eb670_25 (e) :
    evaluate check_ab03911eb670_25 e = .opposed ↔ Violated check_ab03911eb670_25 e :=
  conflict_iff _ _
example : tests check_ab03911eb670_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文节选
第十一条（节选）　劳动保障法律监督员向人力资源社会保障主管部门反映或者转达与劳动保障工作相关的建议、意见和要求的，人力资源社会保障主管部门应当认真听取并予以答复；
分句条件义务
-/
def check_6dd90267e2bc_11 : Branch := ⟨.d, "劳动保障法律监督员向人力资源社会保障主管部门反映或者转达与劳动保障工作相关的建议、意见和要求的", "人力资源社会保障主管部门", "认真听取并予以答复", ""⟩
theorem rule_6dd90267e2bc_11 (e) :
    evaluate check_6dd90267e2bc_11 e = .opposed ↔ Violated check_6dd90267e2bc_11 e :=
  conflict_iff _ _
example : tests check_6dd90267e2bc_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第二十五条（节选）　灵活就业人员参加职工基本医疗保险的，应当设立个人账户。
分句条件义务
-/
def check_52971fd3a364_25 : Branch := ⟨.d, "灵活就业人员参加职工基本医疗保险的", "", "设立个人账户", ""⟩
theorem rule_52971fd3a364_25 (e) :
    evaluate check_52971fd3a364_25 e = .opposed ↔ Violated check_52971fd3a364_25 e :=
  conflict_iff _ _
example : tests check_52971fd3a364_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7
原文节选
第九条（节选）　因城市改造、布局调整等原因导致捐赠人捐赠的工程项目需要撤销、合并的，应当在作出决定前向捐赠人说明情况，听取捐赠人意见。
分句条件义务
-/
def check_2e8ccd247d08_9 : Branch := ⟨.d, "因城市改造、布局调整等原因导致捐赠人捐赠的工程项目需要撤销、合并的", "", "在作出决定前向捐赠人说明情况，听取捐赠人意见", ""⟩
theorem rule_2e8ccd247d08_9 (e) :
    evaluate check_2e8ccd247d08_9 e = .opposed ↔ Violated check_2e8ccd247d08_9 e :=
  conflict_iff _ _
example : tests check_2e8ccd247d08_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7
原文节选
第十三条（节选）　受赠人收到捐赠财产后，应当向捐赠人出具合法、有效的收据，将受赠财产登记造册；
分句条件义务
-/
def check_2e8ccd247d08_13 : Branch := ⟨.d, "受赠人收到捐赠财产后", "", "向捐赠人出具合法、有效的收据，将受赠财产登记造册", ""⟩
theorem rule_2e8ccd247d08_13 (e) :
    evaluate check_2e8ccd247d08_13 e = .opposed ↔ Violated check_2e8ccd247d08_13 e :=
  conflict_iff _ _
example : tests check_2e8ccd247d08_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省南麂列岛国家级海洋自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ff30a4690
原文节选
第十五条（节选）　外国人进入保护区的，应当事先向保护区管理机构提交活动计划，并经省海洋行政主管部门批准。
条件下的两项义务
-/
def check_c28bcea0a3d9_15 : Branch := ⟨.dd, "外国人进入保护区的", "", "事先向保护区管理机构提交活动计划", "经省海洋行政主管部门批准"⟩
theorem rule_c28bcea0a3d9_15 (e) :
    evaluate check_c28bcea0a3d9_15 e = .opposed ↔ Violated check_c28bcea0a3d9_15 e :=
  conflict_iff _ _
example : tests check_c28bcea0a3d9_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省南麂列岛国家级海洋自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ff30a4690
原文节选
第十七条（节选）　逾期未治理或者污染严重的，应当限期关闭或者拆除。
分句条件义务
-/
def check_c28bcea0a3d9_17 : Branch := ⟨.d, "逾期未治理或者污染严重的", "", "限期关闭或者拆除", ""⟩
theorem rule_c28bcea0a3d9_17 (e) :
    evaluate check_c28bcea0a3d9_17 e = .opposed ↔ Violated check_c28bcea0a3d9_17 e :=
  conflict_iff _ _
example : tests check_c28bcea0a3d9_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第十四条（节选）　选举工作结束后，县、乡两级选举委员会应当作出总结报告，并将选票、文件、表册、印章分别交县级人民代表大会常务委员会和乡级人民代表大会主席团归档。
条件下的两项义务
-/
def check_9ec180083ac7_14 : Branch := ⟨.dd, "选举工作结束后", "县、乡两级选举委员会", "作出总结报告", "将选票、文件、表册、印章分别交县级人民代表大会常务委员会和乡级人民代表大会主席团归档"⟩
theorem rule_9ec180083ac7_14 (e) :
    evaluate check_9ec180083ac7_14 e = .opposed ↔ Violated check_9ec180083ac7_14 e :=
  conflict_iff _ _
example : tests check_9ec180083ac7_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第三十五条（节选）　选举委员会必须将推荐的代表候选人都列入代表候选人名单，不得调换或者增减。
义务与禁止
-/
def check_9ec180083ac7_35 : Branch := ⟨.db, "", "选举委员会", "将推荐的代表候选人都列入代表候选人名单", "调换或者增减"⟩
theorem rule_9ec180083ac7_35 (e) :
    evaluate check_9ec180083ac7_35 e = .opposed ↔ Violated check_9ec180083ac7_35 e :=
  conflict_iff _ _
example : tests check_9ec180083ac7_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第四十一条（节选）　投票选举前和进行选举时，应当向选民宣布应选代表名额和候选人名单，说明选举程序和注意事项。
分句条件义务
-/
def check_9ec180083ac7_41 : Branch := ⟨.d, "投票选举前和进行选举时", "", "向选民宣布应选代表名额和候选人名单，说明选举程序和注意事项", ""⟩
theorem rule_9ec180083ac7_41 (e) :
    evaluate check_9ec180083ac7_41 e = .opposed ↔ Violated check_9ec180083ac7_41 e :=
  conflict_iff _ _
example : tests check_9ec180083ac7_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省县级以上人民政府行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4c289630eca
原文节选
第十条（节选）　县级以上人民政府及其工作部门依照法律、法规、规章的规定委托有关组织行政执法的，应当以书面形式明确委托的事项、权限和期限，并将依据、委托文件等材料分别报送上一级人民政府和本级人民政府备案。
条件下的两项义务
-/
def check_2df6c33edfb3_10 : Branch := ⟨.dd, "县级以上人民政府及其工作部门依照法律、法规、规章的规定委托有关组织行政执法的", "", "以书面形式明确委托的事项、权限和期限", "将依据、委托文件等材料分别报送上一级人民政府和本级人民政府备案"⟩
theorem rule_2df6c33edfb3_10 (e) :
    evaluate check_2df6c33edfb3_10 e = .opposed ↔ Violated check_2df6c33edfb3_10 e :=
  conflict_iff _ _
example : tests check_2df6c33edfb3_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省县级以上人民政府行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4c289630eca
原文节选
第十三条（节选）　行政执法过程中执法主体、执法事项等需要进一步明确的，司法行政部门应当会同机构编制部门、综合行政执法指导机构组织协调，并予以明确。
条件下的两项义务
-/
def check_2df6c33edfb3_13 : Branch := ⟨.dd, "行政执法过程中执法主体、执法事项等需要进一步明确的", "司法行政部门", "会同机构编制部门、综合行政执法指导机构组织协调", "予以明确"⟩
theorem rule_2df6c33edfb3_13 (e) :
    evaluate check_2df6c33edfb3_13 e = .opposed ↔ Violated check_2df6c33edfb3_13 e :=
  conflict_iff _ _
example : tests check_2df6c33edfb3_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第十四条（节选）　未纳入目录的，不得编制。
分句条件禁止
-/
def check_df5b44209454_14 : Branch := ⟨.b, "未纳入目录的", "", "编制", ""⟩
theorem rule_df5b44209454_14 (e) :
    evaluate check_df5b44209454_14 e = .opposed ↔ Violated check_df5b44209454_14 e :=
  conflict_iff _ _
example : tests check_df5b44209454_14 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第三十五条（节选）　县级以上人民代表大会常务委员会审议发展规划实施情况的中期评估报告前，财政经济委员会应当会同有关专门委员会开展专题调查研究，并向常务委员会提出调研报告。
条件下的两项义务
-/
def check_df5b44209454_35 : Branch := ⟨.dd, "县级以上人民代表大会常务委员会审议发展规划实施情况的中期评估报告前", "财政经济委员会", "会同有关专门委员会开展专题调查研究", "向常务委员会提出调研报告"⟩
theorem rule_df5b44209454_35 (e) :
    evaluate check_df5b44209454_35 e = .opposed ↔ Violated check_df5b44209454_35 e :=
  conflict_iff _ _
example : tests check_df5b44209454_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e
原文节选
第二十条（节选）　在本省医疗机构就诊的，有关医疗机构应当为其报销医疗费用提供便利。
分句条件义务
-/
def check_68e78f9bb642_20 : Branch := ⟨.d, "在本省医疗机构就诊的", "有关医疗机构", "为其报销医疗费用提供便利", ""⟩
theorem rule_68e78f9bb642_20 (e) :
    evaluate check_68e78f9bb642_20 e = .opposed ↔ Violated check_68e78f9bb642_20 e :=
  conflict_iff _ _
example : tests check_68e78f9bb642_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第十四条（节选）　《司法鉴定许可证》有效期届满后需要延续的，司法鉴定机构应当在有效期届满三十日前，向司法行政部门提出延续申请。
分句条件义务
-/
def check_e4ea9ff0f7c0_14 : Branch := ⟨.d, "《司法鉴定许可证》有效期届满后需要延续的", "司法鉴定机构", "在有效期届满三十日前，向司法行政部门提出延续申请", ""⟩
theorem rule_e4ea9ff0f7c0_14 (e) :
    evaluate check_e4ea9ff0f7c0_14 e = .opposed ↔ Violated check_e4ea9ff0f7c0_14 e :=
  conflict_iff _ _
example : tests check_e4ea9ff0f7c0_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第二十九条（节选）　办理案件的机关同意鉴定的，应当告知案件对方当事人；
分句条件义务
-/
def check_e4ea9ff0f7c0_29 : Branch := ⟨.d, "办理案件的机关同意鉴定的", "", "告知案件对方当事人", ""⟩
theorem rule_e4ea9ff0f7c0_29 (e) :
    evaluate check_e4ea9ff0f7c0_29 e = .opposed ↔ Violated check_e4ea9ff0f7c0_29 e :=
  conflict_iff _ _
example : tests check_e4ea9ff0f7c0_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第十六条（节选）　常务委员会组成人员审议专项工作报告时，应当对报告机关开展的专项工作作出评价，并就存在的问题和改进工作的措施提出意见。
条件下的两项义务
-/
def check_7dd7269b174e_16 : Branch := ⟨.dd, "常务委员会组成人员审议专项工作报告时", "", "对报告机关开展的专项工作作出评价", "就存在的问题和改进工作的措施提出意见"⟩
theorem rule_7dd7269b174e_16 (e) :
    evaluate check_7dd7269b174e_16 e = .opposed ↔ Violated check_7dd7269b174e_16 e :=
  conflict_iff _ _
example : tests check_7dd7269b174e_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a025f067460fa
原文节选
第十一条（节选）　不提请常务委员会会议审议的，应当向提案人说明或者向常务委员会报告。
分句条件义务
-/
def check_3c66e5e410a9_11 : Branch := ⟨.d, "不提请常务委员会会议审议的", "", "向提案人说明或者向常务委员会报告", ""⟩
theorem rule_3c66e5e410a9_11 (e) :
    evaluate check_3c66e5e410a9_11 e = .opposed ↔ Violated check_3c66e5e410a9_11 e :=
  conflict_iff _ _
example : tests check_3c66e5e410a9_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省合同行为管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b3e95ae250763
原文节选
第十一条（节选）　经营者未提出异议的，应当在接到修改通知之日起十五日内作出修改，并将修改后的格式条款报市场监督管理部门备案。
条件下的两项义务
-/
def check_268cbc456468_11 : Branch := ⟨.dd, "经营者未提出异议的", "", "在接到修改通知之日起十五日内作出修改", "将修改后的格式条款报市场监督管理部门备案"⟩
theorem rule_268cbc456468_11 (e) :
    evaluate check_268cbc456468_11 e = .opposed ↔ Violated check_268cbc456468_11 e :=
  conflict_iff _ _
example : tests check_268cbc456468_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第三十六条（节选）　处置建筑垃圾的，应当按照国家有关规定，向环境卫生主管部门申请处置核准。
分句条件义务
-/
def check_309bb9be6370_36 : Branch := ⟨.d, "处置建筑垃圾的", "", "按照国家有关规定，向环境卫生主管部门申请处置核准", ""⟩
theorem rule_309bb9be6370_36 (e) :
    evaluate check_309bb9be6370_36 e = .opposed ↔ Violated check_309bb9be6370_36 e :=
  conflict_iff _ _
example : tests check_309bb9be6370_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第四十一条（节选）　建筑垃圾处置场所达到设计堆填高度和容量等要求的，建筑垃圾处置场所运营管理单位应当组织开展安全稳定性评估，并按照规定实施封场。
条件下的两项义务
-/
def check_309bb9be6370_41 : Branch := ⟨.dd, "建筑垃圾处置场所达到设计堆填高度和容量等要求的", "建筑垃圾处置场所运营管理单位", "组织开展安全稳定性评估", "按照规定实施封场"⟩
theorem rule_309bb9be6370_41 (e) :
    evaluate check_309bb9be6370_41 e = .opposed ↔ Violated check_309bb9be6370_41 e :=
  conflict_iff _ _
example : tests check_309bb9be6370_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第四十八条（节选）　属于危险废物的，应当交由危险废物处置单位处置。
分句条件义务
-/
def check_309bb9be6370_48 : Branch := ⟨.d, "属于危险废物的", "", "交由危险废物处置单位处置", ""⟩
theorem rule_309bb9be6370_48 (e) :
    evaluate check_309bb9be6370_48 e = .opposed ↔ Violated check_309bb9be6370_48 e :=
  conflict_iff _ _
example : tests check_309bb9be6370_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第五十二条（节选）　确需延长的，应当在期满前三十日内通过省固体废物治理系统变更危险废物管理计划，说明延长的期限和理由。
分句条件义务
-/
def check_309bb9be6370_52 : Branch := ⟨.d, "确需延长的", "", "在期满前三十日内通过省固体废物治理系统变更危险废物管理计划，说明延长的期限和理由", ""⟩
theorem rule_309bb9be6370_52 (e) :
    evaluate check_309bb9be6370_52 e = .opposed ↔ Violated check_309bb9be6370_52 e :=
  conflict_iff _ _
example : tests check_309bb9be6370_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第十七条（节选）　总体规划难以确定详细规划单元的，应当明确详细规划单元的划分原则。
分句条件义务
-/
def check_60cad60d0f0b_17 : Branch := ⟨.d, "总体规划难以确定详细规划单元的", "", "明确详细规划单元的划分原则", ""⟩
theorem rule_60cad60d0f0b_17 (e) :
    evaluate check_60cad60d0f0b_17 e = .opposed ↔ Violated check_60cad60d0f0b_17 e :=
  conflict_iff _ _
example : tests check_60cad60d0f0b_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第三十八条（节选）　在已编制国土空间详细规划、村庄规划的区域内开展建设活动的，自然资源主管部门应当依据国土空间详细规划、村庄规划核定规划条件或者规划要求，作出规划许可。
分句条件义务
-/
def check_60cad60d0f0b_38 : Branch := ⟨.d, "在已编制国土空间详细规划、村庄规划的区域内开展建设活动的", "自然资源主管部门", "依据国土空间详细规划、村庄规划核定规划条件或者规划要求，作出规划许可", ""⟩
theorem rule_60cad60d0f0b_38 (e) :
    evaluate check_60cad60d0f0b_38 e = .opposed ↔ Violated check_60cad60d0f0b_38 e :=
  conflict_iff _ _
example : tests check_60cad60d0f0b_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第四十一条（节选）　与地表建设工程一并开发利用地上、地下空间的，自然资源主管部门应当一并作出规划许可；
分句条件义务
-/
def check_60cad60d0f0b_41 : Branch := ⟨.d, "与地表建设工程一并开发利用地上、地下空间的", "自然资源主管部门", "一并作出规划许可", ""⟩
theorem rule_60cad60d0f0b_41 (e) :
    evaluate check_60cad60d0f0b_41 e = .opposed ↔ Violated check_60cad60d0f0b_41 e :=
  conflict_iff _ _
example : tests check_60cad60d0f0b_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第五十七条（节选）　建设项目需要分期建设的，建设单位应当在建设工程设计方案中明确分期建设计划、分期建设用地范围、建设规模和配套设施等内容，并向设区的市、县（市）自然资源主管部门分期申请核发建设工程规划许可证。
条件下的两项义务
-/
def check_60cad60d0f0b_57 : Branch := ⟨.dd, "建设项目需要分期建设的", "建设单位", "在建设工程设计方案中明确分期建设计划、分期建设用地范围、建设规模和配套设施等内容", "向设区的市、县（市）自然资源主管部门分期申请核发建设工程规划许可证"⟩
theorem rule_60cad60d0f0b_57 (e) :
    evaluate check_60cad60d0f0b_57 e = .opposed ↔ Violated check_60cad60d0f0b_57 e :=
  conflict_iff _ _
example : tests check_60cad60d0f0b_57 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文节选
第七条（节选）　设区的市、县（市、区）人民政府认为符合公共利益、确需征收房屋的，应当根据规划用地范围和房屋实际状况确定房屋征收范围，并予以公布。
条件下的两项义务
-/
def check_384a6841e707_7 : Branch := ⟨.dd, "设区的市、县（市、区）人民政府认为符合公共利益、确需征收房屋的", "", "根据规划用地范围和房屋实际状况确定房屋征收范围", "予以公布"⟩
theorem rule_384a6841e707_7 (e) :
    evaluate check_384a6841e707_7 e = .opposed ↔ Violated check_384a6841e707_7 e :=
  conflict_iff _ _
example : tests check_384a6841e707_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文节选
第十六条（节选）　被征收人选择房屋产权调换的，设区的市、县（市、区）人民政府应当提供符合建筑工程质量安全标准的房屋，并与被征收人计算、结清被征收房屋价值与用于产权调换房屋价值的差价。
条件下的两项义务
-/
def check_384a6841e707_16 : Branch := ⟨.dd, "被征收人选择房屋产权调换的", "设区的市、县（市、区）人民政府", "提供符合建筑工程质量安全标准的房屋", "与被征收人计算、结清被征收房屋价值与用于产权调换房屋价值的差价"⟩
theorem rule_384a6841e707_16 (e) :
    evaluate check_384a6841e707_16 e = .opposed ↔ Violated check_384a6841e707_16 e :=
  conflict_iff _ _
example : tests check_384a6841e707_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文节选
第三十五条（节选）　设区的市、县（市、区）人民政府依照前两款规定对承租人提供承租房屋的，承租人应当腾退原承租房屋；
分句条件义务
-/
def check_384a6841e707_35 : Branch := ⟨.d, "设区的市、县（市、区）人民政府依照前两款规定对承租人提供承租房屋的", "承租人", "腾退原承租房屋", ""⟩
theorem rule_384a6841e707_35 (e) :
    evaluate check_384a6841e707_35 e = .opposed ↔ Violated check_384a6841e707_35 e :=
  conflict_iff _ _
example : tests check_384a6841e707_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第十三条（节选）　确需修改的，应当按照原批准程序报经批准。
分句条件义务
-/
def check_0c33a0f57465_13 : Branch := ⟨.d, "确需修改的", "", "按照原批准程序报经批准", ""⟩
theorem rule_0c33a0f57465_13 (e) :
    evaluate check_0c33a0f57465_13 e = .opposed ↔ Violated check_0c33a0f57465_13 e :=
  conflict_iff _ _
example : tests check_0c33a0f57465_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第二十九条（节选）　建设项目占用耕地的，应当依照耕地质量法律、法规、规章的规定对被占用耕地的优良耕作层予以剥离，用于土地整治。
分句条件义务
-/
def check_0c33a0f57465_29 : Branch := ⟨.d, "建设项目占用耕地的", "", "依照耕地质量法律、法规、规章的规定对被占用耕地的优良耕作层予以剥离，用于土地整治", ""⟩
theorem rule_0c33a0f57465_29 (e) :
    evaluate check_0c33a0f57465_29 e = .opposed ↔ Violated check_0c33a0f57465_29 e :=
  conflict_iff _ _
example : tests check_0c33a0f57465_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第十九条（节选）　耕地总量减少的，上一级人民政府应当责令在规定期限内组织开垦与所减少耕地的数量与质量相当的耕地；
分句条件义务
-/
def check_e17812b3f9ad_19 : Branch := ⟨.d, "耕地总量减少的", "上一级人民政府", "责令在规定期限内组织开垦与所减少耕地的数量与质量相当的耕地", ""⟩
theorem rule_e17812b3f9ad_19 (e) :
    evaluate check_e17812b3f9ad_19 e = .opposed ↔ Violated check_e17812b3f9ad_19 e :=
  conflict_iff _ _
example : tests check_e17812b3f9ad_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第二十条（节选）　没有条件开垦或者开垦的耕地不符合要求的，应当委托县（市、区）人民政府补充耕地。
分句条件义务
-/
def check_e17812b3f9ad_20 : Branch := ⟨.d, "没有条件开垦或者开垦的耕地不符合要求的", "", "委托县（市、区）人民政府补充耕地", ""⟩
theorem rule_e17812b3f9ad_20 (e) :
    evaluate check_e17812b3f9ad_20 e = .opposed ↔ Violated check_e17812b3f9ad_20 e :=
  conflict_iff _ _
example : tests check_e17812b3f9ad_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第二十一条（节选）　经依法批准占用永久基本农田的，应当按照永久基本农田数量不减少、质量不降低的要求进行补充划定。
分句条件义务
-/
def check_e17812b3f9ad_21 : Branch := ⟨.d, "经依法批准占用永久基本农田的", "", "按照永久基本农田数量不减少、质量不降低的要求进行补充划定", ""⟩
theorem rule_e17812b3f9ad_21 (e) :
    evaluate check_e17812b3f9ad_21 e = .opposed ↔ Violated check_e17812b3f9ad_21 e :=
  conflict_iff _ _
example : tests check_e17812b3f9ad_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第三十一条（节选）　未利用地转为建设用地的，应当纳入土地利用年度计划，并按照农用地转为建设用地的审批权限、程序等规定办理。
条件下的两项义务
-/
def check_e17812b3f9ad_31 : Branch := ⟨.dd, "未利用地转为建设用地的", "", "纳入土地利用年度计划", "按照农用地转为建设用地的审批权限、程序等规定办理"⟩
theorem rule_e17812b3f9ad_31 (e) :
    evaluate check_e17812b3f9ad_31 e = .opposed ↔ Violated check_e17812b3f9ad_31 e :=
  conflict_iff _ _
example : tests check_e17812b3f9ad_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第四十一条（节选）　征收土地预公告发布后，任何组织或者个人不得在拟征收范围内抢栽抢种抢建；
分句条件禁止
-/
def check_e17812b3f9ad_41 : Branch := ⟨.b, "征收土地预公告发布后", "任何组织或者个人", "在拟征收范围内抢栽抢种抢建", ""⟩
theorem rule_e17812b3f9ad_41 (e) :
    evaluate check_e17812b3f9ad_41 e = .opposed ↔ Violated check_e17812b3f9ad_41 e :=
  conflict_iff _ _
example : tests check_e17812b3f9ad_41 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第五十二条（节选）　政府组织实施的能源、交通、水利等基础设施建设需要征收国土空间规划确定的城市和村庄、集镇建设用地范围外的农民集体所有土地的，建设单位应当将基础设施建设涉及的征收土地补偿费用及被征地农民社会保障费用等列入工程概算，并缴入当地人民政府财政专户。
条件下的两项义务
-/
def check_e17812b3f9ad_52 : Branch := ⟨.dd, "政府组织实施的能源、交通、水利等基础设施建设需要征收国土空间规划确定的城市和村庄、集镇建设用地范围外的农民集体所有土地的", "建设单位", "将基础设施建设涉及的征收土地补偿费用及被征地农民社会保障费用等列入工程概算", "缴入当地人民政府财政专户"⟩
theorem rule_e17812b3f9ad_52 (e) :
    evaluate check_e17812b3f9ad_52 e = .opposed ↔ Violated check_e17812b3f9ad_52 e :=
  conflict_iff _ _
example : tests check_e17812b3f9ad_52 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第三十九条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的省人民代表大会代表列席会议；
分句条件义务
-/
def check_c36d7bfedabb_39 : Branch := ⟨.d, "常务委员会会议审议地方性法规案时", "", "邀请有关的省人民代表大会代表列席会议", ""⟩
theorem rule_c36d7bfedabb_39 (e) :
    evaluate check_c36d7bfedabb_39 e = .opposed ↔ Violated check_c36d7bfedabb_39 e :=
  conflict_iff _ _
example : tests check_c36d7bfedabb_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第十六条（节选）　地方金融组织发行产品或者提供服务的，应当向投资者或者消费者提示风险，披露可能影响其决策的信息。
分句条件义务
-/
def check_2aa226d2ee0f_16 : Branch := ⟨.d, "地方金融组织发行产品或者提供服务的", "", "向投资者或者消费者提示风险，披露可能影响其决策的信息", ""⟩
theorem rule_2aa226d2ee0f_16 (e) :
    evaluate check_2aa226d2ee0f_16 e = .opposed ↔ Violated check_2aa226d2ee0f_16 e :=
  conflict_iff _ _
example : tests check_2aa226d2ee0f_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第二十四条（节选）　地方金融组织的业务活动可能引发或者已经形成重大金融风险的，所在地设区的市、县（市、区）人民政府应当根据国家和省有关规定履行属地风险处置责任，组织、协调有关部门开展风险处置相关工作。
分句条件义务
-/
def check_2aa226d2ee0f_24 : Branch := ⟨.d, "地方金融组织的业务活动可能引发或者已经形成重大金融风险的", "所在地设区的市、县（市、区）人民政府", "根据国家和省有关规定履行属地风险处置责任，组织、协调有关部门开展风险处置相关工作", ""⟩
theorem rule_2aa226d2ee0f_24 (e) :
    evaluate check_2aa226d2ee0f_24 e = .opposed ↔ Violated check_2aa226d2ee0f_24 e :=
  conflict_iff _ _
example : tests check_2aa226d2ee0f_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第十四条（节选）　发现险情的，应当及时处理和报告。
分句条件义务
-/
def check_ae19cd47572f_14 : Branch := ⟨.d, "发现险情的", "", "及时处理和报告", ""⟩
theorem rule_ae19cd47572f_14 (e) :
    evaluate check_ae19cd47572f_14 e = .opposed ↔ Violated check_ae19cd47572f_14 e :=
  conflict_iff _ _
example : tests check_ae19cd47572f_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第二十八条（节选）　发生地质灾害险情或者灾情时，各级人民政府应当根据实际情况启动相应的突发地质灾害应急预案，组织做好地质灾害预（警）报、应急处置与救援工作。
分句条件义务
-/
def check_ae19cd47572f_28 : Branch := ⟨.d, "发生地质灾害险情或者灾情时", "各级人民政府", "根据实际情况启动相应的突发地质灾害应急预案，组织做好地质灾害预（警）报、应急处置与救援工作", ""⟩
theorem rule_ae19cd47572f_28 (e) :
    evaluate check_ae19cd47572f_28 e = .opposed ↔ Violated check_ae19cd47572f_28 e :=
  conflict_iff _ _
example : tests check_ae19cd47572f_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第三十条（节选）　单位和个人的物资、设施、设备或者房屋、土地被征用或者征用后损毁、灭失的，应当给予补偿。
分句条件义务
-/
def check_ae19cd47572f_30 : Branch := ⟨.d, "单位和个人的物资、设施、设备或者房屋、土地被征用或者征用后损毁、灭失的", "", "给予补偿", ""⟩
theorem rule_ae19cd47572f_30 (e) :
    evaluate check_ae19cd47572f_30 e = .opposed ↔ Violated check_ae19cd47572f_30 e :=
  conflict_iff _ _
example : tests check_ae19cd47572f_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第三十三条（节选）　造成他人损失的，责任人应当依法予以赔偿。
分句条件义务
-/
def check_ae19cd47572f_33 : Branch := ⟨.d, "造成他人损失的", "责任人", "依法予以赔偿", ""⟩
theorem rule_ae19cd47572f_33 (e) :
    evaluate check_ae19cd47572f_33 e = .opposed ↔ Violated check_ae19cd47572f_33 e :=
  conflict_iff _ _
example : tests check_ae19cd47572f_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第三十六条（节选）　竣工验收时，应当有国土资源主管部门参加。
分句条件义务
-/
def check_ae19cd47572f_36 : Branch := ⟨.d, "竣工验收时", "", "有国土资源主管部门参加", ""⟩
theorem rule_ae19cd47572f_36 (e) :
    evaluate check_ae19cd47572f_36 e = .opposed ↔ Violated check_ae19cd47572f_36 e :=
  conflict_iff _ _
example : tests check_ae19cd47572f_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文节选
第四十条（节选）　未达到技术规范要求的，应当限期改造。
分句条件义务
-/
def check_6d2c6d399ac6_40 : Branch := ⟨.d, "未达到技术规范要求的", "", "限期改造", ""⟩
theorem rule_6d2c6d399ac6_40 (e) :
    evaluate check_6d2c6d399ac6_40 e = .opposed ↔ Violated check_6d2c6d399ac6_40 e :=
  conflict_iff _ _
example : tests check_6d2c6d399ac6_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文节选
第二十三条（节选）　给当事人造成损失的，应当依法予以补偿。
分句条件义务
-/
def check_13650b78b3d6_23 : Branch := ⟨.d, "给当事人造成损失的", "", "依法予以补偿", ""⟩
theorem rule_13650b78b3d6_23 (e) :
    evaluate check_13650b78b3d6_23 e = .opposed ↔ Violated check_13650b78b3d6_23 e :=
  conflict_iff _ _
example : tests check_13650b78b3d6_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第二十三条（节选）　实施城镇老旧小区更新的，应当重点排查治理房屋结构安全、消防设施、消防车通道和疏散通道等安全隐患；
分句条件义务
-/
def check_a369c3f6ba6e_23 : Branch := ⟨.d, "实施城镇老旧小区更新的", "", "重点排查治理房屋结构安全、消防设施、消防车通道和疏散通道等安全隐患", ""⟩
theorem rule_a369c3f6ba6e_23 (e) :
    evaluate check_a369c3f6ba6e_23 e = .opposed ↔ Violated check_a369c3f6ba6e_23 e :=
  conflict_iff _ _
example : tests check_a369c3f6ba6e_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb136e2877b9
原文节选
第六条（节选）　各级人民政府在编制土地利用总体规划时，应当将基本农田保护列为规划的重要内容，明确基本农田保护的布局安排、数量指标和质量要求。
分句条件义务
-/
def check_f3076c6bc4a3_6 : Branch := ⟨.d, "各级人民政府在编制土地利用总体规划时", "", "将基本农田保护列为规划的重要内容，明确基本农田保护的布局安排、数量指标和质量要求", ""⟩
theorem rule_f3076c6bc4a3_6 (e) :
    evaluate check_f3076c6bc4a3_6 e = .opposed ↔ Violated check_f3076c6bc4a3_6 e :=
  conflict_iff _ _
example : tests check_f3076c6bc4a3_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第三十二条（节选）　工业生产企业排放烟粉尘、硫化物和氮氧化物等气态污染物的，应当执行国家和省相关排放标准；
分句条件义务
-/
def check_54f0da2e9810_32 : Branch := ⟨.d, "工业生产企业排放烟粉尘、硫化物和氮氧化物等气态污染物的", "", "执行国家和省相关排放标准", ""⟩
theorem rule_54f0da2e9810_32 (e) :
    evaluate check_54f0da2e9810_32 e = .opposed ↔ Violated check_54f0da2e9810_32 e :=
  conflict_iff _ _
example : tests check_54f0da2e9810_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第三十八条（节选）　超过规定排放标准的，应当进行维修、更换燃油或者采用污染控制技术；
分句条件义务
-/
def check_54f0da2e9810_38 : Branch := ⟨.d, "超过规定排放标准的", "", "进行维修、更换燃油或者采用污染控制技术", ""⟩
theorem rule_54f0da2e9810_38 (e) :
    evaluate check_54f0da2e9810_38 e = .opposed ↔ Violated check_54f0da2e9810_38 e :=
  conflict_iff _ _
example : tests check_54f0da2e9810_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第五十二条（节选）　预警信息发布后，县级以上人民政府及生态环境、气象等部门应当通过电视、广播、网络、短信等途径告知公众采取健康防护措施，指导公众出行和调整其他相关社会活动。
分句条件义务
-/
def check_54f0da2e9810_52 : Branch := ⟨.d, "预警信息发布后", "县级以上人民政府及生态环境、气象等部门", "通过电视、广播、网络、短信等途径告知公众采取健康防护措施，指导公众出行和调整其他相关社会活动", ""⟩
theorem rule_54f0da2e9810_52 (e) :
    evaluate check_54f0da2e9810_52 e = .opposed ↔ Violated check_54f0da2e9810_52 e :=
  conflict_iff _ _
example : tests check_54f0da2e9810_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第三十五条（节选）　被检查单位应当如实提供职工名册、工资发放表、财务会计账册等有关资料，不得拒绝、隐瞒。
义务与禁止
-/
def check_42b2993ab379_35 : Branch := ⟨.db, "", "被检查单位", "如实提供职工名册、工资发放表、财务会计账册等有关资料", "拒绝、隐瞒"⟩
theorem rule_42b2993ab379_35 (e) :
    evaluate check_42b2993ab379_35 e = .opposed ↔ Violated check_42b2993ab379_35 e :=
  conflict_iff _ _
example : tests check_42b2993ab379_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文节选
第十六条（节选）　密切接触女性未成年人的单位在招聘工作人员时，应当依照《中华人民共和国未成年人保护法》等法律、法规、规章的规定，落实入职报告和准入查询制度；
分句条件义务
-/
def check_a5c2b52a8d2a_16 : Branch := ⟨.d, "密切接触女性未成年人的单位在招聘工作人员时", "", "依照《中华人民共和国未成年人保护法》等法律、法规、规章的规定，落实入职报告和准入查询制度", ""⟩
theorem rule_a5c2b52a8d2a_16 (e) :
    evaluate check_a5c2b52a8d2a_16 e = .opposed ↔ Violated check_a5c2b52a8d2a_16 e :=
  conflict_iff _ _
example : tests check_a5c2b52a8d2a_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文节选
第三十八条（节选）　发现存在违反法律、法规和国家政策规定、侵害妇女合法权益的，应当责令改正。
分句条件义务
-/
def check_a5c2b52a8d2a_38 : Branch := ⟨.d, "发现存在违反法律、法规和国家政策规定、侵害妇女合法权益的", "", "责令改正", ""⟩
theorem rule_a5c2b52a8d2a_38 (e) :
    evaluate check_a5c2b52a8d2a_38 e = .opposed ↔ Violated check_a5c2b52a8d2a_38 e :=
  conflict_iff _ _
example : tests check_a5c2b52a8d2a_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文节选
第四十五条（节选）　有关部门接到控告或者检举后，应当依法及时处理，并为控告人、检举人保密。
条件下的两项义务
-/
def check_a5c2b52a8d2a_45 : Branch := ⟨.dd, "有关部门接到控告或者检举后", "", "依法及时处理", "为控告人、检举人保密"⟩
theorem rule_a5c2b52a8d2a_45 (e) :
    evaluate check_a5c2b52a8d2a_45 e = .opposed ↔ Violated check_a5c2b52a8d2a_45 e :=
  conflict_iff _ _
example : tests check_a5c2b52a8d2a_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文节选
第四十七条（节选）　被约谈单位拒不参加约谈或者约谈后拒不纠正的，人力资源社会保障部门应当依法查处，并向被约谈单位的主管部门通报。
条件下的两项义务
-/
def check_a5c2b52a8d2a_47 : Branch := ⟨.dd, "被约谈单位拒不参加约谈或者约谈后拒不纠正的", "人力资源社会保障部门", "依法查处", "向被约谈单位的主管部门通报"⟩
theorem rule_a5c2b52a8d2a_47 (e) :
    evaluate check_a5c2b52a8d2a_47 e = .opposed ↔ Violated check_a5c2b52a8d2a_47 e :=
  conflict_iff _ _
example : tests check_a5c2b52a8d2a_47 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第十四条（节选）　已建成的居民住宅区未按规定配套建设幼儿园的，县（市、区）人民政府应当在国家和省规定的期限内，采取置换、购置、改造、租赁等方式予以解决。
分句条件义务
-/
def check_0c1cdcfae74b_14 : Branch := ⟨.d, "已建成的居民住宅区未按规定配套建设幼儿园的", "县（市、区）人民政府", "在国家和省规定的期限内，采取置换、购置、改造、租赁等方式予以解决", ""⟩
theorem rule_0c1cdcfae74b_14 (e) :
    evaluate check_0c1cdcfae74b_14 e = .opposed ↔ Violated check_0c1cdcfae74b_14 e :=
  conflict_iff _ _
example : tests check_0c1cdcfae74b_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第十九条（节选）　不同意筹设的，应当书面说明理由。
分句条件义务
-/
def check_0c1cdcfae74b_19 : Branch := ⟨.d, "不同意筹设的", "", "书面说明理由", ""⟩
theorem rule_0c1cdcfae74b_19 (e) :
    evaluate check_0c1cdcfae74b_19 e = .opposed ↔ Violated check_0c1cdcfae74b_19 e :=
  conflict_iff _ _
example : tests check_0c1cdcfae74b_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第二十四条（节选）　幼儿园工作人员应当爱护和平等对待学龄前儿童，不得虐待、歧视、体罚、变相体罚、侮辱学龄前儿童或者实施其他损害学龄前儿童身心健康的行为；
义务与禁止
-/
def check_0c1cdcfae74b_24 : Branch := ⟨.db, "", "幼儿园工作人员", "爱护和平等对待学龄前儿童", "虐待、歧视、体罚、变相体罚、侮辱学龄前儿童或者实施其他损害学龄前儿童身心健康的行为"⟩
theorem rule_0c1cdcfae74b_24 (e) :
    evaluate check_0c1cdcfae74b_24 e = .opposed ↔ Violated check_0c1cdcfae74b_24 e :=
  conflict_iff _ _
example : tests check_0c1cdcfae74b_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第三十八条（节选）　发现事故隐患的，应当及时处理。
分句条件义务
-/
def check_b5167ffa0dff_38 : Branch := ⟨.d, "发现事故隐患的", "", "及时处理", ""⟩
theorem rule_b5167ffa0dff_38 (e) :
    evaluate check_b5167ffa0dff_38 e = .opposed ↔ Violated check_b5167ffa0dff_38 e :=
  conflict_iff _ _
example : tests check_b5167ffa0dff_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文节选
第三条（节选）　任何组织或者个人不得强制公民信仰宗教或者不信仰宗教，不得歧视信仰宗教的公民或者不信仰宗教的公民。
两项禁止
-/
def check_438661073c0e_3 : Branch := ⟨.bb, "", "任何组织或者个人", "强制公民信仰宗教或者不信仰宗教", "歧视信仰宗教的公民或者不信仰宗教的公民"⟩
theorem rule_438661073c0e_3 (e) :
    evaluate check_438661073c0e_3 e = .opposed ↔ Violated check_438661073c0e_3 e :=
  conflict_iff _ _
example : tests check_438661073c0e_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文节选
第五条（节选）　发现利用宗教干预基层公共事务或者其他违法宗教活动的，应当及时向当地人民政府报告。
分句条件义务
-/
def check_438661073c0e_5 : Branch := ⟨.d, "发现利用宗教干预基层公共事务或者其他违法宗教活动的", "", "及时向当地人民政府报告", ""⟩
theorem rule_438661073c0e_5 (e) :
    evaluate check_438661073c0e_5 e = .opposed ↔ Violated check_438661073c0e_5 e :=
  conflict_iff _ _
example : tests check_438661073c0e_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文节选
第十一条（节选）　三个月以下的，应当按照规定报相应宗教事务部门备案。
分句条件义务
-/
def check_438661073c0e_11 : Branch := ⟨.d, "三个月以下的", "", "按照规定报相应宗教事务部门备案", ""⟩
theorem rule_438661073c0e_11 (e) :
    evaluate check_438661073c0e_11 e = .opposed ↔ Violated check_438661073c0e_11 e :=
  conflict_iff _ _
example : tests check_438661073c0e_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文节选
第十八条（节选）　宗教团体未按规定办理注销登记手续的，登记管理机关应当告知其在规定期限内依法办理；
分句条件义务
-/
def check_438661073c0e_18 : Branch := ⟨.d, "宗教团体未按规定办理注销登记手续的", "登记管理机关", "告知其在规定期限内依法办理", ""⟩
theorem rule_438661073c0e_18 (e) :
    evaluate check_438661073c0e_18 e = .opposed ↔ Violated check_438661073c0e_18 e :=
  conflict_iff _ _
example : tests check_438661073c0e_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文节选
第二十四条（节选）　宗教团体、宗教院校和寺观教堂编印、发送宗教内部资料性出版物的，应当按照国家有关规定报省宗教事务部门批准，并取得省出版行政部门核发的准印证。
条件下的两项义务
-/
def check_438661073c0e_24 : Branch := ⟨.dd, "宗教团体、宗教院校和寺观教堂编印、发送宗教内部资料性出版物的", "", "按照国家有关规定报省宗教事务部门批准", "取得省出版行政部门核发的准印证"⟩
theorem rule_438661073c0e_24 (e) :
    evaluate check_438661073c0e_24 e = .opposed ↔ Violated check_438661073c0e_24 e :=
  conflict_iff _ _
example : tests check_438661073c0e_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文节选
第二十九条（节选）　宗教团体、宗教院校、宗教活动场所违反国家安全、国土空间规划、建设、消防、治安管理、出版、文物保护、环境保护等法律、法规规定的，有关部门应当依法查处，宗教事务部门予以配合。
分句条件义务
-/
def check_438661073c0e_29 : Branch := ⟨.d, "宗教团体、宗教院校、宗教活动场所违反国家安全、国土空间规划、建设、消防、治安管理、出版、文物保护、环境保护等法律、法规规定的", "有关部门", "依法查处，宗教事务部门予以配合", ""⟩
theorem rule_438661073c0e_29 (e) :
    evaluate check_438661073c0e_29 e = .opposed ↔ Violated check_438661073c0e_29 e :=
  conflict_iff _ _
example : tests check_438661073c0e_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a
原文节选
第六条（节选）　任何单位和个人不得侵占、挪用或者截留人民防空经费，不得擅自减收、免收人民防空经费。
两项禁止
-/
def check_c32c259efb03_6 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、挪用或者截留人民防空经费", "擅自减收、免收人民防空经费"⟩
theorem rule_c32c259efb03_6 (e) :
    evaluate check_c32c259efb03_6 e = .opposed ↔ Violated check_c32c259efb03_6 e :=
  conflict_iff _ _
example : tests check_c32c259efb03_6 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第十六条（节选）　确有正当理由不能按期交回的，应当自户口迁移之日起一年内交回；
分句条件义务
-/
def check_368ae3638870_16 : Branch := ⟨.d, "确有正当理由不能按期交回的", "", "自户口迁移之日起一年内交回", ""⟩
theorem rule_368ae3638870_16 (e) :
    evaluate check_368ae3638870_16 e = .opposed ↔ Violated check_368ae3638870_16 e :=
  conflict_iff _ _
example : tests check_368ae3638870_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第十六条（节选）　电信业务经营者办理新用户电话卡入网业务时，应当对开通境外短消息、电话接收接听服务进行反电信网络诈骗风险提示；
分句条件义务
-/
def check_45d0e196758b_16 : Branch := ⟨.d, "电信业务经营者办理新用户电话卡入网业务时", "", "对开通境外短消息、电话接收接听服务进行反电信网络诈骗风险提示", ""⟩
theorem rule_45d0e196758b_16 (e) :
    evaluate check_45d0e196758b_16 e = .opposed ↔ Violated check_45d0e196758b_16 e :=
  conflict_iff _ _
example : tests check_45d0e196758b_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第十八条（节选）　发现非法安装、使用外联设备的，应当立即处置，并报告公安机关和电信主管部门。
条件下的两项义务
-/
def check_45d0e196758b_18 : Branch := ⟨.dd, "发现非法安装、使用外联设备的", "", "立即处置", "报告公安机关和电信主管部门"⟩
theorem rule_45d0e196758b_18 (e) :
    evaluate check_45d0e196758b_18 e = .opposed ↔ Violated check_45d0e196758b_18 e :=
  conflict_iff _ _
example : tests check_45d0e196758b_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第二十三条（节选）　经核查无法排除异常或者可疑情形的，应当根据风险情况，采取延迟支付结算、限制或者中止有关业务等必要的防范措施。
分句条件义务
-/
def check_45d0e196758b_23 : Branch := ⟨.d, "经核查无法排除异常或者可疑情形的", "", "根据风险情况，采取延迟支付结算、限制或者中止有关业务等必要的防范措施", ""⟩
theorem rule_45d0e196758b_23 (e) :
    evaluate check_45d0e196758b_23 e = .opposed ↔ Violated check_45d0e196758b_23 e :=
  conflict_iff _ _
example : tests check_45d0e196758b_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第八条（节选）　用人单位有会员二十五人以上的，应当建立基层工会委员会；
分句条件义务
-/
def check_685ed0246023_8 : Branch := ⟨.d, "用人单位有会员二十五人以上的", "", "建立基层工会委员会", ""⟩
theorem rule_685ed0246023_8 (e) :
    evaluate check_685ed0246023_8 e = .opposed ↔ Violated check_685ed0246023_8 e :=
  conflict_iff _ _
example : tests check_685ed0246023_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第十一条（节选）　未设专职工会主席的，应当配备工会工作人员。
分句条件义务
-/
def check_685ed0246023_11 : Branch := ⟨.d, "未设专职工会主席的", "", "配备工会工作人员", ""⟩
theorem rule_685ed0246023_11 (e) :
    evaluate check_685ed0246023_11 e = .opposed ↔ Violated check_685ed0246023_11 e :=
  conflict_iff _ _
example : tests check_685ed0246023_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第二十条（节选）　企业、事业单位、社会组织由于生产经营需要延长工作时间的，应当按照《中华人民共和国劳动法》等有关法律、法规规定执行；
分句条件义务
-/
def check_685ed0246023_20 : Branch := ⟨.d, "企业、事业单位、社会组织由于生产经营需要延长工作时间的", "", "按照《中华人民共和国劳动法》等有关法律、法规规定执行", ""⟩
theorem rule_685ed0246023_20 (e) :
    evaluate check_685ed0246023_20 e = .opposed ↔ Violated check_685ed0246023_20 e :=
  conflict_iff _ _
example : tests check_685ed0246023_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第三十七条（节选）　工会组织依法撤销时，应当在上级工会主持下，清理工会财产和经费。
分句条件义务
-/
def check_685ed0246023_37 : Branch := ⟨.d, "工会组织依法撤销时", "", "在上级工会主持下，清理工会财产和经费", ""⟩
theorem rule_685ed0246023_37 (e) :
    evaluate check_685ed0246023_37 e = .opposed ↔ Violated check_685ed0246023_37 e :=
  conflict_iff _ _
example : tests check_685ed0246023_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文节选
第二十四条（节选）　不符合离休、退休条件的，应当为其办理离职手续。
分句条件义务
-/
def check_964c4b0f9b44_24 : Branch := ⟨.d, "不符合离休、退休条件的", "", "为其办理离职手续", ""⟩
theorem rule_964c4b0f9b44_24 (e) :
    evaluate check_964c4b0f9b44_24 e = .opposed ↔ Violated check_964c4b0f9b44_24 e :=
  conflict_iff _ _
example : tests check_964c4b0f9b44_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文节选
第二十五条（节选）　在办理手续期间，不得令其辞职或者退学；
分句条件禁止
-/
def check_964c4b0f9b44_25 : Branch := ⟨.b, "在办理手续期间", "", "令其辞职或者退学", ""⟩
theorem rule_964c4b0f9b44_25 (e) :
    evaluate check_964c4b0f9b44_25 e = .opposed ↔ Violated check_964c4b0f9b44_25 e :=
  conflict_iff _ _
example : tests check_964c4b0f9b44_25 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文节选
第二十六条（节选）　归侨、侨眷因继承或者接受境外亲友的遗产、遗赠或者赠与以及处理其在境外的财产需要办理有关手续的，有关部门应当及时为其办理，并提供必要的帮助。
条件下的两项义务
-/
def check_964c4b0f9b44_26 : Branch := ⟨.dd, "归侨、侨眷因继承或者接受境外亲友的遗产、遗赠或者赠与以及处理其在境外的财产需要办理有关手续的", "有关部门", "及时为其办理", "提供必要的帮助"⟩
theorem rule_964c4b0f9b44_26 (e) :
    evaluate check_964c4b0f9b44_26 e = .opposed ↔ Violated check_964c4b0f9b44_26 e :=
  conflict_iff _ _
example : tests check_964c4b0f9b44_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文节选
第四条（节选）　慈善组织有业务主管单位的，业务主管单位应当对其进行指导、监督。
分句条件义务
-/
def check_1d33ab4920b9_4 : Branch := ⟨.d, "慈善组织有业务主管单位的", "业务主管单位", "对其进行指导、监督", ""⟩
theorem rule_1d33ab4920b9_4 (e) :
    evaluate check_1d33ab4920b9_4 e = .opposed ↔ Violated check_1d33ab4920b9_4 e :=
  conflict_iff _ _
example : tests check_1d33ab4920b9_4 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a77f0e1f2a
原文节选
第十七条（节选）　教师因履行职责受到侮辱、殴打、伤害或者暴力威胁的，公安、司法机关应当对肇事者及时予以查处；
分句条件义务
-/
def check_8862429a8bcc_17 : Branch := ⟨.d, "教师因履行职责受到侮辱、殴打、伤害或者暴力威胁的", "公安、司法机关", "对肇事者及时予以查处", ""⟩
theorem rule_8862429a8bcc_17 (e) :
    evaluate check_8862429a8bcc_17 e = .opposed ↔ Violated check_8862429a8bcc_17 e :=
  conflict_iff _ _
example : tests check_8862429a8bcc_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第四十二条（节选）　侵害村民合法权益的，应当依法给予赔偿。
分句条件义务
-/
def check_d911870738d1_42 : Branch := ⟨.d, "侵害村民合法权益的", "", "依法给予赔偿", ""⟩
theorem rule_d911870738d1_42 (e) :
    evaluate check_d911870738d1_42 e = .opposed ↔ Violated check_d911870738d1_42 e :=
  conflict_iff _ _
example : tests check_d911870738d1_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文节选
第八条（节选）　对格式条款、通知、声明、店堂告示等内容的理解发生争议的，应当按照通常理解予以解释；
分句条件义务
-/
def check_6e24f15f4f76_8 : Branch := ⟨.d, "对格式条款、通知、声明、店堂告示等内容的理解发生争议的", "", "按照通常理解予以解释", ""⟩
theorem rule_6e24f15f4f76_8 (e) :
    evaluate check_6e24f15f4f76_8 e = .opposed ↔ Violated check_6e24f15f4f76_8 e :=
  conflict_iff _ _
example : tests check_6e24f15f4f76_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文节选
第十三条（节选）　经营者因其提供商品或者服务的质量问题依法承担退货或者退款责任时，不得要求消费者退还赠品，不得将赠品、免费服务折价抵扣退款。
条件下的两项禁止
-/
def check_6e24f15f4f76_13 : Branch := ⟨.bb, "经营者因其提供商品或者服务的质量问题依法承担退货或者退款责任时", "", "要求消费者退还赠品", "将赠品、免费服务折价抵扣退款"⟩
theorem rule_6e24f15f4f76_13 (e) :
    evaluate check_6e24f15f4f76_13 e = .opposed ↔ Violated check_6e24f15f4f76_13 e :=
  conflict_iff _ _
example : tests check_6e24f15f4f76_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文节选
第二十二条（节选）　经营者在接收快递物品时，应当事先要求消费者申报物品的实际价值；
分句条件义务
-/
def check_6e24f15f4f76_22 : Branch := ⟨.d, "经营者在接收快递物品时", "", "事先要求消费者申报物品的实际价值", ""⟩
theorem rule_6e24f15f4f76_22 (e) :
    evaluate check_6e24f15f4f76_22 e = .opposed ↔ Violated check_6e24f15f4f76_22 e :=
  conflict_iff _ _
example : tests check_6e24f15f4f76_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768464414a040e
原文节选
第十四条（节选）　血站采集血液前，应当按照规定事先履行告知义务，进行健康状况征询及健康检查。
分句条件义务
-/
def check_652dc64df345_14 : Branch := ⟨.d, "血站采集血液前", "", "按照规定事先履行告知义务，进行健康状况征询及健康检查", ""⟩
theorem rule_652dc64df345_14 (e) :
    evaluate check_652dc64df345_14 e = .opposed ↔ Violated check_652dc64df345_14 e :=
  conflict_iff _ _
example : tests check_652dc64df345_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768464414a040e
原文节选
第十六条（节选）　公民参加献血的，其所在单位应当予以支持，并提供便利条件。
条件下的两项义务
-/
def check_652dc64df345_16 : Branch := ⟨.dd, "公民参加献血的", "其所在单位", "予以支持", "提供便利条件"⟩
theorem rule_652dc64df345_16 (e) :
    evaluate check_652dc64df345_16 e = .opposed ↔ Violated check_652dc64df345_16 e :=
  conflict_iff _ _
example : tests check_652dc64df345_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第二十八条（节选）　未经安全教育、培训的，不得上岗作业。
分句条件禁止
-/
def check_faaa796157c7_28 : Branch := ⟨.b, "未经安全教育、培训的", "", "上岗作业", ""⟩
theorem rule_faaa796157c7_28 (e) :
    evaluate check_faaa796157c7_28 e = .opposed ↔ Violated check_faaa796157c7_28 e :=
  conflict_iff _ _
example : tests check_faaa796157c7_28 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文节选
第十五条（节选）　节能审查主管部门不得以任何形式要求建设单位委托特定机构提供服务，不得向建设单位收取节能审查费用。
两项禁止
-/
def check_c8c53797ea94_15 : Branch := ⟨.bb, "", "节能审查主管部门", "以任何形式要求建设单位委托特定机构提供服务", "向建设单位收取节能审查费用"⟩
theorem rule_c8c53797ea94_15 (e) :
    evaluate check_c8c53797ea94_15 e = .opposed ↔ Violated check_c8c53797ea94_15 e :=
  conflict_iff _ _
example : tests check_c8c53797ea94_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第三十四条（节选）　涉及道路交通安全的，应当征得公安机关交通管理部门同意。
分句条件义务
-/
def check_8466f6c8c5a3_34 : Branch := ⟨.d, "涉及道路交通安全的", "", "征得公安机关交通管理部门同意", ""⟩
theorem rule_8466f6c8c5a3_34 (e) :
    evaluate check_8466f6c8c5a3_34 e = .opposed ↔ Violated check_8466f6c8c5a3_34 e :=
  conflict_iff _ _
example : tests check_8466f6c8c5a3_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第三十七条（节选）　遇有交通警察现场指挥时，应当按照交通警察的指挥通行；
分句条件义务
-/
def check_8466f6c8c5a3_37 : Branch := ⟨.d, "遇有交通警察现场指挥时", "", "按照交通警察的指挥通行", ""⟩
theorem rule_8466f6c8c5a3_37 (e) :
    evaluate check_8466f6c8c5a3_37 e = .opposed ↔ Violated check_8466f6c8c5a3_37 e :=
  conflict_iff _ _
example : tests check_8466f6c8c5a3_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第五十二条（节选）　造成人员伤亡的，应当立即抢救受伤人员并报告医疗急救机构；
分句条件义务
-/
def check_8466f6c8c5a3_52 : Branch := ⟨.d, "造成人员伤亡的", "", "立即抢救受伤人员并报告医疗急救机构", ""⟩
theorem rule_8466f6c8c5a3_52 (e) :
    evaluate check_8466f6c8c5a3_52 e = .opposed ↔ Violated check_8466f6c8c5a3_52 e :=
  conflict_iff _ _
example : tests check_8466f6c8c5a3_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第二十二条（节选）　发现问题的，审计机关应当在阶段性审计报告中要求被审计单位限期整改，并在最终的审计报告中反映已发现问题的整改情况。
条件下的两项义务
-/
def check_0c47ceb99515_22 : Branch := ⟨.dd, "发现问题的", "审计机关", "在阶段性审计报告中要求被审计单位限期整改", "在最终的审计报告中反映已发现问题的整改情况"⟩
theorem rule_0c47ceb99515_22 (e) :
    evaluate check_0c47ceb99515_22 e = .opposed ↔ Violated check_0c47ceb99515_22 e :=
  conflict_iff _ _
example : tests check_0c47ceb99515_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第四十二条（节选）　作为审计处理、处罚证据的，应当进行全面核实。
分句条件义务
-/
def check_0c47ceb99515_42 : Branch := ⟨.d, "作为审计处理、处罚证据的", "", "进行全面核实", ""⟩
theorem rule_0c47ceb99515_42 (e) :
    evaluate check_0c47ceb99515_42 e = .opposed ↔ Violated check_0c47ceb99515_42 e :=
  conflict_iff _ _
example : tests check_0c47ceb99515_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文节选
第二十四条（节选）　家政服务用户拒绝接受服务的，家政服务机构应当退回已收取的居间介绍费等相关费用，并依法赔偿相应损失。
条件下的两项义务
-/
def check_78ffd45f68da_24 : Branch := ⟨.dd, "家政服务用户拒绝接受服务的", "家政服务机构", "退回已收取的居间介绍费等相关费用", "依法赔偿相应损失"⟩
theorem rule_78ffd45f68da_24 (e) :
    evaluate check_78ffd45f68da_24 e = .opposed ↔ Violated check_78ffd45f68da_24 e :=
  conflict_iff _ _
example : tests check_78ffd45f68da_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第五十六条（节选）　就业困难人员从事灵活就业并缴纳社会保险费的，人力资源社会保障部门应当根据其申请，按照不高于个人缴纳的职工基本养老保险费、职工基本医疗保险费的三分之二的标准给予相应社会保险补贴。
分句条件义务
-/
def check_14fe127ce9b8_56 : Branch := ⟨.d, "就业困难人员从事灵活就业并缴纳社会保险费的", "人力资源社会保障部门", "根据其申请，按照不高于个人缴纳的职工基本养老保险费、职工基本医疗保险费的三分之二的标准给予相应社会保险补贴", ""⟩
theorem rule_14fe127ce9b8_56 (e) :
    evaluate check_14fe127ce9b8_56 e = .opposed ↔ Violated check_14fe127ce9b8_56 e :=
  conflict_iff _ _
example : tests check_14fe127ce9b8_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文节选
第六条（节选）　人力资源和社会保障等有关部门对用人单位遵守劳动法律法规情况进行专项检查时，应当邀请同级地方总工会参加；
分句条件义务
-/
def check_27b8b8410cb3_6 : Branch := ⟨.d, "人力资源和社会保障等有关部门对用人单位遵守劳动法律法规情况进行专项检查时", "", "邀请同级地方总工会参加", ""⟩
theorem rule_27b8b8410cb3_6 (e) :
    evaluate check_27b8b8410cb3_6 e = .opposed ↔ Violated check_27b8b8410cb3_6 e :=
  conflict_iff _ _
example : tests check_27b8b8410cb3_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
