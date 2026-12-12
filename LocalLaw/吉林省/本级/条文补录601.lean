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

/- 《吉林伊通火山群国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016850625e340c86
原文节选
第十三条（节选）　已造成损害的，应当限期治理。
分句条件义务
-/
def check_812a4f9f750c_13 : Branch := ⟨.d, "已造成损害的", "", "限期治理", ""⟩
theorem rule_812a4f9f750c_13 (e) :
    evaluate check_812a4f9f750c_13 e = .opposed ↔ Violated check_812a4f9f750c_13 e :=
  conflict_iff _ _
example : tests check_812a4f9f750c_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林向海国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba
原文节选
第十一条（节选）　造成损害的，必须采取补救措施。
分句条件义务
-/
def check_a52e78b2d8da_11 : Branch := ⟨.d, "造成损害的", "", "采取补救措施", ""⟩
theorem rule_a52e78b2d8da_11 (e) :
    evaluate check_a52e78b2d8da_11 e = .opposed ↔ Violated check_a52e78b2d8da_11 e :=
  conflict_iff _ _
example : tests check_a52e78b2d8da_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省中医药发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738c2ca3258b1
原文节选
第十二条（节选）　举办中医诊所的，应当符合国家相关标准，并将诊所的名称、地址、诊疗范围、人员配备、开展中医诊疗技术和方法等情况报所在地县级人民政府中医药主管部门备案后即可开展执业活动。
条件下的两项义务
-/
def check_e13ee705a9d1_12 : Branch := ⟨.dd, "举办中医诊所的", "", "符合国家相关标准", "将诊所的名称、地址、诊疗范围、人员配备、开展中医诊疗技术和方法等情况报所在地县级人民政府中医药主管部门备案后即可开展执业活动"⟩
theorem rule_e13ee705a9d1_12 (e) :
    evaluate check_e13ee705a9d1_12 e = .opposed ↔ Violated check_e13ee705a9d1_12 e :=
  conflict_iff _ _
example : tests check_e13ee705a9d1_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第十九条（节选）　质询案以口头答复的，应当由受质询机关负责人到会答复；
分句条件义务
-/
def check_337714c0de42_19 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关负责人到会答复", ""⟩
theorem rule_337714c0de42_19 (e) :
    evaluate check_337714c0de42_19 e = .opposed ↔ Violated check_337714c0de42_19 e :=
  conflict_iff _ _
example : tests check_337714c0de42_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第二十四条（节选）　经营者通过网络销售人参及其产品的，应当标明真实的产品名称、产地、品类等基本信息，不得通过虚构人参的品类和生长环境、夸大产品等级和网络交易成交量、展示虚假检验检测证明或者鉴定证书等行为误导和欺骗消费者。
条件下的义务与禁止
-/
def check_2e4d9cf7473b_24 : Branch := ⟨.db, "经营者通过网络销售人参及其产品的", "", "标明真实的产品名称、产地、品类等基本信息", "通过虚构人参的品类和生长环境、夸大产品等级和网络交易成交量、展示虚假检验检测证明或者鉴定证书等行为误导和欺骗消费者"⟩
theorem rule_2e4d9cf7473b_24 (e) :
    evaluate check_2e4d9cf7473b_24 e = .opposed ↔ Violated check_2e4d9cf7473b_24 e :=
  conflict_iff _ _
example : tests check_2e4d9cf7473b_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第二十六条（节选）　人参及其产品集中交易市场的开办者或者主办者发现经营者有违法行为的，应当及时制止，并立即将有关情况报告辖区市场监督管理部门处理。
条件下的两项义务
-/
def check_2e4d9cf7473b_26 : Branch := ⟨.dd, "人参及其产品集中交易市场的开办者或者主办者发现经营者有违法行为的", "", "及时制止", "立即将有关情况报告辖区市场监督管理部门处理"⟩
theorem rule_2e4d9cf7473b_26 (e) :
    evaluate check_2e4d9cf7473b_26 e = .opposed ↔ Violated check_2e4d9cf7473b_26 e :=
  conflict_iff _ _
example : tests check_2e4d9cf7473b_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第二十三条（节选）　主办单位答复代表时，应当向代表说明相关协办单位的办理意见；
分句条件义务
-/
def check_94d34cf9a1e6_23 : Branch := ⟨.d, "主办单位答复代表时", "", "向代表说明相关协办单位的办理意见", ""⟩
theorem rule_94d34cf9a1e6_23 (e) :
    evaluate check_94d34cf9a1e6_23 e = .opposed ↔ Violated check_94d34cf9a1e6_23 e :=
  conflict_iff _ _
example : tests check_94d34cf9a1e6_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第二十七条（节选）　代表收到承办单位办理代表建议、批评和意见答复后，应当实事求是作出评价，并及时反馈省人大常委会代表工作委员会。
条件下的两项义务
-/
def check_94d34cf9a1e6_27 : Branch := ⟨.dd, "代表收到承办单位办理代表建议、批评和意见答复后", "", "实事求是作出评价", "及时反馈省人大常委会代表工作委员会"⟩
theorem rule_94d34cf9a1e6_27 (e) :
    evaluate check_94d34cf9a1e6_27 e = .opposed ↔ Violated check_94d34cf9a1e6_27 e :=
  conflict_iff _ _
example : tests check_94d34cf9a1e6_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第十五条（节选）　撤销、批准罢免职务的，应当附调查和结论材料。
分句条件义务
-/
def check_9dd387639822_15 : Branch := ⟨.d, "撤销、批准罢免职务的", "", "附调查和结论材料", ""⟩
theorem rule_9dd387639822_15 (e) :
    evaluate check_9dd387639822_15 e = .opposed ↔ Violated check_9dd387639822_15 e :=
  conflict_iff _ _
example : tests check_9dd387639822_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第十六条（节选）　不提请常务委员会会议审议的，应当向常务委员会会议报告或者向提案人说明。
分句条件义务
-/
def check_f38deb8c9401_16 : Branch := ⟨.d, "不提请常务委员会会议审议的", "", "向常务委员会会议报告或者向提案人说明", ""⟩
theorem rule_f38deb8c9401_16 (e) :
    evaluate check_f38deb8c9401_16 e = .opposed ↔ Violated check_f38deb8c9401_16 e :=
  conflict_iff _ _
example : tests check_f38deb8c9401_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第三十七条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_f38deb8c9401_37 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_f38deb8c9401_37 (e) :
    evaluate check_f38deb8c9401_37 e = .opposed ↔ Violated check_f38deb8c9401_37 e :=
  conflict_iff _ _
example : tests check_f38deb8c9401_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第五十八条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_d63fdf5fb53d_58 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_d63fdf5fb53d_58 (e) :
    evaluate check_d63fdf5fb53d_58 e = .opposed ↔ Violated check_d63fdf5fb53d_58 e :=
  conflict_iff _ _
example : tests check_d63fdf5fb53d_58 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第四十二条（节选）　企业选择线下申报的，审批机关应当予以受理，并协助企业录入在线平台。
条件下的两项义务
-/
def check_f3f86511181f_42 : Branch := ⟨.dd, "企业选择线下申报的", "审批机关", "予以受理", "协助企业录入在线平台"⟩
theorem rule_f3f86511181f_42 (e) :
    evaluate check_f3f86511181f_42 e = .opposed ↔ Violated check_f3f86511181f_42 e :=
  conflict_iff _ _
example : tests check_f3f86511181f_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第六十四条（节选）　各级人民政府和有关部门在公共资源交易、招商引资、人才引进、政府与社会资本合作、产业扶持、投资融资、涉企收费等领域出现失信行为的，应当按照国家有关规定将其纳入信用记录，限制其申请各类财政性资金和项目、试点示范、评先评优。
分句条件义务
-/
def check_f3f86511181f_64 : Branch := ⟨.d, "各级人民政府和有关部门在公共资源交易、招商引资、人才引进、政府与社会资本合作、产业扶持、投资融资、涉企收费等领域出现失信行为的", "", "按照国家有关规定将其纳入信用记录，限制其申请各类财政性资金和项目、试点示范、评先评优", ""⟩
theorem rule_f3f86511181f_64 (e) :
    evaluate check_f3f86511181f_64 e = .opposed ↔ Violated check_f3f86511181f_64 e :=
  conflict_iff _ _
example : tests check_f3f86511181f_64 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第八十条（节选）　确需实施行政强制的，应当尽可能减少对经营主体正常生产经营活动的影响。
分句条件义务
-/
def check_f3f86511181f_80 : Branch := ⟨.d, "确需实施行政强制的", "", "尽可能减少对经营主体正常生产经营活动的影响", ""⟩
theorem rule_f3f86511181f_80 (e) :
    evaluate check_f3f86511181f_80 e = .opposed ↔ Violated check_f3f86511181f_80 e :=
  conflict_iff _ _
example : tests check_f3f86511181f_80 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第八十六条（节选）　行政机关能够依法直接处理或者通过调解方式化解纠纷的，应当及时处理，不得拒绝申请。
条件下的义务与禁止
-/
def check_f3f86511181f_86 : Branch := ⟨.db, "行政机关能够依法直接处理或者通过调解方式化解纠纷的", "", "及时处理", "拒绝申请"⟩
theorem rule_f3f86511181f_86 (e) :
    evaluate check_f3f86511181f_86 e = .opposed ↔ Violated check_f3f86511181f_86 e :=
  conflict_iff _ _
example : tests check_f3f86511181f_86 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第五十五条（节选）　各级人民政府及其有关部门应当履行在招商引资、与社会资本合作等活动中与中小企业依法签订的各类合同，不得以政府换届、领导人员更替等理由违约。
义务与禁止
-/
def check_29f2b5dcb97a_55 : Branch := ⟨.db, "", "各级人民政府及其有关部门", "履行在招商引资、与社会资本合作等活动中与中小企业依法签订的各类合同", "以政府换届、领导人员更替等理由违约"⟩
theorem rule_29f2b5dcb97a_55 (e) :
    evaluate check_29f2b5dcb97a_55 e = .opposed ↔ Violated check_29f2b5dcb97a_55 e :=
  conflict_iff _ _
example : tests check_29f2b5dcb97a_55 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省促进科技企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2ed4632d2
原文节选
第十九条（节选）　给他人造成损失的，应当依法赔偿。
分句条件义务
-/
def check_8abb7fa66e9d_19 : Branch := ⟨.d, "给他人造成损失的", "", "依法赔偿", ""⟩
theorem rule_8abb7fa66e9d_19 (e) :
    evaluate check_8abb7fa66e9d_19 e = .opposed ↔ Violated check_8abb7fa66e9d_19 e :=
  conflict_iff _ _
