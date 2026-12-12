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

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第七条（节选）　确需变更的，应当报原批准机关批准。
分句条件义务
-/
def check_baf467034e26_7 : Branch := ⟨.d, "确需变更的", "", "报原批准机关批准", ""⟩
theorem rule_baf467034e26_7 (e) :
    evaluate check_baf467034e26_7 e = .opposed ↔ Violated check_baf467034e26_7 e :=
  conflict_iff _ _
example : tests check_baf467034e26_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第十一条（节选）　具备供热条件的，供热行政主管部门应当确定供热方式和供热单位，并提出供热分项设计技术要求。
条件下的两项义务
-/
def check_baf467034e26_11 : Branch := ⟨.dd, "具备供热条件的", "供热行政主管部门", "确定供热方式和供热单位", "提出供热分项设计技术要求"⟩
theorem rule_baf467034e26_11 (e) :
    evaluate check_baf467034e26_11 e = .opposed ↔ Violated check_baf467034e26_11 e :=
  conflict_iff _ _
example : tests check_baf467034e26_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第八条（节选）　确需变更的，应当依法报原审批机关批准。
分句条件义务
-/
def check_7604100afbcc_8 : Branch := ⟨.d, "确需变更的", "", "依法报原审批机关批准", ""⟩
theorem rule_7604100afbcc_8 (e) :
    evaluate check_7604100afbcc_8 e = .opposed ↔ Violated check_7604100afbcc_8 e :=
  conflict_iff _ _
example : tests check_7604100afbcc_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第十二条（节选）　按照改变后的使用功能需要配建停车设施或者提高停车位配建标准的，应当按照改变后对应的建设工程项目停车位配建标准，配建停车设施或者增建停车位。
分句条件义务
-/
def check_7604100afbcc_12 : Branch := ⟨.d, "按照改变后的使用功能需要配建停车设施或者提高停车位配建标准的", "", "按照改变后对应的建设工程项目停车位配建标准，配建停车设施或者增建停车位", ""⟩
theorem rule_7604100afbcc_12 (e) :
    evaluate check_7604100afbcc_12 e = .opposed ↔ Violated check_7604100afbcc_12 e :=
  conflict_iff _ _
example : tests check_7604100afbcc_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第十五条（节选）　停车供需矛盾突出、确需设置的，应当符合城市交通管理和市容管理的相关规定，并依法办理相关手续。
条件下的两项义务
-/
def check_7604100afbcc_15 : Branch := ⟨.dd, "停车供需矛盾突出、确需设置的", "", "符合城市交通管理和市容管理的相关规定", "依法办理相关手续"⟩
theorem rule_7604100afbcc_15 (e) :
    evaluate check_7604100afbcc_15 e = .opposed ↔ Violated check_7604100afbcc_15 e :=
  conflict_iff _ _
example : tests check_7604100afbcc_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文节选
第二十四条（节选）　临时禁入区域划定后，应当予以公布，并设置明显的犬只禁入标识。
条件下的两项义务
-/
def check_c99f1a381330_24 : Branch := ⟨.dd, "临时禁入区域划定后", "", "予以公布", "设置明显的犬只禁入标识"⟩
theorem rule_c99f1a381330_24 (e) :
    evaluate check_c99f1a381330_24 e = .opposed ↔ Violated check_c99f1a381330_24 e :=
  conflict_iff _ _
example : tests check_c99f1a381330_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第五十八条（节选）　地方性法规草案经市人民代表大会或者常务委员会通过后，常务委员会法制工作机构应当将报请批准地方性法规的书面报告、地方性法规文本和说明以及审议结果的报告，一并报送省人民代表大会常务委员会。
分句条件义务
-/
def check_deea71102baa_58 : Branch := ⟨.d, "地方性法规草案经市人民代表大会或者常务委员会通过后", "常务委员会法制工作机构", "将报请批准地方性法规的书面报告、地方性法规文本和说明以及审议结果的报告，一并报送省人民代表大会常务委员会", ""⟩
theorem rule_deea71102baa_58 (e) :
    evaluate check_deea71102baa_58 e = .opposed ↔ Violated check_deea71102baa_58 e :=
  conflict_iff _ _
example : tests check_deea71102baa_58 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第二十九条（节选）　市政、通讯、电力、交通等公共设施建设影响城市绿化的，建设单位应当在设计、施工前会同城市绿化行政主管部门或者养护责任单位，确定保护绿化的措施。
分句条件义务
-/
def check_b2c5ca888163_29 : Branch := ⟨.d, "市政、通讯、电力、交通等公共设施建设影响城市绿化的", "建设单位", "在设计、施工前会同城市绿化行政主管部门或者养护责任单位，确定保护绿化的措施", ""⟩
theorem rule_b2c5ca888163_29 (e) :
    evaluate check_b2c5ca888163_29 e = .opposed ↔ Violated check_b2c5ca888163_29 e :=
  conflict_iff _ _