example : tests check_8abb7fa66e9d_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第二十九条（节选）　科技成果转化服务机构应当遵循公正、客观的原则对科技成果进行检测和价值评估，不得提供虚假的检测结果信息或者评估证明。
义务与禁止
-/
def check_4624ad00a18e_29 : Branch := ⟨.db, "", "科技成果转化服务机构", "遵循公正、客观的原则对科技成果进行检测和价值评估", "提供虚假的检测结果信息或者评估证明"⟩
theorem rule_4624ad00a18e_29 (e) :
    evaluate check_4624ad00a18e_29 e = .opposed ↔ Violated check_4624ad00a18e_29 e :=
  conflict_iff _ _
example : tests check_4624ad00a18e_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第二十三条（节选）　任何单位和个人不得擅自改变全民健身设施的建设项目和功能，不得缩小其建设规模和降低其用地指标。
两项禁止
-/
def check_1924b68527be_23 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变全民健身设施的建设项目和功能", "缩小其建设规模和降低其用地指标"⟩
theorem rule_1924b68527be_23 (e) :
    evaluate check_1924b68527be_23 e = .opposed ↔ Violated check_1924b68527be_23 e :=
  conflict_iff _ _
example : tests check_1924b68527be_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第四十三条（节选）　《高危体育项目经营许可证》遗失的，应当向原发证机关提交书面报告，申请补办《高危体育项目经营许可证》。
分句条件义务
-/
def check_1924b68527be_43 : Branch := ⟨.d, "《高危体育项目经营许可证》遗失的", "", "向原发证机关提交书面报告，申请补办《高危体育项目经营许可证》", ""⟩
theorem rule_1924b68527be_43 (e) :
    evaluate check_1924b68527be_43 e = .opposed ↔ Violated check_1924b68527be_43 e :=
  conflict_iff _ _
example : tests check_1924b68527be_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a215543401142
原文节选
第二十五条（节选）　公共文化设施开放或者提供培训服务等收取费用的，应当报经县级以上人民政府有关部门批准；
分句条件义务
-/
def check_46c110c3a547_25 : Branch := ⟨.d, "公共文化设施开放或者提供培训服务等收取费用的", "", "报经县级以上人民政府有关部门批准", ""⟩
theorem rule_46c110c3a547_25 (e) :
    evaluate check_46c110c3a547_25 e = .opposed ↔ Violated check_46c110c3a547_25 e :=
  conflict_iff _ _
example : tests check_46c110c3a547_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第二十四条（节选）　公证机构受理公证申请后，应当告知当事人申请公证事项的法律意义和可能产生的法律后果，并将告知内容记录存档。
条件下的两项义务
-/
def check_250f28f7f8c9_24 : Branch := ⟨.dd, "公证机构受理公证申请后", "", "告知当事人申请公证事项的法律意义和可能产生的法律后果", "将告知内容记录存档"⟩
theorem rule_250f28f7f8c9_24 (e) :
    evaluate check_250f28f7f8c9_24 e = .opposed ↔ Violated check_250f28f7f8c9_24 e :=
  conflict_iff _ _
example : tests check_250f28f7f8c9_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第二十五条（节选）　公证机构收到当事人提出的公证申请后，应当在三个工作日内决定是否受理；
分句条件义务
-/
def check_250f28f7f8c9_25 : Branch := ⟨.d, "公证机构收到当事人提出的公证申请后", "", "在三个工作日内决定是否受理", ""⟩
theorem rule_250f28f7f8c9_25 (e) :
    evaluate check_250f28f7f8c9_25 e = .opposed ↔ Violated check_250f28f7f8c9_25 e :=
  conflict_iff _ _
example : tests check_250f28f7f8c9_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第五十一条（节选）　不能就地处理的，应当就近处理。
分句条件义务
-/
def check_7a7bb120f123_51 : Branch := ⟨.d, "不能就地处理的", "", "就近处理", ""⟩
theorem rule_7a7bb120f123_51 (e) :
    evaluate check_7a7bb120f123_51 e = .opposed ↔ Violated check_7a7bb120f123_51 e :=
  conflict_iff _ _
example : tests check_7a7bb120f123_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第七十一条（节选）　协商不成的，应当通过仲裁或者民事诉讼解决。
分句条件义务
-/
def check_7a7bb120f123_71 : Branch := ⟨.d, "协商不成的", "", "通过仲裁或者民事诉讼解决", ""⟩
theorem rule_7a7bb120f123_71 (e) :
    evaluate check_7a7bb120f123_71 e = .opposed ↔ Violated check_7a7bb120f123_71 e :=
  conflict_iff _ _
example : tests check_7a7bb120f123_71 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第二十八条（节选）　情况严重的，应当书面要求施工单位暂时停止施工，并及时书面报告建设单位；
条件下的两项义务
-/
def check_67bb7440d11e_28 : Branch := ⟨.dd, "情况严重的", "", "书面要求施工单位暂时停止施工", "及时书面报告建设单位"⟩
theorem rule_67bb7440d11e_28 (e) :
    evaluate check_67bb7440d11e_28 e = .opposed ↔ Violated check_67bb7440d11e_28 e :=
  conflict_iff _ _
example : tests check_67bb7440d11e_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第四十三条（节选）　试验检测单位设立工地试验室、第三方中心试验室、桥梁隧道监控量测室、桩基检测室、隧道检测室、桥梁荷载试验室、机电检测试验室等现场试验检测机构的，应当确保现场试验检测机构的人员、设备、环境等条件满足相关要求，并向负责项目监管的交通运输主管部门备案。
条件下的两项义务
-/
def check_67bb7440d11e_43 : Branch := ⟨.dd, "试验检测单位设立工地试验室、第三方中心试验室、桥梁隧道监控量测室、桩基检测室、隧道检测室、桥梁荷载试验室、机电检测试验室等现场试验检测机构的", "", "确保现场试验检测机构的人员、设备、环境等条件满足相关要求", "向负责项目监管的交通运输主管部门备案"⟩
theorem rule_67bb7440d11e_43 (e) :
    evaluate check_67bb7440d11e_43 e = .opposed ↔ Violated check_67bb7440d11e_43 e :=
  conflict_iff _ _
example : tests check_67bb7440d11e_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第四十七条（节选）　有关单位和人员应当配合交通运输主管部门依法履行监督检查职责，不得拒绝、阻挠。
义务与禁止
-/
def check_67bb7440d11e_47 : Branch := ⟨.db, "", "有关单位和人员", "配合交通运输主管部门依法履行监督检查职责", "拒绝、阻挠"⟩
theorem rule_67bb7440d11e_47 (e) :
    evaluate check_67bb7440d11e_47 e = .opposed ↔ Violated check_67bb7440d11e_47 e :=
  conflict_iff _ _
example : tests check_67bb7440d11e_47 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第四十八条（节选）　被检查单位的负责人拒绝签字的，监督检查人员应当将情况记录在案，并向本部门负责人报告。
条件下的两项义务
-/
def check_67bb7440d11e_48 : Branch := ⟨.dd, "被检查单位的负责人拒绝签字的", "监督检查人员", "将情况记录在案", "向本部门负责人报告"⟩
theorem rule_67bb7440d11e_48 (e) :
    evaluate check_67bb7440d11e_48 e = .opposed ↔ Violated check_67bb7440d11e_48 e :=
  conflict_iff _ _
example : tests check_67bb7440d11e_48 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第十一条（节选）　给农业机械使用者造成农业生产损失或者其他损失的，应当依法赔偿损失。
分句条件义务
-/
def check_5659c0141131_11 : Branch := ⟨.d, "给农业机械使用者造成农业生产损失或者其他损失的", "", "依法赔偿损失", ""⟩
theorem rule_5659c0141131_11 (e) :
    evaluate check_5659c0141131_11 e = .opposed ↔ Violated check_5659c0141131_11 e :=
  conflict_iff _ _
example : tests check_5659c0141131_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第四十四条（节选）　作业质量不符合标准或者约定的，应当返工重新作业；
分句条件义务
-/
def check_5659c0141131_44 : Branch := ⟨.d, "作业质量不符合标准或者约定的", "", "返工重新作业", ""⟩
theorem rule_5659c0141131_44 (e) :
    evaluate check_5659c0141131_44 e = .opposed ↔ Violated check_5659c0141131_44 e :=
  conflict_iff _ _
example : tests check_5659c0141131_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第二十五条（节选）　县级人民政府交通运输主管部门在监督检查中通过现场检测、受理举报等方式发现车辆有超限行为的，应当就地处理；
分句条件义务
-/
def check_2bc483dbde76_25 : Branch := ⟨.d, "县级人民政府交通运输主管部门在监督检查中通过现场检测、受理举报等方式发现车辆有超限行为的", "", "就地处理", ""⟩
theorem rule_2bc483dbde76_25 (e) :
    evaluate check_2bc483dbde76_25 e = .opposed ↔ Violated check_2bc483dbde76_25 e :=
  conflict_iff _ _
example : tests check_2bc483dbde76_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第二十四条（节选）　暂不能退还的，用地单位应当按照当地机动地承包收费标准向集体经济组织缴纳费用。
分句条件义务
-/
def check_a225ee1f527c_24 : Branch := ⟨.d, "暂不能退还的", "用地单位", "按照当地机动地承包收费标准向集体经济组织缴纳费用", ""⟩
theorem rule_a225ee1f527c_24 (e) :
    evaluate check_a225ee1f527c_24 e = .opposed ↔ Violated check_a225ee1f527c_24 e :=
  conflict_iff _ _
example : tests check_a225ee1f527c_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第八条（节选）　任何组织和个人不得拒绝、阻碍农村审计人员依法执行职务，不得打击报复农村审计人员。
两项禁止
-/
def check_533c0384460f_8 : Branch := ⟨.bb, "", "任何组织和个人", "拒绝、阻碍农村审计人员依法执行职务", "打击报复农村审计人员"⟩
theorem rule_533c0384460f_8 (e) :
    evaluate check_533c0384460f_8 e = .opposed ↔ Violated check_533c0384460f_8 e :=
  conflict_iff _ _