example : tests check_b2c5ca888163_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文节选
第十二条（节选）　市、县（市、区）人民政府在编制大汶口文化遗址及其相关遗存保护规划时，应当广泛听取社会各界的意见，并组织专家论证。
条件下的两项义务
-/
def check_99aad82d84eb_12 : Branch := ⟨.dd, "市、县（市、区）人民政府在编制大汶口文化遗址及其相关遗存保护规划时", "", "广泛听取社会各界的意见", "组织专家论证"⟩
theorem rule_99aad82d84eb_12 (e) :
    evaluate check_99aad82d84eb_12 e = .opposed ↔ Violated check_99aad82d84eb_12 e :=
  conflict_iff _ _
example : tests check_99aad82d84eb_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文节选
第二十一条（节选）　对危害大汶口遗址安全、破坏不可移动文物历史风貌的建筑物、构筑物的，岱岳区人民政府、宁阳县人民政府应当及时调查处理；
分句条件义务
-/
def check_99aad82d84eb_21 : Branch := ⟨.d, "对危害大汶口遗址安全、破坏不可移动文物历史风貌的建筑物、构筑物的", "岱岳区人民政府、宁阳县人民政府", "及时调查处理", ""⟩
theorem rule_99aad82d84eb_21 (e) :
    evaluate check_99aad82d84eb_21 e = .opposed ↔ Violated check_99aad82d84eb_21 e :=
  conflict_iff _ _
example : tests check_99aad82d84eb_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
原文节选
第十三条（节选）　在编制和调整大运河文化遗产保护名录、审批文物保护方案及涉建工程项目等重大事项前，应当听取专家意见，并建立专家意见档案。
条件下的两项义务
-/
def check_ac8b46ac042b_13 : Branch := ⟨.dd, "在编制和调整大运河文化遗产保护名录、审批文物保护方案及涉建工程项目等重大事项前", "", "听取专家意见", "建立专家意见档案"⟩
theorem rule_ac8b46ac042b_13 (e) :
    evaluate check_ac8b46ac042b_13 e = .opposed ↔ Violated check_ac8b46ac042b_13 e :=
  conflict_iff _ _
example : tests check_ac8b46ac042b_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第十六条（节选）　已建成的城镇居住区未配套建设或者建设的配套社区养老服务设施不符合规定要求的，县（市、区）人民政府应当通过新建、改建、购置、置换、租赁等方式配置，并交由民政部门统一管理使用。
条件下的两项义务
-/
def check_640fdb30557a_16 : Branch := ⟨.dd, "已建成的城镇居住区未配套建设或者建设的配套社区养老服务设施不符合规定要求的", "县（市、区）人民政府", "通过新建、改建、购置、置换、租赁等方式配置", "交由民政部门统一管理使用"⟩
theorem rule_640fdb30557a_16 (e) :
    evaluate check_640fdb30557a_16 e = .opposed ↔ Violated check_640fdb30557a_16 e :=
  conflict_iff _ _
example : tests check_640fdb30557a_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第二十二条（节选）　经依法批准改变使用性质或者拆除的，应当按照不低于原有规模和标准就近重建或者置换；
分句条件义务
-/
def check_640fdb30557a_22 : Branch := ⟨.d, "经依法批准改变使用性质或者拆除的", "", "按照不低于原有规模和标准就近重建或者置换", ""⟩
theorem rule_640fdb30557a_22 (e) :
    evaluate check_640fdb30557a_22 e = .opposed ↔ Violated check_640fdb30557a_22 e :=
  conflict_iff _ _
example : tests check_640fdb30557a_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第十六条（节选）　安排志愿者参与可能发生人身危险的志愿服务活动前，应当为志愿者购买相应的人身意外伤害保险；
分句条件义务
-/
def check_bac16612ad55_16 : Branch := ⟨.d, "安排志愿者参与可能发生人身危险的志愿服务活动前", "", "为志愿者购买相应的人身意外伤害保险", ""⟩
theorem rule_bac16612ad55_16 (e) :
    evaluate check_bac16612ad55_16 e = .opposed ↔ Violated check_bac16612ad55_16 e :=
  conflict_iff _ _
example : tests check_bac16612ad55_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第二十条（节选）　招募时，应当说明与志愿服务有关的真实、准确、完整的信息，并告知志愿服务过程中可能出现的风险以及拟采取的保护措施。
条件下的两项义务
-/
def check_bac16612ad55_20 : Branch := ⟨.dd, "招募时", "", "说明与志愿服务有关的真实、准确、完整的信息", "告知志愿服务过程中可能出现的风险以及拟采取的保护措施"⟩
theorem rule_bac16612ad55_20 (e) :
    evaluate check_bac16612ad55_20 e = .opposed ↔ Violated check_bac16612ad55_20 e :=
  conflict_iff _ _