example : tests check_533c0384460f_8 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第四十一条（节选）　被审计单位和个人不执行审计处理决定的，农村审计机构应当责令限期执行；
分句条件义务
-/
def check_533c0384460f_41 : Branch := ⟨.d, "被审计单位和个人不执行审计处理决定的", "农村审计机构", "责令限期执行", ""⟩
theorem rule_533c0384460f_41 (e) :
    evaluate check_533c0384460f_41 e = .opposed ↔ Violated check_533c0384460f_41 e :=
  conflict_iff _ _
example : tests check_533c0384460f_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第二十条（节选）　承包合同管理机关对于发包方违反第十九条规定的，应当责令其限期改正，并对责任人给予批评教育。
条件下的两项义务
-/
def check_4d9ebb1a4ac5_20 : Branch := ⟨.dd, "承包合同管理机关对于发包方违反第十九条规定的", "", "责令其限期改正", "对责任人给予批评教育"⟩
theorem rule_4d9ebb1a4ac5_20 (e) :
    evaluate check_4d9ebb1a4ac5_20 e = .opposed ↔ Violated check_4d9ebb1a4ac5_20 e :=
  conflict_iff _ _
example : tests check_4d9ebb1a4ac5_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第二十八条（节选）　集体资产转为国有或其他单位所有的，国有或其他单位必须按等价交换的原则，按评估价格补偿集体经济组织所投入的资产价款。
分句条件义务
-/
def check_4837add5bd72_28 : Branch := ⟨.d, "集体资产转为国有或其他单位所有的", "国有或其他单位", "按等价交换的原则，按评估价格补偿集体经济组织所投入的资产价款", ""⟩
theorem rule_4837add5bd72_28 (e) :
    evaluate check_4837add5bd72_28 e = .opposed ↔ Violated check_4837add5bd72_28 e :=
  conflict_iff _ _
example : tests check_4837add5bd72_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第二十四条（节选）　农民专业合作社与其成员之间发生纠纷的，应当依照章程和有关约定协商解决；
分句条件义务
-/
def check_9b3e29d2d188_24 : Branch := ⟨.d, "农民专业合作社与其成员之间发生纠纷的", "", "依照章程和有关约定协商解决", ""⟩
theorem rule_9b3e29d2d188_24 (e) :
    evaluate check_9b3e29d2d188_24 e = .opposed ↔ Violated check_9b3e29d2d188_24 e :=
  conflict_iff _ _
example : tests check_9b3e29d2d188_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文节选
第十七条（节选）　劳动保障主管部门在监督检查中发现用人单位、就业中介服务机构有违反劳动保障法律、法规行为的，应当予以立案，并进行调查处理。
条件下的两项义务
-/
def check_83574a9fca6b_17 : Branch := ⟨.dd, "劳动保障主管部门在监督检查中发现用人单位、就业中介服务机构有违反劳动保障法律、法规行为的", "", "予以立案", "进行调查处理"⟩
theorem rule_83574a9fca6b_17 (e) :
    evaluate check_83574a9fca6b_17 e = .opposed ↔ Violated check_83574a9fca6b_17 e :=
  conflict_iff _ _
example : tests check_83574a9fca6b_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文节选
第二十五条（节选）　任何用人单位、就业中介服务机构不得拒绝、阻碍劳动保障监察人员执行公务，不得隐瞒事实真相、出具伪证、隐匿和毁灭有关证据。
两项禁止
-/
def check_83574a9fca6b_25 : Branch := ⟨.bb, "", "任何用人单位、就业中介服务机构", "拒绝、阻碍劳动保障监察人员执行公务", "隐瞒事实真相、出具伪证、隐匿和毁灭有关证据"⟩
theorem rule_83574a9fca6b_25 (e) :
    evaluate check_83574a9fca6b_25 e = .opposed ↔ Violated check_83574a9fca6b_25 e :=
  conflict_iff _ _
example : tests check_83574a9fca6b_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文节选
第二十六条（节选）　给劳动者造成损害的，应当承担赔偿责任。
分句条件义务
-/
def check_83574a9fca6b_26 : Branch := ⟨.d, "给劳动者造成损害的", "", "承担赔偿责任", ""⟩
theorem rule_83574a9fca6b_26 (e) :
    evaluate check_83574a9fca6b_26 e = .opposed ↔ Violated check_83574a9fca6b_26 e :=
  conflict_iff _ _
example : tests check_83574a9fca6b_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文节选
第二十八条（节选）　对女职工或者未成年工造成损害的，应当承担赔偿责任。
分句条件义务
-/
def check_83574a9fca6b_28 : Branch := ⟨.d, "对女职工或者未成年工造成损害的", "", "承担赔偿责任", ""⟩
theorem rule_83574a9fca6b_28 (e) :
    evaluate check_83574a9fca6b_28 e = .opposed ↔ Violated check_83574a9fca6b_28 e :=
  conflict_iff _ _
example : tests check_83574a9fca6b_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第四十三条（节选）　给劳动者造成损害的，应当承担赔偿责任。
分句条件义务
-/
def check_3d8c3a79e706_43 : Branch := ⟨.d, "给劳动者造成损害的", "", "承担赔偿责任", ""⟩
theorem rule_3d8c3a79e706_43 (e) :
    evaluate check_3d8c3a79e706_43 e = .opposed ↔ Violated check_3d8c3a79e706_43 e :=
  conflict_iff _ _
example : tests check_3d8c3a79e706_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第十一条（节选）　博物馆事业发展规划经批准后，不得擅自变更；
分句条件禁止
-/
def check_c585ace03d55_11 : Branch := ⟨.b, "博物馆事业发展规划经批准后", "", "擅自变更", ""⟩
theorem rule_c585ace03d55_11 (e) :
    evaluate check_c585ace03d55_11 e = .opposed ↔ Violated check_c585ace03d55_11 e :=
  conflict_iff _ _
example : tests check_c585ace03d55_11 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第十八条（节选）　任何单位和个人不得擅自拆除博物馆，不得擅自改变博物馆的功能、用途或者妨碍其正常运行。
两项禁止
-/
def check_c585ace03d55_18 : Branch := ⟨.bb, "", "任何单位和个人", "擅自拆除博物馆", "擅自改变博物馆的功能、用途或者妨碍其正常运行"⟩
theorem rule_c585ace03d55_18 (e) :
    evaluate check_c585ace03d55_18 e = .opposed ↔ Violated check_c585ace03d55_18 e :=
  conflict_iff _ _
example : tests check_c585ace03d55_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第二十九条（节选）　重点危险废物集中处置设施、场所退役前，运营单位应当按照国家有关规定对设施、场所采取污染防治措施，开展环境调查、风险评估和治理修复。
分句条件义务
-/
def check_d09ea93f6dae_29 : Branch := ⟨.d, "重点危险废物集中处置设施、场所退役前", "运营单位", "按照国家有关规定对设施、场所采取污染防治措施，开展环境调查、风险评估和治理修复", ""⟩
theorem rule_d09ea93f6dae_29 (e) :
    evaluate check_d09ea93f6dae_29 e = .opposed ↔ Violated check_d09ea93f6dae_29 e :=
  conflict_iff _ _
example : tests check_d09ea93f6dae_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文节选
第十五条（节选）　监护人应当依法履行监护职责，不得实施家庭暴力。
义务与禁止
-/
def check_11c9488d5318_15 : Branch := ⟨.db, "", "监护人", "依法履行监护职责", "实施家庭暴力"⟩
theorem rule_11c9488d5318_15 (e) :
    evaluate check_11c9488d5318_15 e = .opposed ↔ Violated check_11c9488d5318_15 e :=
  conflict_iff _ _
example : tests check_11c9488d5318_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文节选
第十四条（节选）　供电企业确认用户有窃电行为的，应当下达停止窃电通知书，并制止其窃电行为。
条件下的两项义务
-/
def check_43d2f3050348_14 : Branch := ⟨.dd, "供电企业确认用户有窃电行为的", "", "下达停止窃电通知书", "制止其窃电行为"⟩
theorem rule_43d2f3050348_14 (e) :
    evaluate check_43d2f3050348_14 e = .opposed ↔ Violated check_43d2f3050348_14 e :=
  conflict_iff _ _
example : tests check_43d2f3050348_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文节选
第二十四条（节选）　有关管理部门和供电企业对窃电行为认定、处理错误的，应当为当事人恢复名誉；
分句条件义务
-/
def check_43d2f3050348_24 : Branch := ⟨.d, "有关管理部门和供电企业对窃电行为认定、处理错误的", "", "为当事人恢复名誉", ""⟩
theorem rule_43d2f3050348_24 (e) :
    evaluate check_43d2f3050348_24 e = .opposed ↔ Violated check_43d2f3050348_24 e :=
  conflict_iff _ _
example : tests check_43d2f3050348_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第十九条（节选）　立案后，监察人员应当及时调查、收集、调取有关证据。
分句条件义务
-/
def check_f912aa76fab2_19 : Branch := ⟨.d, "立案后", "监察人员", "及时调查、收集、调取有关证据", ""⟩
theorem rule_f912aa76fab2_19 (e) :
    evaluate check_f912aa76fab2_19 e = .opposed ↔ Violated check_f912aa76fab2_19 e :=
  conflict_iff _ _
example : tests check_f912aa76fab2_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第二十九条（节选）　经人民法院审理的，应当附人民法院判决书复印件。
分句条件义务
-/
def check_f912aa76fab2_29 : Branch := ⟨.d, "经人民法院审理的", "", "附人民法院判决书复印件", ""⟩
theorem rule_f912aa76fab2_29 (e) :
    evaluate check_f912aa76fab2_29 e = .opposed ↔ Violated check_f912aa76fab2_29 e :=
  conflict_iff _ _
example : tests check_f912aa76fab2_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第三十一条（节选）　造成损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_f912aa76fab2_31 : Branch := ⟨.d, "造成损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_f912aa76fab2_31 (e) :
    evaluate check_f912aa76fab2_31 e = .opposed ↔ Violated check_f912aa76fab2_31 e :=
  conflict_iff _ _
example : tests check_f912aa76fab2_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第四十三条（节选）　一年以上未动工建设的，应当缴纳土地闲置费；
分句条件义务
-/
def check_818527fe48c0_43 : Branch := ⟨.d, "一年以上未动工建设的", "", "缴纳土地闲置费", ""⟩
theorem rule_818527fe48c0_43 (e) :
    evaluate check_818527fe48c0_43 e = .opposed ↔ Violated check_818527fe48c0_43 e :=
  conflict_iff _ _