example : tests check_bac16612ad55_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第十七条（节选）　确需变更的，应当经原审批部门批准。
分句条件义务
-/
def check_95b86cd61084_17 : Branch := ⟨.d, "确需变更的", "", "经原审批部门批准", ""⟩
theorem rule_95b86cd61084_17 (e) :
    evaluate check_95b86cd61084_17 e = .opposed ↔ Violated check_95b86cd61084_17 e :=
  conflict_iff _ _
example : tests check_95b86cd61084_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第十九条（节选）　以举牌、摆牌、游走、流动等形式发布户外广告的，不得影响社会公共秩序和市容市貌，不得干扰他人正常生产和生活。
条件下的两项禁止
-/
def check_95b86cd61084_19 : Branch := ⟨.bb, "以举牌、摆牌、游走、流动等形式发布户外广告的", "", "影响社会公共秩序和市容市貌", "干扰他人正常生产和生活"⟩
theorem rule_95b86cd61084_19 (e) :
    evaluate check_95b86cd61084_19 e = .opposed ↔ Violated check_95b86cd61084_19 e :=
  conflict_iff _ _
example : tests check_95b86cd61084_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第三十三条（节选）　因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法依规对企业因此受到的损失给予补偿。
条件下的两项义务
-/
def check_54774c10cd03_33 : Branch := ⟨.dd, "因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "依法依规对企业因此受到的损失给予补偿"⟩
theorem rule_54774c10cd03_33 (e) :
    evaluate check_54774c10cd03_33 e = .opposed ↔ Violated check_54774c10cd03_33 e :=
  conflict_iff _ _
example : tests check_54774c10cd03_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文节选
第二十二条（节选）　被征用的设施和场地损毁的，应当给予补偿。
分句条件义务
-/
def check_64e73dee8304_22 : Branch := ⟨.d, "被征用的设施和场地损毁的", "", "给予补偿", ""⟩
theorem rule_64e73dee8304_22 (e) :
    evaluate check_64e73dee8304_22 e = .opposed ↔ Violated check_64e73dee8304_22 e :=
  conflict_iff _ _
example : tests check_64e73dee8304_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰安市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6293a8d10a38
原文节选
第二十五条（节选）　医疗机构应当对医疗临床用血进行核查，不得将不符合国家规定标准的血液用于临床。
义务与禁止
-/
def check_9d554cd35a04_25 : Branch := ⟨.db, "", "医疗机构", "对医疗临床用血进行核查", "将不符合国家规定标准的血液用于临床"⟩
theorem rule_9d554cd35a04_25 (e) :
    evaluate check_9d554cd35a04_25 e = .opposed ↔ Violated check_9d554cd35a04_25 e :=
  conflict_iff _ _
example : tests check_9d554cd35a04_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第二十条（节选）　确需关闭、闲置或者拆除的，必须经所在地环境卫生主管部门商生态环境主管部门同意后核准，并采取措施防止污染环境。
条件下的两项义务
-/
def check_0b36fc171dda_20 : Branch := ⟨.dd, "确需关闭、闲置或者拆除的", "", "经所在地环境卫生主管部门商生态环境主管部门同意后核准", "采取措施防止污染环境"⟩
theorem rule_0b36fc171dda_20 (e) :
    evaluate check_0b36fc171dda_20 e = .opposed ↔ Violated check_0b36fc171dda_20 e :=
  conflict_iff _ _
example : tests check_0b36fc171dda_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第三十四条（节选）　生活垃圾收集设施确需位于城市道路两侧的，公安机关交通管理等部门应当依法划定收集、运输车辆专用停车泊位；
分句条件义务
-/
def check_0b36fc171dda_34 : Branch := ⟨.d, "生活垃圾收集设施确需位于城市道路两侧的", "公安机关交通管理等部门", "依法划定收集、运输车辆专用停车泊位", ""⟩
theorem rule_0b36fc171dda_34 (e) :
    evaluate check_0b36fc171dda_34 e = .opposed ↔ Violated check_0b36fc171dda_34 e :=
  conflict_iff _ _
example : tests check_0b36fc171dda_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第三十四条（节选）　确需进入的，应当按照泰山景区管委会规定的路线行驶，并在指定的地点停放。
条件下的两项义务
-/
def check_5d28ef99fd9b_34 : Branch := ⟨.dd, "确需进入的", "", "按照泰山景区管委会规定的路线行驶", "在指定的地点停放"⟩
theorem rule_5d28ef99fd9b_34 (e) :
    evaluate check_5d28ef99fd9b_34 e = .opposed ↔ Violated check_5d28ef99fd9b_34 e :=
  conflict_iff _ _
example : tests check_5d28ef99fd9b_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