example : tests check_818527fe48c0_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第二十二条（节选）　地方金融组织解散的，应当依法成立清算组进行清算，并对未到期债务以及相关责任的承担作出安排。
条件下的两项义务
-/
def check_3654ed5b08b4_22 : Branch := ⟨.dd, "地方金融组织解散的", "", "依法成立清算组进行清算", "对未到期债务以及相关责任的承担作出安排"⟩
theorem rule_3654ed5b08b4_22 (e) :
    evaluate check_3654ed5b08b4_22 e = .opposed ↔ Violated check_3654ed5b08b4_22 e :=
  conflict_iff _ _
example : tests check_3654ed5b08b4_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第三十八条（节选）　非金融组织引发或者可能引发重大金融风险的，县级以上人民政府应当根据国家和省有关规定履行属地风险处置责任，组织协调有关部门依法开展风险处置相关工作。
分句条件义务
-/
def check_3654ed5b08b4_38 : Branch := ⟨.d, "非金融组织引发或者可能引发重大金融风险的", "县级以上人民政府", "根据国家和省有关规定履行属地风险处置责任，组织协调有关部门依法开展风险处置相关工作", ""⟩
theorem rule_3654ed5b08b4_38 (e) :
    evaluate check_3654ed5b08b4_38 e = .opposed ↔ Violated check_3654ed5b08b4_38 e :=
  conflict_iff _ _
example : tests check_3654ed5b08b4_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第二十三条（节选）　需要委托养护和维修的，应当委托具有相应资质条件的企业。
分句条件义务
-/
def check_3e23d8a78fae_23 : Branch := ⟨.d, "需要委托养护和维修的", "", "委托具有相应资质条件的企业", ""⟩
theorem rule_3e23d8a78fae_23 (e) :
    evaluate check_3e23d8a78fae_23 e = .opposed ↔ Violated check_3e23d8a78fae_23 e :=
  conflict_iff _ _
example : tests check_3e23d8a78fae_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第三十二条（节选）　任何单位和个人不得破坏、损坏或者非法占用地方铁路运输设施、设备、标志及地方铁路用地，不得从事危及地方铁路建设、运营和行车安全的活动。
两项禁止
-/
def check_3e23d8a78fae_32 : Branch := ⟨.bb, "", "任何单位和个人", "破坏、损坏或者非法占用地方铁路运输设施、设备、标志及地方铁路用地", "从事危及地方铁路建设、运营和行车安全的活动"⟩
theorem rule_3e23d8a78fae_32 (e) :
    evaluate check_3e23d8a78fae_32 e = .opposed ↔ Violated check_3e23d8a78fae_32 e :=
  conflict_iff _ _
example : tests check_3e23d8a78fae_32 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第二十条（节选）　地质灾害险情已经消除或者得到有效控制的，县级人民政府应当及时撤销原划定的地质灾害危险区，并予以公告。
条件下的两项义务
-/
def check_2d8205710ad5_20 : Branch := ⟨.dd, "地质灾害险情已经消除或者得到有效控制的", "县级人民政府", "及时撤销原划定的地质灾害危险区", "予以公告"⟩
theorem rule_2d8205710ad5_20 (e) :
    evaluate check_2d8205710ad5_20 e = .opposed ↔ Violated check_2d8205710ad5_20 e :=
  conflict_iff _ _
example : tests check_2d8205710ad5_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第三十六条（节选）　占用土地的，建设单位或者个人应当及时退回；
分句条件义务
-/
def check_65f2c8c814b3_36 : Branch := ⟨.d, "占用土地的", "建设单位或者个人", "及时退回", ""⟩
theorem rule_65f2c8c814b3_36 (e) :
    evaluate check_65f2c8c814b3_36 e = .opposed ↔ Violated check_65f2c8c814b3_36 e :=
  conflict_iff _ _
example : tests check_65f2c8c814b3_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第三十七条（节选）　建设单位或者个人应当根据规划许可的规定进行建设，不得擅自改变规划许可的内容。
义务与禁止
-/
def check_65f2c8c814b3_37 : Branch := ⟨.db, "", "建设单位或者个人", "根据规划许可的规定进行建设", "擅自改变规划许可的内容"⟩
theorem rule_65f2c8c814b3_37 (e) :
    evaluate check_65f2c8c814b3_37 e = .opposed ↔ Violated check_65f2c8c814b3_37 e :=
  conflict_iff _ _
example : tests check_65f2c8c814b3_37 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第六十二条（节选）　因修改给利害关系人合法权益造成损失的，应当依法给予补偿。
分句条件义务
-/
def check_65f2c8c814b3_62 : Branch := ⟨.d, "因修改给利害关系人合法权益造成损失的", "", "依法给予补偿", ""⟩
theorem rule_65f2c8c814b3_62 (e) :
    evaluate check_65f2c8c814b3_62 e = .opposed ↔ Violated check_65f2c8c814b3_62 e :=
  conflict_iff _ _
example : tests check_65f2c8c814b3_62 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第十六条（节选）　低于摄氏18度的，热经营企业应当退还相应热费。
分句条件义务
-/
def check_1e8b5130c80e_16 : Branch := ⟨.d, "低于摄氏18度的", "热经营企业", "退还相应热费", ""⟩
theorem rule_1e8b5130c80e_16 (e) :
    evaluate check_1e8b5130c80e_16 e = .opposed ↔ Violated check_1e8b5130c80e_16 e :=
  conflict_iff _ _
example : tests check_1e8b5130c80e_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第十条（节选）　实施新区开发、旧城改造和建设飞机场、火车站、长途汽车站、大型商业网点、文化体育场（馆）、公园等大型公共设施项目时，城市人民政府应当组织配套建设相应的城市公共客运设施，并与主体工程同时设计、同时建设、同时竣工、同时交付使用。
条件下的两项义务
-/
def check_4f7b9d5e80c3_10 : Branch := ⟨.dd, "实施新区开发、旧城改造和建设飞机场、火车站、长途汽车站、大型商业网点、文化体育场（馆）、公园等大型公共设施项目时", "城市人民政府", "组织配套建设相应的城市公共客运设施", "与主体工程同时设计、同时建设、同时竣工、同时交付使用"⟩
theorem rule_4f7b9d5e80c3_10 (e) :
    evaluate check_4f7b9d5e80c3_10 e = .opposed ↔ Violated check_4f7b9d5e80c3_10 e :=
  conflict_iff _ _
example : tests check_4f7b9d5e80c3_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第二十四条（节选）　尚未制定规划的，应当符合当地城市市容和环境卫生主管部门规定的位置、体量、数量等要求。
分句条件义务
-/
def check_fc175734a1ee_24 : Branch := ⟨.d, "尚未制定规划的", "", "符合当地城市市容和环境卫生主管部门规定的位置、体量、数量等要求", ""⟩
theorem rule_fc175734a1ee_24 (e) :
    evaluate check_fc175734a1ee_24 e = .opposed ↔ Violated check_fc175734a1ee_24 e :=
  conflict_iff _ _
example : tests check_fc175734a1ee_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第二十五条（节选）　图案、文字、灯光显示不全或者污浊、腐蚀、损毁的，应当及时修复、更新；
分句条件义务
-/
def check_fc175734a1ee_25 : Branch := ⟨.d, "图案、文字、灯光显示不全或者污浊、腐蚀、损毁的", "", "及时修复、更新", ""⟩
theorem rule_fc175734a1ee_25 (e) :
    evaluate check_fc175734a1ee_25 e = .opposed ↔ Violated check_fc175734a1ee_25 e :=
  conflict_iff _ _
example : tests check_fc175734a1ee_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文节选
第七条（节选）　对不符合规定的，应当通知申请人。
分句条件义务
-/
def check_3c433f1e91c9_7 : Branch := ⟨.d, "对不符合规定的", "", "通知申请人", ""⟩
theorem rule_3c433f1e91c9_7 (e) :
    evaluate check_3c433f1e91c9_7 e = .opposed ↔ Violated check_3c433f1e91c9_7 e :=
  conflict_iff _ _
example : tests check_3c433f1e91c9_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第二十二条（节选）　在城镇饮用水水源二级保护区内从事网箱养殖、旅游等活动的，应当按照规定采取措施，防止污染饮用水水体。
分句条件义务
-/
def check_38d11e89674b_22 : Branch := ⟨.d, "在城镇饮用水水源二级保护区内从事网箱养殖、旅游等活动的", "", "按照规定采取措施，防止污染饮用水水体", ""⟩
theorem rule_38d11e89674b_22 (e) :
    evaluate check_38d11e89674b_22 e = .opposed ↔ Violated check_38d11e89674b_22 e :=
  conflict_iff _ _
example : tests check_38d11e89674b_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第三十四条（节选）　各纠纷化解主体收到当事人纠纷化解申请后，应当按照职责及时予以处理；
分句条件义务
-/
def check_7e9aa5386f95_34 : Branch := ⟨.d, "各纠纷化解主体收到当事人纠纷化解申请后", "", "按照职责及时予以处理", ""⟩
theorem rule_7e9aa5386f95_34 (e) :
    evaluate check_7e9aa5386f95_34 e = .opposed ↔ Violated check_7e9aa5386f95_34 e :=
  conflict_iff _ _
example : tests check_7e9aa5386f95_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第二十八条（节选）　行政机关、公共企事业单位为履行法定职责需要而收集、使用数据的，应当在其履行法定职责所必需的范围和限度内，依照法律法规及有关规定进行。
分句条件义务
-/
def check_d64efb7df639_28 : Branch := ⟨.d, "行政机关、公共企事业单位为履行法定职责需要而收集、使用数据的", "", "在其履行法定职责所必需的范围和限度内，依照法律法规及有关规定进行", ""⟩
theorem rule_d64efb7df639_28 (e) :
    evaluate check_d64efb7df639_28 e = .opposed ↔ Violated check_d64efb7df639_28 e :=
  conflict_iff _ _
example : tests check_d64efb7df639_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第八十八条（节选）　向境外提供个人数据或者重要数据的，应当按照有关规定进行数据出境安全评估和国家安全审查；
分句条件义务
-/
def check_d64efb7df639_88 : Branch := ⟨.d, "向境外提供个人数据或者重要数据的", "", "按照有关规定进行数据出境安全评估和国家安全审查", ""⟩
theorem rule_d64efb7df639_88 (e) :
    evaluate check_d64efb7df639_88 e = .opposed ↔ Violated check_d64efb7df639_88 e :=
  conflict_iff _ _
example : tests check_d64efb7df639_88 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第七条（节选）　未取得排污许可证的，不得排放污染物。
分句条件禁止
-/
def check_0ca52f429a69_7 : Branch := ⟨.b, "未取得排污许可证的", "", "排放污染物", ""⟩
theorem rule_0ca52f429a69_7 (e) :
    evaluate check_0ca52f429a69_7 e = .opposed ↔ Violated check_0ca52f429a69_7 e :=
  conflict_iff _ _
example : tests check_0ca52f429a69_7 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第十七条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染。
条件下的两项义务
-/
def check_0ca52f429a69_17 : Branch := ⟨.dd, "不能密闭的", "", "设置不低于堆放物高度的严密围挡", "采取有效覆盖措施防治扬尘污染"⟩
theorem rule_0ca52f429a69_17 (e) :
    evaluate check_0ca52f429a69_17 e = .opposed ↔ Violated check_0ca52f429a69_17 e :=
  conflict_iff _ _
example : tests check_0ca52f429a69_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第十八条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_0ca52f429a69_18 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_0ca52f429a69_18 (e) :
    evaluate check_0ca52f429a69_18 e = .opposed ↔ Violated check_0ca52f429a69_18 e :=
  conflict_iff _ _
example : tests check_0ca52f429a69_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第四十条（节选）　县级以上人民政府每年向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时，应当报告大气环境质量限期达标规划执行情况，并向社会公开。
条件下的两项义务
-/
def check_0ca52f429a69_40 : Branch := ⟨.dd, "县级以上人民政府每年向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时", "", "报告大气环境质量限期达标规划执行情况", "向社会公开"⟩
theorem rule_0ca52f429a69_40 (e) :
    evaluate check_0ca52f429a69_40 e = .opposed ↔ Violated check_0ca52f429a69_40 e :=
  conflict_iff _ _
example : tests check_0ca52f429a69_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第三十七条（节选）　学前教育机构应当接收并妥善安排具有接受普通教育能力的残疾儿童，不得歧视残疾儿童。
义务与禁止
-/
def check_fa9cb7ce2361_37 : Branch := ⟨.db, "", "学前教育机构", "接收并妥善安排具有接受普通教育能力的残疾儿童", "歧视残疾儿童"⟩
theorem rule_fa9cb7ce2361_37 (e) :
    evaluate check_fa9cb7ce2361_37 e = .opposed ↔ Violated check_fa9cb7ce2361_37 e :=
  conflict_iff _ _
example : tests check_fa9cb7ce2361_37 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第七条（节选）　发现利用宗教干预基层公共事务或者其他违法宗教活动的，应当及时向所在地人民政府报告。
分句条件义务
-/
def check_60fdad97aa85_7 : Branch := ⟨.d, "发现利用宗教干预基层公共事务或者其他违法宗教活动的", "", "及时向所在地人民政府报告", ""⟩
theorem rule_60fdad97aa85_7 (e) :
    evaluate check_60fdad97aa85_7 e = .opposed ↔ Violated check_60fdad97aa85_7 e :=
  conflict_iff _ _
example : tests check_60fdad97aa85_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第二十六条（节选）　宗教团体未按规定办理注销登记手续的，登记管理机关应当告知其在规定期限内依法办理；
分句条件义务
-/
def check_60fdad97aa85_26 : Branch := ⟨.d, "宗教团体未按规定办理注销登记手续的", "登记管理机关", "告知其在规定期限内依法办理", ""⟩
theorem rule_60fdad97aa85_26 (e) :
    evaluate check_60fdad97aa85_26 e = .opposed ↔ Violated check_60fdad97aa85_26 e :=
  conflict_iff _ _
example : tests check_60fdad97aa85_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第三十二条（节选）　宗教团体、宗教院校和寺观教堂编印、发送宗教内部资料性出版物的，应当按照国家有关规定报省宗教事务部门批准，并取得省出版行政部门核发的准印证。
条件下的两项义务
-/
def check_60fdad97aa85_32 : Branch := ⟨.dd, "宗教团体、宗教院校和寺观教堂编印、发送宗教内部资料性出版物的", "", "按照国家有关规定报省宗教事务部门批准", "取得省出版行政部门核发的准印证"⟩
theorem rule_60fdad97aa85_32 (e) :
    evaluate check_60fdad97aa85_32 e = .opposed ↔ Violated check_60fdad97aa85_32 e :=
  conflict_iff _ _
example : tests check_60fdad97aa85_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第五十三条（节选）　代表应当正确处理从事个人职业活动与执行代表职务的关系，不得利用执行代表职务干涉具体司法案件或者招标投标等经济活动牟取个人利益。
义务与禁止
-/
def check_1ff4c66268bc_53 : Branch := ⟨.db, "", "代表", "正确处理从事个人职业活动与执行代表职务的关系", "利用执行代表职务干涉具体司法案件或者招标投标等经济活动牟取个人利益"⟩
theorem rule_1ff4c66268bc_53 (e) :
    evaluate check_1ff4c66268bc_53 e = .opposed ↔ Violated check_1ff4c66268bc_53 e :=
  conflict_iff _ _
example : tests check_1ff4c66268bc_53 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c95604306
原文节选
第二十六条（节选）　给农业劳动者造成损失的，应当承担民事赔偿责任。
分句条件义务
-/
def check_d713a09afa9a_26 : Branch := ⟨.d, "给农业劳动者造成损失的", "", "承担民事赔偿责任", ""⟩
theorem rule_d713a09afa9a_26 (e) :
    evaluate check_d713a09afa9a_26 e = .opposed ↔ Violated check_d713a09afa9a_26 e :=
  conflict_iff _ _
example : tests check_d713a09afa9a_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第十一条（节选）　常务委员会听取和审议专项工作报告前，有关专门委员会和常务委员会工作机构应当将视察或者专题调查研究中发现的问题以及人民代表大会代表和人民群众等各方面对该项工作的意见汇总，交由报告机关研究并在专项工作报告中作出回应。
分句条件义务
-/
def check_8c311be551e7_11 : Branch := ⟨.d, "常务委员会听取和审议专项工作报告前", "有关专门委员会和常务委员会工作机构", "将视察或者专题调查研究中发现的问题以及人民代表大会代表和人民群众等各方面对该项工作的意见汇总，交由报告机关研究并在专项工作报告中作出回应", ""⟩
theorem rule_8c311be551e7_11 (e) :
    evaluate check_8c311be551e7_11 e = .opposed ↔ Violated check_8c311be551e7_11 e :=
  conflict_iff _ _
example : tests check_8c311be551e7_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第二十三条（节选）　在其获得前往国（地区）的入境签证前，所在单位不得因其申请出境而责令其办理停职、停薪、退职或者退学，不得自行规定收取保证金、抵押金；
条件下的两项禁止
-/
def check_76896c41a232_23 : Branch := ⟨.bb, "在其获得前往国（地区）的入境签证前", "所在单位", "因其申请出境而责令其办理停职、停薪、退职或者退学", "自行规定收取保证金、抵押金"⟩
theorem rule_76896c41a232_23 (e) :
    evaluate check_76896c41a232_23 e = .opposed ↔ Violated check_76896c41a232_23 e :=
  conflict_iff _ _
example : tests check_76896c41a232_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文节选
第二十二条（节选）　属于临时性工作的，应当及时公布；
分句条件义务
-/
def check_0b03233960e6_22 : Branch := ⟨.d, "属于临时性工作的", "", "及时公布", ""⟩
theorem rule_0b03233960e6_22 (e) :
    evaluate check_0b03233960e6_22 e = .opposed ↔ Violated check_0b03233960e6_22 e :=
  conflict_iff _ _
example : tests check_0b03233960e6_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文节选
第三十一条（节选）　经查证确有违法行为的，有关人员应当依法承担责任。
分句条件义务
-/
def check_0b03233960e6_31 : Branch := ⟨.d, "经查证确有违法行为的", "有关人员", "依法承担责任", ""⟩
theorem rule_0b03233960e6_31 (e) :
    evaluate check_0b03233960e6_31 e = .opposed ↔ Violated check_0b03233960e6_31 e :=
  conflict_iff _ _
example : tests check_0b03233960e6_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文节选
第二十一条（节选）　发生机构变动情形时，应当向有关单位或者档案馆移交档案。
分句条件义务
-/
def check_beb67fa0e75a_21 : Branch := ⟨.d, "发生机构变动情形时", "", "向有关单位或者档案馆移交档案", ""⟩
theorem rule_beb67fa0e75a_21 (e) :
    evaluate check_beb67fa0e75a_21 e = .opposed ↔ Violated check_beb67fa0e75a_21 e :=
  conflict_iff _ _
example : tests check_beb67fa0e75a_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文节选
第二十六条（节选）　利用未开放档案的，应当按照国家有关规定办理。
分句条件义务
-/
def check_beb67fa0e75a_26 : Branch := ⟨.d, "利用未开放档案的", "", "按照国家有关规定办理", ""⟩
theorem rule_beb67fa0e75a_26 (e) :
    evaluate check_beb67fa0e75a_26 e = .opposed ↔ Violated check_beb67fa0e75a_26 e :=
  conflict_iff _ _
example : tests check_beb67fa0e75a_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第十六条（节选）　已经批准建设自备取水设施取用地下水的，应当根据当地地下水的开发利用情况，逐步核减地下水取水量；
分句条件义务
-/
def check_417957edae3a_16 : Branch := ⟨.d, "已经批准建设自备取水设施取用地下水的", "", "根据当地地下水的开发利用情况，逐步核减地下水取水量", ""⟩
theorem rule_417957edae3a_16 (e) :
    evaluate check_417957edae3a_16 e = .opposed ↔ Violated check_417957edae3a_16 e :=
  conflict_iff _ _
example : tests check_417957edae3a_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第三十六条（节选）　使用车载移动测速设备的，应当使用制式警车。
分句条件义务
-/
def check_cf489207f45e_36 : Branch := ⟨.d, "使用车载移动测速设备的", "", "使用制式警车", ""⟩
theorem rule_cf489207f45e_36 (e) :
    evaluate check_cf489207f45e_36 e = .opposed ↔ Violated check_cf489207f45e_36 e :=
  conflict_iff _ _
example : tests check_cf489207f45e_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第九十条（节选）　被许可人的合法权益受到损害的，应当依法给予赔偿。
分句条件义务
-/
def check_cf489207f45e_90 : Branch := ⟨.d, "被许可人的合法权益受到损害的", "", "依法给予赔偿", ""⟩
theorem rule_cf489207f45e_90 (e) :
    evaluate check_cf489207f45e_90 e = .opposed ↔ Violated check_cf489207f45e_90 e :=
  conflict_iff _ _
example : tests check_cf489207f45e_90 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文节选
第八条（节选）　确因突然发生的事件临时要求举行集会、游行、示威的，其负责人必须立即报告主管机关；
分句条件义务
-/
def check_2a25dc7ad2b1_8 : Branch := ⟨.d, "确因突然发生的事件临时要求举行集会、游行、示威的", "其负责人", "立即报告主管机关", ""⟩
theorem rule_2a25dc7ad2b1_8 (e) :
    evaluate check_2a25dc7ad2b1_8 e = .opposed ↔ Violated check_2a25dc7ad2b1_8 e :=
  conflict_iff _ _
example : tests check_2a25dc7ad2b1_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第四十三条（节选）　建设单位不得明示或者暗示设计单位违反工程建设强制性标准，不得以优化设计等理由降低勘察设计质量。
两项禁止
-/
def check_35b941641280_43 : Branch := ⟨.bb, "", "建设单位", "明示或者暗示设计单位违反工程建设强制性标准", "以优化设计等理由降低勘察设计质量"⟩
theorem rule_35b941641280_43 (e) :
    evaluate check_35b941641280_43 e = .opposed ↔ Violated check_35b941641280_43 e :=
  conflict_iff _ _
example : tests check_35b941641280_43 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第二十三条（节选）　志愿者和志愿服务组织应当依照法律、法规以及章程的规定开展志愿服务活动，不得从事以营利为目的的活动或者其他非法活动。
义务与禁止
-/
def check_00447b73b3b8_23 : Branch := ⟨.db, "", "志愿者和志愿服务组织", "依照法律、法规以及章程的规定开展志愿服务活动", "从事以营利为目的的活动或者其他非法活动"⟩
theorem rule_00447b73b3b8_23 (e) :
    evaluate check_00447b73b3b8_23 e = .opposed ↔ Violated check_00447b73b3b8_23 e :=
  conflict_iff _ _
example : tests check_00447b73b3b8_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第二十八条（节选）　志愿服务组织完成政府委托并资助实施的公益事业项目和大型社会活动的志愿服务后，应当将项目的开支及绩效情况向政府有关部门报告，并向社会公开。
条件下的两项义务
-/
def check_00447b73b3b8_28 : Branch := ⟨.dd, "志愿服务组织完成政府委托并资助实施的公益事业项目和大型社会活动的志愿服务后", "", "将项目的开支及绩效情况向政府有关部门报告", "向社会公开"⟩
theorem rule_00447b73b3b8_28 (e) :
    evaluate check_00447b73b3b8_28 e = .opposed ↔ Violated check_00447b73b3b8_28 e :=
  conflict_iff _ _
example : tests check_00447b73b3b8_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第五条（节选）　慈善组织有业务主管单位的，业务主管单位应当对其进行指导、监督。
分句条件义务
-/
def check_5fa4f7e55716_5 : Branch := ⟨.d, "慈善组织有业务主管单位的", "业务主管单位", "对其进行指导、监督", ""⟩
theorem rule_5fa4f7e55716_5 (e) :
    evaluate check_5fa4f7e55716_5 e = .opposed ↔ Violated check_5fa4f7e55716_5 e :=
  conflict_iff _ _
example : tests check_5fa4f7e55716_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第十三条（节选）　慈善组织被注销公开募捐资格后，办理其登记的民政部门应当收回公开募捐资格证书，并向社会公告。
条件下的两项义务
-/
def check_5fa4f7e55716_13 : Branch := ⟨.dd, "慈善组织被注销公开募捐资格后", "办理其登记的民政部门", "收回公开募捐资格证书", "向社会公告"⟩
theorem rule_5fa4f7e55716_13 (e) :
    evaluate check_5fa4f7e55716_13 e = .opposed ↔ Violated check_5fa4f7e55716_13 e :=
  conflict_iff _ _
example : tests check_5fa4f7e55716_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第三十四条（节选）　未设立的，应当按照有关规定发给伙食补助费。
分句条件义务
-/
def check_510bd08061f5_34 : Branch := ⟨.d, "未设立的", "", "按照有关规定发给伙食补助费", ""⟩
theorem rule_510bd08061f5_34 (e) :
    evaluate check_510bd08061f5_34 e = .opposed ↔ Violated check_510bd08061f5_34 e :=
  conflict_iff _ _
example : tests check_510bd08061f5_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第五十二条（节选）　导游和领队从事业务活动时，应当自觉维护国家利益和民族利益，不得有损害国家安全和民族尊严的言行。
条件下的义务与禁止
-/
def check_919056f00d1e_52 : Branch := ⟨.db, "导游和领队从事业务活动时", "", "自觉维护国家利益和民族利益", "有损害国家安全和民族尊严的言行"⟩
theorem rule_919056f00d1e_52 (e) :
    evaluate check_919056f00d1e_52 e = .opposed ↔ Violated check_919056f00d1e_52 e :=
  conflict_iff _ _
example : tests check_919056f00d1e_52 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第五十四条（节选）　价格管理部门在制定或者调整实行政府定价、政府指导价的景区门票价格时，应当征求旅游主管部门的意见，并依法举行听证会。
条件下的两项义务
-/
def check_919056f00d1e_54 : Branch := ⟨.dd, "价格管理部门在制定或者调整实行政府定价、政府指导价的景区门票价格时", "", "征求旅游主管部门的意见", "依法举行听证会"⟩
theorem rule_919056f00d1e_54 (e) :
    evaluate check_919056f00d1e_54 e = .opposed ↔ Violated check_919056f00d1e_54 e :=
  conflict_iff _ _
example : tests check_919056f00d1e_54 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第六十七条（节选）　旅行社接待入境旅游发生旅游者非法滞留我国境内的，应当及时向所在地县级以上人民政府旅游主管部门、公安机关和外事部门报告，并协助提供非法滞留者的信息。
条件下的两项义务
-/
def check_919056f00d1e_67 : Branch := ⟨.dd, "旅行社接待入境旅游发生旅游者非法滞留我国境内的", "", "及时向所在地县级以上人民政府旅游主管部门、公安机关和外事部门报告", "协助提供非法滞留者的信息"⟩
theorem rule_919056f00d1e_67 (e) :
    evaluate check_919056f00d1e_67 e = .opposed ↔ Violated check_919056f00d1e_67 e :=
  conflict_iff _ _
example : tests check_919056f00d1e_67 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第六十八条（节选）　发生旅游突发事件或者旅游安全事故时，当地人民政府应当立即组织有关部门实施救援，并及时向上级人民政府报告。
条件下的两项义务
-/
def check_919056f00d1e_68 : Branch := ⟨.dd, "发生旅游突发事件或者旅游安全事故时", "当地人民政府", "立即组织有关部门实施救援", "及时向上级人民政府报告"⟩
theorem rule_919056f00d1e_68 (e) :
    evaluate check_919056f00d1e_68 e = .opposed ↔ Violated check_919056f00d1e_68 e :=
  conflict_iff _ _
example : tests check_919056f00d1e_68 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第二十二条（节选）　检测不合格的，应当在当地人民政府畜牧兽医主管部门的监督下按照国家和省的有关规定予以处理。
分句条件义务
-/
def check_788e56ce49a4_22 : Branch := ⟨.d, "检测不合格的", "", "在当地人民政府畜牧兽医主管部门的监督下按照国家和省的有关规定予以处理", ""⟩
theorem rule_788e56ce49a4_22 (e) :
    evaluate check_788e56ce49a4_22 e = .opposed ↔ Violated check_788e56ce49a4_22 e :=
  conflict_iff _ _
example : tests check_788e56ce49a4_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第十七条（节选）　学校应当保障未成年学生受教育的权利，不得违反国家规定开除、变相开除未成年学生。
义务与禁止
-/
def check_b606c4ec4455_17 : Branch := ⟨.db, "", "学校", "保障未成年学生受教育的权利", "违反国家规定开除、变相开除未成年学生"⟩
theorem rule_b606c4ec4455_17 (e) :
    evaluate check_b606c4ec4455_17 e = .opposed ↔ Violated check_b606c4ec4455_17 e :=
  conflict_iff _ _
example : tests check_b606c4ec4455_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第三十一条（节选）　对难以判明是否是未成年人的，应当要求其出示并查验身份证件。
分句条件义务
-/
def check_b606c4ec4455_31 : Branch := ⟨.d, "对难以判明是否是未成年人的", "", "要求其出示并查验身份证件", ""⟩
theorem rule_b606c4ec4455_31 (e) :
    evaluate check_b606c4ec4455_31 e = .opposed ↔ Violated check_b606c4ec4455_31 e :=
  conflict_iff _ _
example : tests check_b606c4ec4455_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第三十八条（节选）　存在与未成年人失散情形的，应当及时向失散地的公安机关通报。
分句条件义务
-/
def check_b606c4ec4455_38 : Branch := ⟨.d, "存在与未成年人失散情形的", "", "及时向失散地的公安机关通报", ""⟩
theorem rule_b606c4ec4455_38 (e) :
    evaluate check_b606c4ec4455_38 e = .opposed ↔ Violated check_b606c4ec4455_38 e :=
  conflict_iff _ _
example : tests check_b606c4ec4455_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第六条（节选）　查证属实的，生态环境等有关部门应当按照规定给予奖励，并对举报人信息予以保密。
条件下的两项义务
-/
def check_d42be48565b9_6 : Branch := ⟨.dd, "查证属实的", "生态环境等有关部门", "按照规定给予奖励", "对举报人信息予以保密"⟩
theorem rule_d42be48565b9_6 (e) :
    evaluate check_d42be48565b9_6 e = .opposed ↔ Violated check_d42be48565b9_6 e :=
  conflict_iff _ _
example : tests check_d42be48565b9_6 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第二十三条（节选）　在用机动车排放检验不合格的，应当进行维修；
分句条件义务
-/
def check_d42be48565b9_23 : Branch := ⟨.d, "在用机动车排放检验不合格的", "", "进行维修", ""⟩
theorem rule_d42be48565b9_23 (e) :
    evaluate check_d42be48565b9_23 e = .opposed ↔ Violated check_d42be48565b9_23 e :=
  conflict_iff _ _
example : tests check_d42be48565b9_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第三十条（节选）　生态环境主管部门按照职责对机动车和非道路移动机械排放污染防治情况、市场监督管理部门按照职责对机动车和非道路移动机械车用燃料质量情况等进行监督检查时，被检查的单位和个人应当如实反映情况并提供有关资料，不得拒绝和阻挠。
条件下的义务与禁止
-/
def check_d42be48565b9_30 : Branch := ⟨.db, "生态环境主管部门按照职责对机动车和非道路移动机械排放污染防治情况、市场监督管理部门按照职责对机动车和非道路移动机械车用燃料质量情况等进行监督检查时", "被检查的单位和个人", "如实反映情况并提供有关资料", "拒绝和阻挠"⟩
theorem rule_d42be48565b9_30 (e) :
    evaluate check_d42be48565b9_30 e = .opposed ↔ Violated check_d42be48565b9_30 e :=
  conflict_iff _ _
example : tests check_d42be48565b9_30 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第二十七条（节选）　选举投票前，村民选举委员会及选举工作人员应当向村民讲明划票方法和其他有关注意事项；
分句条件义务
-/
def check_7844bf58a150_27 : Branch := ⟨.d, "选举投票前", "村民选举委员会及选举工作人员", "向村民讲明划票方法和其他有关注意事项", ""⟩
theorem rule_7844bf58a150_27 (e) :
    evaluate check_7844bf58a150_27 e = .opposed ↔ Violated check_7844bf58a150_27 e :=
  conflict_iff _ _
example : tests check_7844bf58a150_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第四十七条（节选）　村民委员会成员不足三人时，应当在一个月内补选；
分句条件义务
-/
def check_7844bf58a150_47 : Branch := ⟨.d, "村民委员会成员不足三人时", "", "在一个月内补选", ""⟩
theorem rule_7844bf58a150_47 (e) :
    evaluate check_7844bf58a150_47 e = .opposed ↔ Violated check_7844bf58a150_47 e :=
  conflict_iff _ _
example : tests check_7844bf58a150_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第二十八条（节选）　农村村民使用原有宅基地、村内空闲地等土地建住宅的，应当具有确定建设位置通知书。
分句条件义务
-/
def check_19385eb33238_28 : Branch := ⟨.d, "农村村民使用原有宅基地、村内空闲地等土地建住宅的", "", "具有确定建设位置通知书", ""⟩
theorem rule_19385eb33238_28 (e) :
    evaluate check_19385eb33238_28 e = .opposed ↔ Violated check_19385eb33238_28 e :=
  conflict_iff _ _
example : tests check_19385eb33238_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第二十九条（节选）　建设单位或者个人必须按开工许可证或者规划建设管理人员到现场定位、验线所确定的范围进行建设，不得擅自改变；
义务与禁止
-/
def check_19385eb33238_29 : Branch := ⟨.db, "", "建设单位或者个人", "按开工许可证或者规划建设管理人员到现场定位、验线所确定的范围进行建设", "擅自改变"⟩
theorem rule_19385eb33238_29 (e) :
    evaluate check_19385eb33238_29 e = .opposed ↔ Violated check_19385eb33238_29 e :=
  conflict_iff _ _
example : tests check_19385eb33238_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第四十五条（节选）　造成损失的，应当赔偿。
分句条件义务
-/
def check_19385eb33238_45 : Branch := ⟨.d, "造成损失的", "", "赔偿", ""⟩
theorem rule_19385eb33238_45 (e) :
    evaluate check_19385eb33238_45 e = .opposed ↔ Violated check_19385eb33238_45 e :=
  conflict_iff _ _
example : tests check_19385eb33238_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第十九条（节选）　近湖区内现有耕地坡度在5度至15度的，必须采取培地埂、修筑梯田、种植物带等水土保持措施；
分句条件义务
-/
def check_bed2be018281_19 : Branch := ⟨.d, "近湖区内现有耕地坡度在5度至15度的", "", "采取培地埂、修筑梯田、种植物带等水土保持措施", ""⟩
theorem rule_bed2be018281_19 (e) :
    evaluate check_bed2be018281_19 e = .opposed ↔ Violated check_bed2be018281_19 e :=
  conflict_iff _ _
example : tests check_bed2be018281_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文节选
第二十八条（节选）　未取得排污许可证的，不得排放水污染物。
分句条件禁止
-/
def check_d30df981da4e_28 : Branch := ⟨.b, "未取得排污许可证的", "", "排放水污染物", ""⟩
theorem rule_d30df981da4e_28 (e) :
    evaluate check_d30df981da4e_28 e = .opposed ↔ Violated check_d30df981da4e_28 e :=
  conflict_iff _ _
example : tests check_d30df981da4e_28 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省校园、校舍保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128586ee717c1
原文节选
第八条（节选）　任何单位或个人不得到校园内放牧、取土、采石、种植，不得擅自使用学校场地集会、练习驾驶技术以及进行训练等活动。
两项禁止
-/
def check_de1b0fa35d92_8 : Branch := ⟨.bb, "", "任何单位或个人", "到校园内放牧、取土、采石、种植", "擅自使用学校场地集会、练习驾驶技术以及进行训练等活动"⟩
theorem rule_de1b0fa35d92_8 (e) :
    evaluate check_de1b0fa35d92_8 e = .opposed ↔ Violated check_de1b0fa35d92_8 e :=
  conflict_iff _ _
example : tests check_de1b0fa35d92_8 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第四十条（节选）　组织群众防火队伍扑救森林火灾的，不得动员残疾人、孕妇和未成年人以及其他不适宜参加森林火灾扑救的人员参加。
分句条件禁止
-/
def check_016e878c4211_40 : Branch := ⟨.b, "组织群众防火队伍扑救森林火灾的", "", "动员残疾人、孕妇和未成年人以及其他不适宜参加森林火灾扑救的人员参加", ""⟩
theorem rule_016e878c4211_40 (e) :
    evaluate check_016e878c4211_40 e = .opposed ↔ Violated check_016e878c4211_40 e :=
  conflict_iff _ _
example : tests check_016e878c4211_40 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第十四条（节选）　建设单位不得明示或者暗示设计单位、施工单位违反民用建筑节能强制性标准进行设计、施工，不得明示或者暗示施工单位使用不符合施工图设计文件要求的墙体材料、保温系统材料、门窗、采暖制冷系统和照明设备。
两项禁止
-/
def check_c31abd5f85ef_14 : Branch := ⟨.bb, "", "建设单位", "明示或者暗示设计单位、施工单位违反民用建筑节能强制性标准进行设计、施工", "明示或者暗示施工单位使用不符合施工图设计文件要求的墙体材料、保温系统材料、门窗、采暖制冷系统和照明设备"⟩
theorem rule_c31abd5f85ef_14 (e) :
    evaluate check_c31abd5f85ef_14 e = .opposed ↔ Violated check_c31abd5f85ef_14 e :=
  conflict_iff _ _
example : tests check_c31abd5f85ef_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第十六条（节选）　不符合民用建筑节能强制性标准的，住房和城乡建设主管部门不得颁发施工许可证。
分句条件禁止
-/
def check_c31abd5f85ef_16 : Branch := ⟨.b, "不符合民用建筑节能强制性标准的", "住房和城乡建设主管部门", "颁发施工许可证", ""⟩
theorem rule_c31abd5f85ef_16 (e) :
    evaluate check_c31abd5f85ef_16 e = .opposed ↔ Violated check_c31abd5f85ef_16 e :=
  conflict_iff _ _
example : tests check_c31abd5f85ef_16 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第十八条（节选）　施工单位拒不改正的，工程监理单位应当及时报告建设单位，并向工程所在地的住房和城乡建设主管部门报告；
条件下的两项义务
-/
def check_c31abd5f85ef_18 : Branch := ⟨.dd, "施工单位拒不改正的", "工程监理单位", "及时报告建设单位", "向工程所在地的住房和城乡建设主管部门报告"⟩
theorem rule_c31abd5f85ef_18 (e) :
    evaluate check_c31abd5f85ef_18 e = .opposed ↔ Violated check_c31abd5f85ef_18 e :=
  conflict_iff _ _
example : tests check_c31abd5f85ef_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第十七条（节选）　持有机场控制区通行证件的人员（包括机组人员）携带物品进入机场控制区的，应当通过安全检查，从专用通道进入。
分句条件义务
-/
def check_91b31d7a41ce_17 : Branch := ⟨.d, "持有机场控制区通行证件的人员（包括机组人员）携带物品进入机场控制区的", "", "通过安全检查，从专用通道进入", ""⟩
theorem rule_91b31d7a41ce_17 (e) :
    evaluate check_91b31d7a41ce_17 e = .opposed ↔ Violated check_91b31d7a41ce_17 e :=
  conflict_iff _ _
example : tests check_91b31d7a41ce_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第二十八条（节选）　当事人拒不改正的，应当立即向机场所在地县级以上人民政府和地区民航管理机构报告；
分句条件义务
-/
def check_91b31d7a41ce_28 : Branch := ⟨.d, "当事人拒不改正的", "", "立即向机场所在地县级以上人民政府和地区民航管理机构报告", ""⟩
theorem rule_91b31d7a41ce_28 (e) :
    evaluate check_91b31d7a41ce_28 e = .opposed ↔ Violated check_91b31d7a41ce_28 e :=
  conflict_iff _ _
example : tests check_91b31d7a41ce_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第六十四条（节选）　任何单位和个人不得侵犯民营经济组织及其经营者的人身权利、财产权利以及经营自主权等合法权益，不得干扰、阻碍民营经济组织正常生产经营活动。
两项禁止
-/
def check_18a634f3a76b_64 : Branch := ⟨.bb, "", "任何单位和个人", "侵犯民营经济组织及其经营者的人身权利、财产权利以及经营自主权等合法权益", "干扰、阻碍民营经济组织正常生产经营活动"⟩
theorem rule_18a634f3a76b_64 (e) :
    evaluate check_18a634f3a76b_64 e = .opposed ↔ Violated check_18a634f3a76b_64 e :=
  conflict_iff _ _
example : tests check_18a634f3a76b_64 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第六十六条（节选）　各级人民政府及其有关部门应当履行依法向民营经济组织作出的政策承诺和与民营经济组织订立的合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由不履行、不完全履行或者延迟履行约定义务。
义务与禁止
-/
def check_18a634f3a76b_66 : Branch := ⟨.db, "", "各级人民政府及其有关部门", "履行依法向民营经济组织作出的政策承诺和与民营经济组织订立的合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由不履行、不完全履行或者延迟履行约定义务"⟩
theorem rule_18a634f3a76b_66 (e) :
    evaluate check_18a634f3a76b_66 e = .opposed ↔ Violated check_18a634f3a76b_66 e :=
  conflict_iff _ _
example : tests check_18a634f3a76b_66 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892bef4495c
原文节选
第二十四条（节选）　因工程建设或者气象探测环境治理需要迁移单独设立的气象探测设施的，应当经设立该气象探测设施的单位同意，并按照国务院气象主管机构规定的技术标准进行复建。
条件下的两项义务
-/
def check_0821c50c221d_24 : Branch := ⟨.dd, "因工程建设或者气象探测环境治理需要迁移单独设立的气象探测设施的", "", "经设立该气象探测设施的单位同意", "按照国务院气象主管机构规定的技术标准进行复建"⟩
theorem rule_0821c50c221d_24 (e) :
    evaluate check_0821c50c221d_24 e = .opposed ↔ Violated check_0821c50c221d_24 e :=
  conflict_iff _ _
example : tests check_0821c50c221d_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第三十七条（节选）　在二十度以下的坡耕地上开垦种植农作物的，应当根据不同情况，采取修建梯田、地埂植物带、坡面水系整治、蓄水保土耕作或者退耕等措施。
分句条件义务
-/
def check_090c60e210c8_37 : Branch := ⟨.d, "在二十度以下的坡耕地上开垦种植农作物的", "", "根据不同情况，采取修建梯田、地埂植物带、坡面水系整治、蓄水保土耕作或者退耕等措施", ""⟩
theorem rule_090c60e210c8_37 (e) :
    evaluate check_090c60e210c8_37 e = .opposed ↔ Violated check_090c60e210c8_37 e :=
  conflict_iff _ _
example : tests check_090c60e210c8_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第五十二条（节选）　不同行政区域之间发生水土流失纠纷的，应当协商解决；
分句条件义务
-/
def check_090c60e210c8_52 : Branch := ⟨.d, "不同行政区域之间发生水土流失纠纷的", "", "协商解决", ""⟩
theorem rule_090c60e210c8_52 (e) :
    evaluate check_090c60e210c8_52 e = .opposed ↔ Violated check_090c60e210c8_52 e :=
  conflict_iff _ _
example : tests check_090c60e210c8_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文节选
第二十三条（节选）　任何单位和个人不得侵占、毁坏、擅自移动或者使用水文监测设施，不得干扰水文监测。
两项禁止
-/
def check_fdf66984b7a3_23 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、毁坏、擅自移动或者使用水文监测设施", "干扰水文监测"⟩
theorem rule_fdf66984b7a3_23 (e) :
    evaluate check_fdf66984b7a3_23 e = .opposed ↔ Violated check_fdf66984b7a3_23 e :=
  conflict_iff _ _
example : tests check_fdf66984b7a3_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第三十条（节选）　因违反水能资源开发利用规划造成江河和湖泊水域使用功能降低、水体污染的，应当依据相关法律、法规规定，承担治理责任。
分句条件义务
-/
def check_a85a2dc4d327_30 : Branch := ⟨.d, "因违反水能资源开发利用规划造成江河和湖泊水域使用功能降低、水体污染的", "", "依据相关法律、法规规定，承担治理责任", ""⟩
theorem rule_a85a2dc4d327_30 (e) :
    evaluate check_a85a2dc4d327_30 e = .opposed ↔ Violated check_a85a2dc4d327_30 e :=
  conflict_iff _ _
example : tests check_a85a2dc4d327_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第二十七条（节选）　属于上级河湖长制成员单位职责范围的，应当提请上级河湖长督促相关河湖长制成员单位依法予以处理或者查处。
分句条件义务
-/
def check_9a0e18412545_27 : Branch := ⟨.d, "属于上级河湖长制成员单位职责范围的", "", "提请上级河湖长督促相关河湖长制成员单位依法予以处理或者查处", ""⟩
theorem rule_9a0e18412545_27 (e) :
    evaluate check_9a0e18412545_27 e = .opposed ↔ Violated check_9a0e18412545_27 e :=
  conflict_iff _ _
example : tests check_9a0e18412545_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第二十八条（节选）　督促和协调处理无效的，应当及时向县级河湖长或者河长制办公室报告。
分句条件义务
-/
def check_9a0e18412545_28 : Branch := ⟨.d, "督促和协调处理无效的", "", "及时向县级河湖长或者河长制办公室报告", ""⟩
theorem rule_9a0e18412545_28 (e) :
    evaluate check_9a0e18412545_28 e = .opposed ↔ Violated check_9a0e18412545_28 e :=
  conflict_iff _ _
example : tests check_9a0e18412545_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第二十九条（节选）　督促处理或者制止无效的，应当及时向该河湖的乡级河湖长或者乡镇人民政府、街道办事处报告。
分句条件义务
-/
def check_9a0e18412545_29 : Branch := ⟨.d, "督促处理或者制止无效的", "", "及时向该河湖的乡级河湖长或者乡镇人民政府、街道办事处报告", ""⟩
theorem rule_9a0e18412545_29 (e) :
    evaluate check_9a0e18412545_29 e = .opposed ↔ Violated check_9a0e18412545_29 e :=
  conflict_iff _ _
example : tests check_9a0e18412545_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第十七条（节选）　应急处置结束后，应当及时返还征用的测绘设备，并依照有关规定给予补偿。
条件下的两项义务
-/
def check_6d08c8f9923f_17 : Branch := ⟨.dd, "应急处置结束后", "", "及时返还征用的测绘设备", "依照有关规定给予补偿"⟩
theorem rule_6d08c8f9923f_17 (e) :
    evaluate check_6d08c8f9923f_17 e = .opposed ↔ Violated check_6d08c8f9923f_17 e :=
  conflict_iff _ _
example : tests check_6d08c8f9923f_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第八条（节选）　没有国家标准、行业标准和地方标准的，应当符合社会普遍公认的安全、卫生要求。
分句条件义务
-/
def check_e9cd50e8c94a_8 : Branch := ⟨.d, "没有国家标准、行业标准和地方标准的", "", "符合社会普遍公认的安全、卫生要求", ""⟩
theorem rule_e9cd50e8c94a_8 (e) :
    evaluate check_e9cd50e8c94a_8 e = .opposed ↔ Violated check_e9cd50e8c94a_8 e :=
  conflict_iff _ _
example : tests check_e9cd50e8c94a_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第十七条（节选）　提供可选择性服务的，应当事先征得消费者同意。
分句条件义务
-/
def check_e9cd50e8c94a_17 : Branch := ⟨.d, "提供可选择性服务的", "", "事先征得消费者同意", ""⟩
theorem rule_e9cd50e8c94a_17 (e) :
    evaluate check_e9cd50e8c94a_17 e = .opposed ↔ Violated check_e9cd50e8c94a_17 e :=
  conflict_iff _ _
example : tests check_e9cd50e8c94a_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第二十四条（节选）　消费者通过广播电视购买商品或者接受服务的，广播电视播出机构应当根据消费者的维权需要，为其提供经营者的真实名称、地址以及有效联系方式。
分句条件义务
-/
def check_e9cd50e8c94a_24 : Branch := ⟨.d, "消费者通过广播电视购买商品或者接受服务的", "广播电视播出机构", "根据消费者的维权需要，为其提供经营者的真实名称、地址以及有效联系方式", ""⟩
theorem rule_e9cd50e8c94a_24 (e) :
    evaluate check_e9cd50e8c94a_24 e = .opposed ↔ Violated check_e9cd50e8c94a_24 e :=
  conflict_iff _ _
example : tests check_e9cd50e8c94a_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第三十二条（节选）　发现经营者有侵害消费者合法权益行为的，应当及时制止，并报告所在地行政部门。
条件下的两项义务
-/
def check_e9cd50e8c94a_32 : Branch := ⟨.dd, "发现经营者有侵害消费者合法权益行为的", "", "及时制止", "报告所在地行政部门"⟩
theorem rule_e9cd50e8c94a_32 (e) :
    evaluate check_e9cd50e8c94a_32 e = .opposed ↔ Violated check_e9cd50e8c94a_32 e :=
  conflict_iff _ _
example : tests check_e9cd50e8c94a_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第四十二条（节选）　给消费者造成损害的，应当退还费用、赔偿损失。
分句条件义务
-/
def check_e9cd50e8c94a_42 : Branch := ⟨.d, "给消费者造成损害的", "", "退还费用、赔偿损失", ""⟩
theorem rule_e9cd50e8c94a_42 (e) :
    evaluate check_e9cd50e8c94a_42 e = .opposed ↔ Violated check_e9cd50e8c94a_42 e :=
  conflict_iff _ _
example : tests check_e9cd50e8c94a_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第五十七条（节选）　达成调解协议的，应当出具调解协议书；
分句条件义务
-/
def check_e9cd50e8c94a_57 : Branch := ⟨.d, "达成调解协议的", "", "出具调解协议书", ""⟩
theorem rule_e9cd50e8c94a_57 (e) :
    evaluate check_e9cd50e8c94a_57 e = .opposed ↔ Violated check_e9cd50e8c94a_57 e :=
  conflict_iff _ _
example : tests check_e9cd50e8c94a_57 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第六十二条（节选）　经营者提供商品或者服务有欺诈行为的，应当按照消费者的要求增加赔偿其受到的损失，增加赔偿的金额为消费者购买商品的价款或者接受服务的费用的三倍；
分句条件义务
-/
def check_e9cd50e8c94a_62 : Branch := ⟨.d, "经营者提供商品或者服务有欺诈行为的", "", "按照消费者的要求增加赔偿其受到的损失，增加赔偿的金额为消费者购买商品的价款或者接受服务的费用的三倍", ""⟩
theorem rule_e9cd50e8c94a_62 (e) :
    evaluate check_e9cd50e8c94a_62 e = .opposed ↔ Violated check_e9cd50e8c94a_62 e :=
  conflict_iff _ _
example : tests check_e9cd50e8c94a_62 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
