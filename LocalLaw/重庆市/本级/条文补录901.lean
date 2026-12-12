import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第二十五条（节选）　专利管理部门可以向社会公众有偿征集有关假冒专利等违法行为的证据或者线索。
主体许可行为
-/
def check_c490ba76abd3_25 : Rule := ⟨.may, none, some "专利管理部门", "向社会公众有偿征集有关假冒专利等违法行为的证据或者线索"⟩
theorem rule_c490ba76abd3_25 (x : Request) :
    basis check_c490ba76abd3_25 x = .allowed ↔ established check_c490ba76abd3_25 x :=
  basis_iff check_c490ba76abd3_25 x
example : tests check_c490ba76abd3_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第四十二条（节选）　市专利管理部门可以委托有承接能力的区县专利管理部门和具有管理专利公共事务职能的组织开展专利侵权纠纷行政裁决。
主体许可行为
-/
def check_c490ba76abd3_42 : Rule := ⟨.may, none, some "市专利管理部门", "委托有承接能力的区县专利管理部门和具有管理专利公共事务职能的组织开展专利侵权纠纷行政裁决"⟩
theorem rule_c490ba76abd3_42 (x : Request) :
    basis check_c490ba76abd3_42 x = .allowed ↔ established check_c490ba76abd3_42 x :=
  basis_iff check_c490ba76abd3_42 x
example : tests check_c490ba76abd3_42 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第四十八条（节选）　符合条件的，可以申请知识产权相关资金支持。
条件许可行为
-/
def check_d630eb2dfddc_48 : Rule := ⟨.may, some "符合条件的", none, "申请知识产权相关资金支持"⟩
theorem rule_d630eb2dfddc_48 (x : Request) :
    basis check_d630eb2dfddc_48 x = .allowed ↔ established check_d630eb2dfddc_48 x :=
  basis_iff check_d630eb2dfddc_48 x
example : tests check_d630eb2dfddc_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第二十五条（节选）　符合条件的创业人员和小型微型企业可以按照规定向人力社保部门申请创业担保贷款。
主体许可行为
-/
def check_01a011b1d5d0_25 : Rule := ⟨.may, none, some "符合条件的创业人员和小型微型企业", "按照规定向人力社保部门申请创业担保贷款"⟩
theorem rule_01a011b1d5d0_25 (x : Request) :
    basis check_01a011b1d5d0_25 x = .allowed ↔ established check_01a011b1d5d0_25 x :=
  basis_iff check_01a011b1d5d0_25 x
example : tests check_01a011b1d5d0_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第二十六条（节选）　农村集体经济组织可以根据实际情况提供相关的福利待遇。
主体许可行为
-/
def check_50f12768379e_26 : Rule := ⟨.may, none, some "农村集体经济组织", "根据实际情况提供相关的福利待遇"⟩
theorem rule_50f12768379e_26 (x : Request) :
    basis check_50f12768379e_26 x = .allowed ↔ established check_50f12768379e_26 x :=
  basis_iff check_50f12768379e_26 x
example : tests check_50f12768379e_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第十三条（节选）　乡、民族乡、镇人民代表大会举行会议时，可以邀请本行政区域内上级人民代表大会代表列席。
条件许可行为
-/
def check_2469a33f4d6e_13 : Rule := ⟨.may, some "乡、民族乡、镇人民代表大会举行会议时", none, "邀请本行政区域内上级人民代表大会代表列席"⟩
theorem rule_2469a33f4d6e_13 (x : Request) :
    basis check_2469a33f4d6e_13 x = .allowed ↔ established check_2469a33f4d6e_13 x :=
  basis_iff check_2469a33f4d6e_13 x
example : tests check_2469a33f4d6e_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第四十三条（节选）　有乡、民族乡、镇人民代表大会代表三人以上的居民地区或者生产单位可以组织代表小组。
主体许可行为
-/
def check_2469a33f4d6e_43 : Rule := ⟨.may, none, some "有乡、民族乡、镇人民代表大会代表三人以上的居民地区或者生产单位", "组织代表小组"⟩
theorem rule_2469a33f4d6e_43 (x : Request) :
    basis check_2469a33f4d6e_43 x = .allowed ↔ established check_2469a33f4d6e_43 x :=
  basis_iff check_2469a33f4d6e_43 x
example : tests check_2469a33f4d6e_43 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第四十五条（节选）　乡、民族乡、镇人民代表大会代表在本级人民代表大会闭会期间，有权向本级人民代表大会主席团提出对各方面工作的建议、批评和意见。
条件权利行使
-/
def check_2469a33f4d6e_45 : Rule := ⟨.right, some "乡、民族乡、镇人民代表大会代表在本级人民代表大会闭会期间", none, "向本级人民代表大会主席团提出对各方面工作的建议、批评和意见"⟩
theorem rule_2469a33f4d6e_45 (x : Request) :
    basis check_2469a33f4d6e_45 x = .entitled ↔ established check_2469a33f4d6e_45 x :=
  basis_iff check_2469a33f4d6e_45 x
example : tests check_2469a33f4d6e_45 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第十一条（节选）　经营性人力资源服务机构提供免费职业介绍、就业见习等公益性人力资源服务的，可以按照国家和市级有关规定申请相关财政补贴。
条件许可行为
-/
def check_36aa6ed1d30c_11 : Rule := ⟨.may, some "经营性人力资源服务机构提供免费职业介绍、就业见习等公益性人力资源服务的", none, "按照国家和市级有关规定申请相关财政补贴"⟩
theorem rule_36aa6ed1d30c_11 (x : Request) :
    basis check_36aa6ed1d30c_11 x = .allowed ↔ established check_36aa6ed1d30c_11 x :=
  basis_iff check_36aa6ed1d30c_11 x
example : tests check_36aa6ed1d30c_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第三十八条（节选）　市、区县（自治县）人力资源社会保障行政部门可以依法公示或者引导经营性人力资源服务机构依法公示年度报告的有关内容。
主体许可行为
-/
def check_36aa6ed1d30c_38 : Rule := ⟨.may, none, some "市、区县（自治县）人力资源社会保障行政部门", "依法公示或者引导经营性人力资源服务机构依法公示年度报告的有关内容"⟩
theorem rule_36aa6ed1d30c_38 (x : Request) :
    basis check_36aa6ed1d30c_38 x = .allowed ↔ established check_36aa6ed1d30c_38 x :=
  basis_iff check_36aa6ed1d30c_38 x
example : tests check_36aa6ed1d30c_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第四十三条（节选）　公民、法人或者其他组织对卫生健康主管部门和其他行政机关作出的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_300e74380f35_43 : Rule := ⟨.may, some "公民、法人或者其他组织对卫生健康主管部门和其他行政机关作出的具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_300e74380f35_43 (x : Request) :
    basis check_300e74380f35_43 x = .allowed ↔ established check_300e74380f35_43 x :=
  basis_iff check_300e74380f35_43 x
example : tests check_300e74380f35_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第二条（节选）　在市人民代表大会会议期间和闭会期间，代表有权向市人民代表大会及其常务委员会提出对各方面工作的建议、批评和意见。
条件权利行使
-/
def check_4dde4c1cf394_2 : Rule := ⟨.right, some "在市人民代表大会会议期间和闭会期间", some "代表", "向市人民代表大会及其常务委员会提出对各方面工作的建议、批评和意见"⟩
theorem rule_4dde4c1cf394_2 (x : Request) :
    basis check_4dde4c1cf394_2 x = .entitled ↔ established check_4dde4c1cf394_2 x :=
  basis_iff check_4dde4c1cf394_2 x
example : tests check_4dde4c1cf394_2 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第三十一条（节选）　市人民代表大会常务委员会可以组织代表对承办单位办理代表建议、批评和意见的工作情况开展专项检查。
主体许可行为
-/
def check_4dde4c1cf394_31 : Rule := ⟨.may, none, some "市人民代表大会常务委员会", "组织代表对承办单位办理代表建议、批评和意见的工作情况开展专项检查"⟩
theorem rule_4dde4c1cf394_31 (x : Request) :
    basis check_4dde4c1cf394_31 x = .allowed ↔ established check_4dde4c1cf394_31 x :=
  basis_iff check_4dde4c1cf394_31 x
example : tests check_4dde4c1cf394_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第三十七条（节选）　市人民代表大会常务委员会办公厅、市人民政府办公厅和有关机关、组织可以对办理工作成绩显著的承办单位和承办人员给予表彰。
主体许可行为
-/
def check_4dde4c1cf394_37 : Rule := ⟨.may, none, some "市人民代表大会常务委员会办公厅、市人民政府办公厅和有关机关、组织", "对办理工作成绩显著的承办单位和承办人员给予表彰"⟩
theorem rule_4dde4c1cf394_37 (x : Request) :
    basis check_4dde4c1cf394_37 x = .allowed ↔ established check_4dde4c1cf394_37 x :=
  basis_iff check_4dde4c1cf394_37 x
example : tests check_4dde4c1cf394_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文节选
第二十四条（节选）　市人大常委会会议审议代表议案审议结果的报告时，可以邀请提出议案的领衔代表列席会议。
条件许可行为
-/
def check_60e5784da9e6_24 : Rule := ⟨.may, some "市人大常委会会议审议代表议案审议结果的报告时", none, "邀请提出议案的领衔代表列席会议"⟩
theorem rule_60e5784da9e6_24 (x : Request) :
    basis check_60e5784da9e6_24 x = .allowed ↔ established check_60e5784da9e6_24 x :=
  basis_iff check_60e5784da9e6_24 x
example : tests check_60e5784da9e6_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第十四条（节选）　本市公民及有关人员可以按照有关规定旁听常委会全体会议。
主体许可行为
-/
def check_e4757f3902c2_14 : Rule := ⟨.may, none, some "本市公民及有关人员", "按照有关规定旁听常委会全体会议"⟩
theorem rule_e4757f3902c2_14 (x : Request) :
    basis check_e4757f3902c2_14 x = .allowed ↔ established check_e4757f3902c2_14 x :=
  basis_iff check_e4757f3902c2_14 x
example : tests check_e4757f3902c2_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第三十二条（节选）　市人民政府可以委托有关部门主要负责人到会报告。
主体许可行为
-/
def check_e4757f3902c2_32 : Rule := ⟨.may, none, some "市人民政府", "委托有关部门主要负责人到会报告"⟩
theorem rule_e4757f3902c2_32 (x : Request) :
    basis check_e4757f3902c2_32 x = .allowed ↔ established check_e4757f3902c2_32 x :=
  basis_iff check_e4757f3902c2_32 x
example : tests check_e4757f3902c2_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第三十四条（节选）　常委会会议审议报告后，可以对报告作出决议或决定。
条件许可行为
-/
def check_e4757f3902c2_34 : Rule := ⟨.may, some "常委会会议审议报告后", none, "对报告作出决议或决定"⟩
theorem rule_e4757f3902c2_34 (x : Request) :
    basis check_e4757f3902c2_34 x = .allowed ↔ established check_e4757f3902c2_34 x :=
  basis_iff check_e4757f3902c2_34 x
example : tests check_e4757f3902c2_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第四十三条（节选）　市人民代表大会有关专门委员会在审查或者审议本规则第四十一条、第四十二条所列事项时，可以邀请市人民代表大会其他专门委员会、部分代表列席会议。
条件许可行为
-/
def check_d51fe30272d4_43 : Rule := ⟨.may, some "市人民代表大会有关专门委员会在审查或者审议本规则第四十一条、第四十二条所列事项时", none, "邀请市人民代表大会其他专门委员会、部分代表列席会议"⟩
theorem rule_d51fe30272d4_43 (x : Request) :
    basis check_d51fe30272d4_43 x = .allowed ↔ established check_d51fe30272d4_43 x :=
  basis_iff check_d51fe30272d4_43 x
example : tests check_d51fe30272d4_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第六十四条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_d51fe30272d4_64 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_d51fe30272d4_64 (x : Request) :
    basis check_d51fe30272d4_64 x = .allowed ↔ established check_d51fe30272d4_64 x :=
  basis_iff check_d51fe30272d4_64 x
example : tests check_d51fe30272d4_64 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第三十二条（节选）　当事人不履行调解协议或者达成协议后反悔的，可以向人民法院起诉。
条件许可行为
-/
def check_d7c2c61d3d90_32 : Rule := ⟨.may, some "当事人不履行调解协议或者达成协议后反悔的", none, "向人民法院起诉"⟩
theorem rule_d7c2c61d3d90_32 (x : Request) :
    basis check_d7c2c61d3d90_32 x = .allowed ↔ established check_d7c2c61d3d90_32 x :=
  basis_iff check_d7c2c61d3d90_32 x
example : tests check_d7c2c61d3d90_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286962b12800
原文节选
第四十六条（节选）　当事人对人民防空主管部门的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_5bd3ef40f0e4_46 : Rule := ⟨.may, some "当事人对人民防空主管部门的具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_5bd3ef40f0e4_46 (x : Request) :
    basis check_5bd3ef40f0e4_46 x = .allowed ↔ established check_5bd3ef40f0e4_46 x :=
  basis_iff check_5bd3ef40f0e4_46 x
example : tests check_5bd3ef40f0e4_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第三十条（节选）　动产担保双方当事人可以约定担保权益涵盖担保物本身及其将来产生的产品、收益、替代品等资产。
主体许可行为
-/
def check_f5a18c8da102_30 : Rule := ⟨.may, none, some "动产担保双方当事人", "约定担保权益涵盖担保物本身及其将来产生的产品、收益、替代品等资产"⟩
theorem rule_f5a18c8da102_30 (x : Request) :
    basis check_f5a18c8da102_30 x = .allowed ↔ established check_f5a18c8da102_30 x :=
  basis_iff check_f5a18c8da102_30 x
example : tests check_f5a18c8da102_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第六条（节选）　公民、法人和其他组织有权举报和投诉妨碍开放的行为。
主体权利行使
-/
def check_6021afe05ab6_6 : Rule := ⟨.right, none, some "公民、法人和其他组织", "举报和投诉妨碍开放的行为"⟩
theorem rule_6021afe05ab6_6 (x : Request) :
    basis check_6021afe05ab6_6 x = .entitled ↔ established check_6021afe05ab6_6 x :=
  basis_iff check_6021afe05ab6_6 x
example : tests check_6021afe05ab6_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第四十三条（节选）　公民、法人或者其他组织发现可能造成社会影响的重大、紧急信访事项和信访信息时，可以就近向有关国家机关报告。
条件许可行为
-/
def check_1c2cf33144fc_43 : Rule := ⟨.may, some "公民、法人或者其他组织发现可能造成社会影响的重大、紧急信访事项和信访信息时", none, "就近向有关国家机关报告"⟩
theorem rule_1c2cf33144fc_43 (x : Request) :
    basis check_1c2cf33144fc_43 x = .allowed ↔ established check_1c2cf33144fc_43 x :=
  basis_iff check_1c2cf33144fc_43 x
example : tests check_1c2cf33144fc_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第三十七条（节选）　劝阻无效的，有权拒绝为其提供服务。
条件权利行使
-/
def check_e8bbcef12b25_37 : Rule := ⟨.right, some "劝阻无效的", none, "拒绝为其提供服务"⟩
theorem rule_e8bbcef12b25_37 (x : Request) :
    basis check_e8bbcef12b25_37 x = .entitled ↔ established check_e8bbcef12b25_37 x :=
  basis_iff check_e8bbcef12b25_37 x
example : tests check_e8bbcef12b25_37 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第四十三条（节选）　市、区县（自治县）人民政府可以组织公路管理机构、道路运输管理机构、公安机关交通管理部门、安全生产监督管理部门等有关行政管理部门开展超限运输治理联合执法。
主体许可行为
-/
def check_bd6e978d743a_43 : Rule := ⟨.may, none, some "市、区县（自治县）人民政府", "组织公路管理机构、道路运输管理机构、公安机关交通管理部门、安全生产监督管理部门等有关行政管理部门开展超限运输治理联合执法"⟩
theorem rule_bd6e978d743a_43 (x : Request) :
    basis check_bd6e978d743a_43 x = .allowed ↔ established check_bd6e978d743a_43 x :=
  basis_iff check_bd6e978d743a_43 x
example : tests check_bd6e978d743a_43 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第七十条（节选）　涉及乡道的，公路管理机构可以委托乡（镇）人民政府、街道办事处实施；
条件许可行为
-/
def check_bd6e978d743a_70 : Rule := ⟨.may, some "涉及乡道的", some "公路管理机构", "委托乡（镇）人民政府、街道办事处实施"⟩
theorem rule_bd6e978d743a_70 (x : Request) :
    basis check_bd6e978d743a_70 x = .allowed ↔ established check_bd6e978d743a_70 x :=
  basis_iff check_bd6e978d743a_70 x
example : tests check_bd6e978d743a_70 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第八条（节选）　难以控制的，可以就地捕灭。
条件许可行为
-/
def check_94ba3c592b64_8 : Rule := ⟨.may, some "难以控制的", none, "就地捕灭"⟩
theorem rule_94ba3c592b64_8 (x : Request) :
    basis check_94ba3c592b64_8 x = .allowed ↔ established check_94ba3c592b64_8 x :=
  basis_iff check_94ba3c592b64_8 x
example : tests check_94ba3c592b64_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第三十二条（节选）　区县（自治县）人民政府可以通过政府购买服务等方式为符合条件的老年人设置家庭养老床位、家庭病床。
主体许可行为
-/
def check_d1e863f783fb_32 : Rule := ⟨.may, none, some "区县（自治县）人民政府", "通过政府购买服务等方式为符合条件的老年人设置家庭养老床位、家庭病床"⟩
theorem rule_d1e863f783fb_32 (x : Request) :
    basis check_d1e863f783fb_32 x = .allowed ↔ established check_d1e863f783fb_32 x :=
  basis_iff check_d1e863f783fb_32 x
example : tests check_d1e863f783fb_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第五十七条（节选）　提供养老服务的机构吸纳高校毕业生、就业困难人员等就业的，可以按照规定享受社会保险补贴、就业见习补贴等政策。
条件许可行为
-/
def check_d1e863f783fb_57 : Rule := ⟨.may, some "提供养老服务的机构吸纳高校毕业生、就业困难人员等就业的", none, "按照规定享受社会保险补贴、就业见习补贴等政策"⟩
theorem rule_d1e863f783fb_57 (x : Request) :
    basis check_d1e863f783fb_57 x = .allowed ↔ established check_d1e863f783fb_57 x :=
  basis_iff check_d1e863f783fb_57 x
example : tests check_d1e863f783fb_57 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第二十六条（节选）　因农业机械产品质量、维修质量或者作业质量发生争议的，当事人可以协商解决；
条件许可行为
-/
def check_546193f402a3_26 : Rule := ⟨.may, some "因农业机械产品质量、维修质量或者作业质量发生争议的", some "当事人", "协商解决"⟩
theorem rule_546193f402a3_26 (x : Request) :
    basis check_546193f402a3_26 x = .allowed ↔ established check_546193f402a3_26 x :=
  basis_iff check_546193f402a3_26 x
example : tests check_546193f402a3_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751a5f4d5a60
原文节选
第二十一条（节选）　农村集体经济组织可以委托乡镇人民政府、街道办事处或者经财政部门批准设立从事会计代理记账业务的中介机构代理记账。
主体许可行为
-/
def check_10fd189dace9_21 : Rule := ⟨.may, none, some "农村集体经济组织", "委托乡镇人民政府、街道办事处或者经财政部门批准设立从事会计代理记账业务的中介机构代理记账"⟩
theorem rule_10fd189dace9_21 (x : Request) :
    basis check_10fd189dace9_21 x = .allowed ↔ established check_10fd189dace9_21 x :=
  basis_iff check_10fd189dace9_21 x
example : tests check_10fd189dace9_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第十条（节选）　任何单位和个人有权对破坏、损害历史文化资源的行为进行劝阻和举报。
主体权利行使
-/
def check_ddf2fb5a196c_10 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏、损害历史文化资源的行为进行劝阻和举报"⟩
theorem rule_ddf2fb5a196c_10 (x : Request) :
    basis check_ddf2fb5a196c_10 x = .entitled ↔ established check_ddf2fb5a196c_10 x :=
  basis_iff check_ddf2fb5a196c_10 x
example : tests check_ddf2fb5a196c_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第四十六条（节选）　市、区县（自治县）人民政府及有关市级部门可以通过政策激励、资金补助等方式鼓励和支持具备传统建造技艺的工匠和传统建筑材料生产、供应单位参与保护工作。
主体许可行为
-/
def check_ddf2fb5a196c_46 : Rule := ⟨.may, none, some "市、区县（自治县）人民政府及有关市级部门", "通过政策激励、资金补助等方式鼓励和支持具备传统建造技艺的工匠和传统建筑材料生产、供应单位参与保护工作"⟩
theorem rule_ddf2fb5a196c_46 (x : Request) :
    basis check_ddf2fb5a196c_46 x = .allowed ↔ established check_ddf2fb5a196c_46 x :=
  basis_iff check_ddf2fb5a196c_46 x
example : tests check_ddf2fb5a196c_46 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d98dafb25fb8
原文节选
第二十五条（节选）　因迟报、漏报、瞒报、谎报等产生危害后果或者不良影响的，国家安全机关可以给予警告、通报批评。
条件许可行为
-/
def check_60242b3cbdaf_25 : Rule := ⟨.may, some "因迟报、漏报、瞒报、谎报等产生危害后果或者不良影响的", some "国家安全机关", "给予警告、通报批评"⟩
theorem rule_60242b3cbdaf_25 (x : Request) :
    basis check_60242b3cbdaf_25 x = .allowed ↔ established check_60242b3cbdaf_25 x :=
  basis_iff check_60242b3cbdaf_25 x
example : tests check_60242b3cbdaf_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文节选
第十二条（节选）　台湾同胞投资企业可以申请智能化、绿色化等示范和专精特新、高新技术企业认定。
主体许可行为
-/
def check_da46986c004a_12 : Rule := ⟨.may, none, some "台湾同胞投资企业", "申请智能化、绿色化等示范和专精特新、高新技术企业认定"⟩
theorem rule_da46986c004a_12 (x : Request) :
    basis check_da46986c004a_12 x = .allowed ↔ established check_da46986c004a_12 x :=
  basis_iff check_da46986c004a_12 x
example : tests check_da46986c004a_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第二十九条（节选）　人大常委会可以决定撤销由其决定任命、任命的国家权力机关、监察机关、审判机关、检察机关中工作人员的职务。
主体许可行为
-/
def check_d247b3f1c772_29 : Rule := ⟨.may, none, some "人大常委会", "决定撤销由其决定任命、任命的国家权力机关、监察机关、审判机关、检察机关中工作人员的职务"⟩
theorem rule_d247b3f1c772_29 (x : Request) :
    basis check_d247b3f1c772_29 x = .allowed ↔ established check_d247b3f1c772_29 x :=
  basis_iff check_d247b3f1c772_29 x
example : tests check_d247b3f1c772_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第四十三条（节选）　人大常委会对规范性文件的主动审查工作结束后，备案审查工作机构可以通过备案审查信息平台向制定机关反馈审查结论。
条件许可行为
-/
def check_db50c4654fe3_43 : Rule := ⟨.may, some "人大常委会对规范性文件的主动审查工作结束后", some "备案审查工作机构", "通过备案审查信息平台向制定机关反馈审查结论"⟩
theorem rule_db50c4654fe3_43 (x : Request) :
    basis check_db50c4654fe3_43 x = .allowed ↔ established check_db50c4654fe3_43 x :=
  basis_iff check_db50c4654fe3_43 x
example : tests check_db50c4654fe3_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第十条（节选）　登记机构认为有必要的，可以就有关登记事项进行公告。
条件许可行为
-/
def check_093e81c0475a_10 : Rule := ⟨.may, some "登记机构认为有必要的", none, "就有关登记事项进行公告"⟩
theorem rule_093e81c0475a_10 (x : Request) :
    basis check_093e81c0475a_10 x = .allowed ↔ established check_093e81c0475a_10 x :=
  basis_iff check_093e81c0475a_10 x
example : tests check_093e81c0475a_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第二十二条（节选）　登记机构将申请登记事项记载于不动产登记簿之前，申请人可以撤回登记申请。
条件许可行为
-/
def check_093e81c0475a_22 : Rule := ⟨.may, some "登记机构将申请登记事项记载于不动产登记簿之前", some "申请人", "撤回登记申请"⟩
theorem rule_093e81c0475a_22 (x : Request) :
    basis check_093e81c0475a_22 x = .allowed ↔ established check_093e81c0475a_22 x :=
  basis_iff check_093e81c0475a_22 x
example : tests check_093e81c0475a_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第七十条（节选）　因异议登记申请不当给权利人造成损害的，权利人可以向申请人请求损害赔偿。
条件许可行为
-/
def check_093e81c0475a_70 : Rule := ⟨.may, some "因异议登记申请不当给权利人造成损害的", some "权利人", "向申请人请求损害赔偿"⟩
theorem rule_093e81c0475a_70 (x : Request) :
    basis check_093e81c0475a_70 x = .allowed ↔ established check_093e81c0475a_70 x :=
  basis_iff check_093e81c0475a_70 x
example : tests check_093e81c0475a_70 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第六十一条（节选）　农村村民经批准迁建住宅的，可以书面委托乡（镇）人民政府、街道办事处办理原有不动产权证的注销登记手续。
条件许可行为
-/
def check_22e4e7aa1373_61 : Rule := ⟨.may, some "农村村民经批准迁建住宅的", none, "书面委托乡（镇）人民政府、街道办事处办理原有不动产权证的注销登记手续"⟩
theorem rule_22e4e7aa1373_61 (x : Request) :
    basis check_22e4e7aa1373_61 x = .allowed ↔ established check_22e4e7aa1373_61 x :=
  basis_iff check_22e4e7aa1373_61 x
example : tests check_22e4e7aa1373_61 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第十四条（节选）　市人民代表大会有关专门委员会、市人民代表大会常务委员会有关工作机构和市人民政府有关部门认为立法项目建议具有立法必要性、可行性的，可以提出法规立项申请。
条件许可行为
-/
def check_6e1533977beb_14 : Rule := ⟨.may, some "市人民代表大会有关专门委员会、市人民代表大会常务委员会有关工作机构和市人民政府有关部门认为立法项目建议具有立法必要性、可行性的", none, "提出法规立项申请"⟩
theorem rule_6e1533977beb_14 (x : Request) :
    basis check_6e1533977beb_14 x = .allowed ↔ established check_6e1533977beb_14 x :=
  basis_iff check_6e1533977beb_14 x
example : tests check_6e1533977beb_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第三十五条（节选）　主任会议认为法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向市人民代表大会常务委员会提出。
条件许可行为
-/
def check_6e1533977beb_35 : Rule := ⟨.may, some "主任会议认为法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向市人民代表大会常务委员会提出"⟩
theorem rule_6e1533977beb_35 (x : Request) :
    basis check_6e1533977beb_35 x = .allowed ↔ established check_6e1533977beb_35 x :=
  basis_iff check_6e1533977beb_35 x
example : tests check_6e1533977beb_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第三十九条（节选）　各方面的意见比较一致的，可以经两次市人民代表大会常务委员会会议审议后交付表决；
条件许可行为
-/
def check_6e1533977beb_39 : Rule := ⟨.may, some "各方面的意见比较一致的", none, "经两次市人民代表大会常务委员会会议审议后交付表决"⟩
theorem rule_6e1533977beb_39 (x : Request) :
    basis check_6e1533977beb_39 x = .allowed ↔ established check_6e1533977beb_39 x :=
  basis_iff check_6e1533977beb_39 x
example : tests check_6e1533977beb_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第七十二条（节选）　市人民代表大会有关专门委员会、市人民代表大会常务委员会有关工作机构可以组织对有关法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_6e1533977beb_72 : Rule := ⟨.may, none, some "市人民代表大会有关专门委员会、市人民代表大会常务委员会有关工作机构", "组织对有关法规或者法规中有关规定进行立法后评估"⟩
theorem rule_6e1533977beb_72 (x : Request) :
    basis check_6e1533977beb_72 x = .allowed ↔ established check_6e1533977beb_72 x :=
  basis_iff check_6e1533977beb_72 x
example : tests check_6e1533977beb_72 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第十七条（节选）　市人民政府可以委托市城乡规划主管部门审批。
主体许可行为
-/
def check_be7bfb6ca5d0_17 : Rule := ⟨.may, none, some "市人民政府", "委托市城乡规划主管部门审批"⟩
theorem rule_be7bfb6ca5d0_17 (x : Request) :
    basis check_be7bfb6ca5d0_17 x = .allowed ↔ established check_be7bfb6ca5d0_17 x :=
  basis_iff check_be7bfb6ca5d0_17 x
example : tests check_be7bfb6ca5d0_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第四十三条（节选）　组织编制机关可以根据总体规划评估报告编制年度实施规划或者近期建设规划。
主体许可行为
-/
def check_be7bfb6ca5d0_43 : Rule := ⟨.may, none, some "组织编制机关", "根据总体规划评估报告编制年度实施规划或者近期建设规划"⟩
theorem rule_be7bfb6ca5d0_43 (x : Request) :
    basis check_be7bfb6ca5d0_43 x = .allowed ↔ established check_be7bfb6ca5d0_43 x :=
  basis_iff check_be7bfb6ca5d0_43 x
example : tests check_be7bfb6ca5d0_43 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第八十三条（节选）　当事人逾期未缴纳罚款、未上缴被处没收的违法收入的，可以每日按照罚款数额、没收数额的百分之三加处罚款。
条件许可行为
-/
def check_be7bfb6ca5d0_83 : Rule := ⟨.may, some "当事人逾期未缴纳罚款、未上缴被处没收的违法收入的", none, "每日按照罚款数额、没收数额的百分之三加处罚款"⟩
theorem rule_be7bfb6ca5d0_83 (x : Request) :
    basis check_be7bfb6ca5d0_83 x = .allowed ↔ established check_be7bfb6ca5d0_83 x :=
  basis_iff check_be7bfb6ca5d0_83 x
example : tests check_be7bfb6ca5d0_83 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第九十一条（节选）　情节严重的，城乡规划主管部门可以提请有关主管部门依法处理。
条件许可行为
-/
def check_be7bfb6ca5d0_91 : Rule := ⟨.may, some "情节严重的", some "城乡规划主管部门", "提请有关主管部门依法处理"⟩
theorem rule_be7bfb6ca5d0_91 (x : Request) :
    basis check_be7bfb6ca5d0_91 x = .allowed ↔ established check_be7bfb6ca5d0_91 x :=
  basis_iff check_be7bfb6ca5d0_91 x
example : tests check_be7bfb6ca5d0_91 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第四十六条（节选）　基层法律服务所赔偿后，可以向有故意或者重大过失行为的基层法律服务工作者追偿。
条件许可行为
-/
def check_6ddbca4bca15_46 : Rule := ⟨.may, some "基层法律服务所赔偿后", none, "向有故意或者重大过失行为的基层法律服务工作者追偿"⟩
theorem rule_6ddbca4bca15_46 (x : Request) :
    basis check_6ddbca4bca15_46 x = .allowed ↔ established check_6ddbca4bca15_46 x :=
  basis_iff check_6ddbca4bca15_46 x
example : tests check_6ddbca4bca15_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第十八条（节选）　表示反对的，可以另选他人。
条件许可行为
-/
def check_a75e051f3c19_18 : Rule := ⟨.may, some "表示反对的", none, "另选他人"⟩
theorem rule_a75e051f3c19_18 (x : Request) :
    basis check_a75e051f3c19_18 x = .allowed ↔ established check_a75e051f3c19_18 x :=
  basis_iff check_a75e051f3c19_18 x
example : tests check_a75e051f3c19_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第二十二条（节选）　提出质询案的代表半数以上对答复不满意的，可以要求受质询机关再作答复。
条件许可行为
-/
def check_a75e051f3c19_22 : Rule := ⟨.may, some "提出质询案的代表半数以上对答复不满意的", none, "要求受质询机关再作答复"⟩
theorem rule_a75e051f3c19_22 (x : Request) :
    basis check_a75e051f3c19_22 x = .allowed ↔ established check_a75e051f3c19_22 x :=
  basis_iff check_a75e051f3c19_22 x
example : tests check_a75e051f3c19_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第二十六条（节选）　代表有权向本级人民代表大会提出对各方面工作的建议、批评和意见。
主体权利行使
-/
def check_a75e051f3c19_26 : Rule := ⟨.right, none, some "代表", "向本级人民代表大会提出对各方面工作的建议、批评和意见"⟩
theorem rule_a75e051f3c19_26 (x : Request) :
    basis check_a75e051f3c19_26 x = .entitled ↔ established check_a75e051f3c19_26 x :=
  basis_iff check_a75e051f3c19_26 x
example : tests check_a75e051f3c19_26 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第二十八条（节选）　代表可以通过多种方式听取、反映原选区选民或者原选举单位的意见和要求。
主体许可行为
-/
def check_a75e051f3c19_28 : Rule := ⟨.may, none, some "代表", "通过多种方式听取、反映原选区选民或者原选举单位的意见和要求"⟩
theorem rule_a75e051f3c19_28 (x : Request) :
    basis check_a75e051f3c19_28 x = .allowed ↔ established check_a75e051f3c19_28 x :=
  basis_iff check_a75e051f3c19_28 x
example : tests check_a75e051f3c19_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第三十八条（节选）　乡、民族乡、镇的人民代表大会代表可以参加对本级人民政府的专项工作的调研和评议。
主体许可行为
-/
def check_a75e051f3c19_38 : Rule := ⟨.may, none, some "乡、民族乡、镇的人民代表大会代表", "参加对本级人民政府的专项工作的调研和评议"⟩
theorem rule_a75e051f3c19_38 (x : Request) :
    basis check_a75e051f3c19_38 x = .allowed ↔ established check_a75e051f3c19_38 x :=
  basis_iff check_a75e051f3c19_38 x
example : tests check_a75e051f3c19_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第三十九条（节选）　区县（自治县）人民代表大会代表可以列席原选区所在的乡、民族乡、镇的人民代表大会会议。
主体许可行为
-/
def check_a75e051f3c19_39 : Rule := ⟨.may, none, some "区县（自治县）人民代表大会代表", "列席原选区所在的乡、民族乡、镇的人民代表大会会议"⟩
theorem rule_a75e051f3c19_39 (x : Request) :
    basis check_a75e051f3c19_39 x = .allowed ↔ established check_a75e051f3c19_39 x :=
  basis_iff check_a75e051f3c19_39 x
example : tests check_a75e051f3c19_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第四十一条（节选）　代表在本级人民代表大会闭会期间，有权向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见。
条件权利行使
-/
def check_a75e051f3c19_41 : Rule := ⟨.right, some "代表在本级人民代表大会闭会期间", none, "向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见"⟩
theorem rule_a75e051f3c19_41 (x : Request) :
    basis check_a75e051f3c19_41 x = .entitled ↔ established check_a75e051f3c19_41 x :=
  basis_iff check_a75e051f3c19_41 x
example : tests check_a75e051f3c19_41 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第七十二条（节选）　选民或者选举单位有权依法罢免自己选出的代表。
主体权利行使
-/
def check_a75e051f3c19_72 : Rule := ⟨.right, none, some "选民或者选举单位", "依法罢免自己选出的代表"⟩
theorem rule_a75e051f3c19_72 (x : Request) :
    basis check_a75e051f3c19_72 x = .entitled ↔ established check_a75e051f3c19_72 x :=
  basis_iff check_a75e051f3c19_72 x
example : tests check_a75e051f3c19_72 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第三十二条（节选）　各政党、各人民团体可以联合或者单独推荐代表候选人。
主体许可行为
-/
def check_2a1150c521ab_32 : Rule := ⟨.may, none, some "各政党、各人民团体", "联合或者单独推荐代表候选人"⟩
theorem rule_2a1150c521ab_32 (x : Request) :
    basis check_2a1150c521ab_32 x = .allowed ↔ established check_2a1150c521ab_32 x :=
  basis_iff check_2a1150c521ab_32 x
example : tests check_2a1150c521ab_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第四十二条（节选）　选民如果是文盲或者因残疾不能写选票的，可以委托他信任的人代写。
条件许可行为
-/
def check_2a1150c521ab_42 : Rule := ⟨.may, some "选民如果是文盲或者因残疾不能写选票的", none, "委托他信任的人代写"⟩
theorem rule_2a1150c521ab_42 (x : Request) :
    basis check_2a1150c521ab_42 x = .allowed ↔ established check_2a1150c521ab_42 x :=
  basis_iff check_2a1150c521ab_42 x
example : tests check_2a1150c521ab_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第五十四条（节选）　选民或者选举单位有权依法罢免自己选出的代表。
主体权利行使
-/
def check_2a1150c521ab_54 : Rule := ⟨.right, none, some "选民或者选举单位", "依法罢免自己选出的代表"⟩
theorem rule_2a1150c521ab_54 (x : Request) :
    basis check_2a1150c521ab_54 x = .entitled ↔ established check_2a1150c521ab_54 x :=
  basis_iff check_2a1150c521ab_54 x
example : tests check_2a1150c521ab_54 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第五十九条（节选）　区县（自治县）的人民代表大会代表可以向本级人民代表大会常务委员会书面提出辞职。
主体许可行为
-/
def check_2a1150c521ab_59 : Rule := ⟨.may, none, some "区县（自治县）的人民代表大会代表", "向本级人民代表大会常务委员会书面提出辞职"⟩
theorem rule_2a1150c521ab_59 (x : Request) :
    basis check_2a1150c521ab_59 x = .allowed ↔ established check_2a1150c521ab_59 x :=
  basis_iff check_2a1150c521ab_59 x
example : tests check_2a1150c521ab_59 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第八条（节选）　达不成协议的，当事人可以申请村（居）民委员会、乡镇人民政府、街道办事处等进行调解。
条件许可行为
-/
def check_209bd84f4ce5_8 : Rule := ⟨.may, some "达不成协议的", some "当事人", "申请村（居）民委员会、乡镇人民政府、街道办事处等进行调解"⟩
theorem rule_209bd84f4ce5_8 (x : Request) :
    basis check_209bd84f4ce5_8 x = .allowed ↔ established check_209bd84f4ce5_8 x :=
  basis_iff check_209bd84f4ce5_8 x
example : tests check_209bd84f4ce5_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第二十二条（节选）　集体经济组织可以依法保留股份。
主体许可行为
-/
def check_209bd84f4ce5_22 : Rule := ⟨.may, none, some "集体经济组织", "依法保留股份"⟩
theorem rule_209bd84f4ce5_22 (x : Request) :
    basis check_209bd84f4ce5_22 x = .allowed ↔ established check_209bd84f4ce5_22 x :=
  basis_iff check_209bd84f4ce5_22 x
example : tests check_209bd84f4ce5_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第三十条（节选）　当事人因遭受家庭暴力或者面临家庭暴力现实危险的，可以依法向人民法院申请人身安全保护令。
条件许可行为
-/
def check_dc0456dfb0b0_30 : Rule := ⟨.may, some "当事人因遭受家庭暴力或者面临家庭暴力现实危险的", none, "依法向人民法院申请人身安全保护令"⟩
theorem rule_dc0456dfb0b0_30 (x : Request) :
    basis check_dc0456dfb0b0_30 x = .allowed ↔ established check_dc0456dfb0b0_30 x :=
  basis_iff check_dc0456dfb0b0_30 x
example : tests check_dc0456dfb0b0_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第三十六条（节选）　被申请人不履行或者违反人身安全保护令的，申请人可以向人民法院申请强制执行。
条件许可行为
-/
def check_dc0456dfb0b0_36 : Rule := ⟨.may, some "被申请人不履行或者违反人身安全保护令的", some "申请人", "向人民法院申请强制执行"⟩
theorem rule_dc0456dfb0b0_36 (x : Request) :
    basis check_dc0456dfb0b0_36 x = .allowed ↔ established check_dc0456dfb0b0_36 x :=
  basis_iff check_dc0456dfb0b0_36 x
example : tests check_dc0456dfb0b0_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第二十三条（节选）　人大常委会在听取和审议专项工作报告时，可以组织人大常委会组成人员、部分本级人大代表对报告机关的专项工作进行评议；
条件许可行为
-/
def check_5da8a2c44507_23 : Rule := ⟨.may, some "人大常委会在听取和审议专项工作报告时", none, "组织人大常委会组成人员、部分本级人大代表对报告机关的专项工作进行评议"⟩
theorem rule_5da8a2c44507_23 (x : Request) :
    basis check_5da8a2c44507_23 x = .allowed ↔ established check_5da8a2c44507_23 x :=
  basis_iff check_5da8a2c44507_23 x
example : tests check_5da8a2c44507_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第三十一条（节选）　执法检查前，人大有关专门委员会或者常委会有关工作机构可以对重点问题开展专题调研。
条件许可行为
-/
def check_5da8a2c44507_31 : Rule := ⟨.may, some "执法检查前", some "人大有关专门委员会或者常委会有关工作机构", "对重点问题开展专题调研"⟩
theorem rule_5da8a2c44507_31 (x : Request) :
    basis check_5da8a2c44507_31 x = .allowed ↔ established check_5da8a2c44507_31 x :=
  basis_iff check_5da8a2c44507_31 x
example : tests check_5da8a2c44507_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第六十四条（节选）　人大常委会可以决定撤销由其任命的国家权力机关、监察机关、审判机关、检察机关中工作人员的职务。
主体许可行为
-/
def check_5da8a2c44507_64 : Rule := ⟨.may, none, some "人大常委会", "决定撤销由其任命的国家权力机关、监察机关、审判机关、检察机关中工作人员的职务"⟩
theorem rule_5da8a2c44507_64 (x : Request) :
    basis check_5da8a2c44507_64 x = .allowed ↔ established check_5da8a2c44507_64 x :=
  basis_iff check_5da8a2c44507_64 x
example : tests check_5da8a2c44507_64 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第八十条（节选）　市人大常委会对各中级人民法院、成渝金融法院、重庆自由贸易试验区人民法院的审判工作或者市人民检察院各分院、重庆市临江地区人民检察院（重庆铁路运输检察院）的检察工作开展监督时，可以邀请相关区县（自治县）人大常委会参加并发表意见；
条件许可行为
-/
def check_5da8a2c44507_80 : Rule := ⟨.may, some "市人大常委会对各中级人民法院、成渝金融法院、重庆自由贸易试验区人民法院的审判工作或者市人民检察院各分院、重庆市临江地区人民检察院（重庆铁路运输检察院）的检察工作开展监督时", none, "邀请相关区县（自治县）人大常委会参加并发表意见"⟩
theorem rule_5da8a2c44507_80 (x : Request) :
    basis check_5da8a2c44507_80 x = .allowed ↔ established check_5da8a2c44507_80 x :=
  basis_iff check_5da8a2c44507_80 x
example : tests check_5da8a2c44507_80 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第八十五条（节选）　人民政府、监察委员会、人民法院和人民检察院对本级人大常委会有关监督工作的决议、决定有不同意见的，可以向本级人大常委会提出书面报告。
条件许可行为
-/
def check_5da8a2c44507_85 : Rule := ⟨.may, some "人民政府、监察委员会、人民法院和人民检察院对本级人大常委会有关监督工作的决议、决定有不同意见的", none, "向本级人大常委会提出书面报告"⟩
theorem rule_5da8a2c44507_85 (x : Request) :
    basis check_5da8a2c44507_85 x = .allowed ↔ established check_5da8a2c44507_85 x :=
  basis_iff check_5da8a2c44507_85 x
example : tests check_5da8a2c44507_85 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国国旗法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798
原文节选
第九条（节选）　两个以上单位同处一座建筑物或者一座院内的，可以只升挂一面国旗。
条件许可行为
-/
def check_493407d72339_9 : Rule := ⟨.may, some "两个以上单位同处一座建筑物或者一座院内的", none, "只升挂一面国旗"⟩
theorem rule_493407d72339_9 (x : Request) :
    basis check_493407d72339_9 x = .allowed ↔ established check_493407d72339_9 x :=
  basis_iff check_493407d72339_9 x
example : tests check_493407d72339_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国国旗法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798
原文节选
第十条（节选）　升挂国旗时，可以举行升旗仪式。
条件许可行为
-/
def check_493407d72339_10 : Rule := ⟨.may, some "升挂国旗时", none, "举行升旗仪式"⟩
theorem rule_493407d72339_10 (x : Request) :
    basis check_493407d72339_10 x = .allowed ↔ established check_493407d72339_10 x :=
  basis_iff check_493407d72339_10 x
example : tests check_493407d72339_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国国旗法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798
原文节选
第十二条（节选）　公民和组织可以在适当的场所升挂、悬挂、插置、放置国旗。
主体许可行为
-/
def check_493407d72339_12 : Rule := ⟨.may, none, some "公民和组织", "在适当的场所升挂、悬挂、插置、放置国旗"⟩
theorem rule_493407d72339_12 (x : Request) :
    basis check_493407d72339_12 x = .allowed ↔ established check_493407d72339_12 x :=
  basis_iff check_493407d72339_12 x
example : tests check_493407d72339_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea
原文节选
第二十四条（节选）　国有文物收藏单位不具备收藏珍贵文物条件的，文物行政部门可以指定具备条件的国有文物收藏单位代藏。
条件许可行为
-/
def check_03ddb6e88d9a_24 : Rule := ⟨.may, some "国有文物收藏单位不具备收藏珍贵文物条件的", some "文物行政部门", "指定具备条件的国有文物收藏单位代藏"⟩
theorem rule_03ddb6e88d9a_24 (x : Request) :
    basis check_03ddb6e88d9a_24 x = .allowed ↔ established check_03ddb6e88d9a_24 x :=
  basis_iff check_03ddb6e88d9a_24 x
example : tests check_03ddb6e88d9a_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第十二条（节选）　接受婚前医学检查的当事人对检查结果有异议的，可以在接到检查结果之日起十五日内向所在地母婴保健医学技术鉴定委员会申请医学技术鉴定。
条件许可行为
-/
def check_e957d3c4857e_12 : Rule := ⟨.may, some "接受婚前医学检查的当事人对检查结果有异议的", none, "在接到检查结果之日起十五日内向所在地母婴保健医学技术鉴定委员会申请医学技术鉴定"⟩
theorem rule_e957d3c4857e_12 (x : Request) :
    basis check_e957d3c4857e_12 x = .allowed ↔ established check_e957d3c4857e_12 x :=
  basis_iff check_e957d3c4857e_12 x
example : tests check_e957d3c4857e_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第三十一条（节选）　市、区县（自治县）人民政府可以对单位和个人投资的水土流失防治项目采取投资补贴、以奖代补等方式进行扶持。
主体许可行为
-/
def check_8216a44c56b8_31 : Rule := ⟨.may, none, some "市、区县（自治县）人民政府", "对单位和个人投资的水土流失防治项目采取投资补贴、以奖代补等方式进行扶持"⟩
theorem rule_8216a44c56b8_31 (x : Request) :
    basis check_8216a44c56b8_31 x = .allowed ↔ established check_8216a44c56b8_31 x :=
  basis_iff check_8216a44c56b8_31 x
example : tests check_8216a44c56b8_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文节选
第十条（节选）　机关、团体、企业、事业单位可以注册成立红十字志愿服务组织。
主体许可行为
-/
def check_19c49ad7ff09_10 : Rule := ⟨.may, none, some "机关、团体、企业、事业单位", "注册成立红十字志愿服务组织"⟩
theorem rule_19c49ad7ff09_10 (x : Request) :
    basis check_19c49ad7ff09_10 x = .allowed ↔ established check_19c49ad7ff09_10 x :=
  basis_iff check_19c49ad7ff09_10 x
example : tests check_19c49ad7ff09_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第二十六条（节选）　符合破产条件的淹没国有企业可以依法实施破产。
主体许可行为
-/
def check_540e00300e52_26 : Rule := ⟨.may, none, some "符合破产条件的淹没国有企业", "依法实施破产"⟩
theorem rule_540e00300e52_26 (x : Request) :
    basis check_540e00300e52_26 x = .allowed ↔ established check_540e00300e52_26 x :=
  basis_iff check_540e00300e52_26 x
example : tests check_540e00300e52_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第十七条（节选）　审计机关可以对重大经济社会政策措施、重大投资项目、重点专项资金和重大突发事件等进行跟踪审计。
主体许可行为
-/
def check_81c1be8200d1_17 : Rule := ⟨.may, none, some "审计机关", "对重大经济社会政策措施、重大投资项目、重点专项资金和重大突发事件等进行跟踪审计"⟩
theorem rule_81c1be8200d1_17 (x : Request) :
    basis check_81c1be8200d1_17 x = .allowed ↔ established check_81c1be8200d1_17 x :=
  basis_iff check_81c1be8200d1_17 x
example : tests check_81c1be8200d1_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第二十二条（节选）　审计机关进行审计或者专项审计调查时，有权对社会审计机构出具的相关审计报告进行核查。
条件权利行使
-/
def check_81c1be8200d1_22 : Rule := ⟨.right, some "审计机关进行审计或者专项审计调查时", none, "对社会审计机构出具的相关审计报告进行核查"⟩
theorem rule_81c1be8200d1_22 (x : Request) :
    basis check_81c1be8200d1_22 x = .entitled ↔ established check_81c1be8200d1_22 x :=
  basis_iff check_81c1be8200d1_22 x
example : tests check_81c1be8200d1_22 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第三十四条（节选）　被审计单位对审计机关作出的有关财务收支的审计决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_81c1be8200d1_34 : Rule := ⟨.may, some "被审计单位对审计机关作出的有关财务收支的审计决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_81c1be8200d1_34 (x : Request) :
    basis check_81c1be8200d1_34 x = .allowed ↔ established check_81c1be8200d1_34 x :=
  basis_iff check_81c1be8200d1_34 x
example : tests check_81c1be8200d1_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第三十八条（节选）　审计机关可以向政府有关部门通报或者向社会公布审计结果、专项审计调查结果。
主体许可行为
-/
def check_81c1be8200d1_38 : Rule := ⟨.may, none, some "审计机关", "向政府有关部门通报或者向社会公布审计结果、专项审计调查结果"⟩
theorem rule_81c1be8200d1_38 (x : Request) :
    basis check_81c1be8200d1_38 x = .allowed ↔ established check_81c1be8200d1_38 x :=
  basis_iff check_81c1be8200d1_38 x
example : tests check_81c1be8200d1_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市宪法宣誓实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016699f10ca7064e
原文节选
第十条（节选）　集体宣誓人数较多时，可以分批宣誓。
条件许可行为
-/
def check_72b4d846507d_10 : Rule := ⟨.may, some "集体宣誓人数较多时", none, "分批宣誓"⟩
theorem rule_72b4d846507d_10 (x : Request) :
    basis check_72b4d846507d_10 x = .allowed ↔ established check_72b4d846507d_10 x :=
  basis_iff check_72b4d846507d_10 x
example : tests check_72b4d846507d_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第三十一条（节选）　登记失业人员有权享受公共就业服务和就业扶持政策。
主体权利行使
-/
def check_e3ea40d64a96_31 : Rule := ⟨.right, none, some "登记失业人员", "享受公共就业服务和就业扶持政策"⟩
theorem rule_e3ea40d64a96_31 (x : Request) :
    basis check_e3ea40d64a96_31 x = .entitled ↔ established check_e3ea40d64a96_31 x :=
  basis_iff check_e3ea40d64a96_31 x
example : tests check_e3ea40d64a96_31 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第三十二条（节选）　经营性人力资源服务机构为劳动者提供免费就业服务实现就业的，可以向所在地区县（自治县）人力资源和社会保障行政部门申请职业介绍补贴。
条件许可行为
-/
def check_e3ea40d64a96_32 : Rule := ⟨.may, some "经营性人力资源服务机构为劳动者提供免费就业服务实现就业的", none, "向所在地区县（自治县）人力资源和社会保障行政部门申请职业介绍补贴"⟩
theorem rule_e3ea40d64a96_32 (x : Request) :
    basis check_e3ea40d64a96_32 x = .allowed ↔ established check_e3ea40d64a96_32 x :=
  basis_iff check_e3ea40d64a96_32 x
example : tests check_e3ea40d64a96_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第二十六条（节选）　对不便到会场投票的，可以设立若干投票站。
条件许可行为
-/
def check_5dc78122069b_26 : Rule := ⟨.may, some "对不便到会场投票的", none, "设立若干投票站"⟩
theorem rule_5dc78122069b_26 (x : Request) :
    basis check_5dc78122069b_26 x = .allowed ↔ established check_5dc78122069b_26 x :=
  basis_iff check_5dc78122069b_26 x
example : tests check_5dc78122069b_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第二十八条（节选）　单位违反保护女职工特殊权益法律、法规的，女职工委员会有权要求予以纠正。
条件权利行使
-/
def check_bbaa37f8d789_28 : Rule := ⟨.right, some "单位违反保护女职工特殊权益法律、法规的", some "女职工委员会", "要求予以纠正"⟩
theorem rule_bbaa37f8d789_28 (x : Request) :
    basis check_bbaa37f8d789_28 x = .entitled ↔ established check_bbaa37f8d789_28 x :=
  basis_iff check_bbaa37f8d789_28 x
example : tests check_bbaa37f8d789_28 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第十五条（节选）　不能有效制止的，有权要求市容环境卫生主管部门依法处理。
条件权利行使
-/
def check_2d3be3925d68_15 : Rule := ⟨.right, some "不能有效制止的", none, "要求市容环境卫生主管部门依法处理"⟩
theorem rule_2d3be3925d68_15 (x : Request) :
    basis check_2d3be3925d68_15 x = .entitled ↔ established check_2d3be3925d68_15 x :=
  basis_iff check_2d3be3925d68_15 x
example : tests check_2d3be3925d68_15 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第四十条（节选）　市住房城乡建设主管部门和交通、水利等主管部门可以委托建设工程勘察、设计质量监督管理机构实施具体的技术管理职能。
主体许可行为
-/
def check_5bd4a108cdc1_40 : Rule := ⟨.may, none, some "市住房城乡建设主管部门和交通、水利等主管部门", "委托建设工程勘察、设计质量监督管理机构实施具体的技术管理职能"⟩
theorem rule_5bd4a108cdc1_40 (x : Request) :
    basis check_5bd4a108cdc1_40 x = .allowed ↔ established check_5bd4a108cdc1_40 x :=
  basis_iff check_5bd4a108cdc1_40 x
example : tests check_5bd4a108cdc1_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第十条（节选）　确有需要且具备条件的，可以通过调整开发区位置、面积、类型等方式开发新区域。
条件许可行为
-/
def check_319d75fe0530_10 : Rule := ⟨.may, some "确有需要且具备条件的", none, "通过调整开发区位置、面积、类型等方式开发新区域"⟩
theorem rule_319d75fe0530_10 (x : Request) :
    basis check_319d75fe0530_10 x = .allowed ↔ established check_319d75fe0530_10 x :=
  basis_iff check_319d75fe0530_10 x
example : tests check_319d75fe0530_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第十三条（节选）　志愿服务组织可以采取社会团体、社会服务机构、基金会等组织形式。
主体许可行为
-/
def check_b0e86174e2ee_13 : Rule := ⟨.may, none, some "志愿服务组织", "采取社会团体、社会服务机构、基金会等组织形式"⟩
theorem rule_b0e86174e2ee_13 (x : Request) :
    basis check_b0e86174e2ee_13 x = .allowed ↔ established check_b0e86174e2ee_13 x :=
  basis_iff check_b0e86174e2ee_13 x
example : tests check_b0e86174e2ee_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第三十六条（节选）　国家机关、人民团体、社会团体、企业事业单位可以在同等条件下优先录用、聘用和录取有良好志愿服务记录的注册志愿者。
主体许可行为
-/
def check_b0e86174e2ee_36 : Rule := ⟨.may, none, some "国家机关、人民团体、社会团体、企业事业单位", "在同等条件下优先录用、聘用和录取有良好志愿服务记录的注册志愿者"⟩
theorem rule_b0e86174e2ee_36 (x : Request) :
    basis check_b0e86174e2ee_36 x = .allowed ↔ established check_b0e86174e2ee_36 x :=
  basis_iff check_b0e86174e2ee_36 x
example : tests check_b0e86174e2ee_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第三十七条（节选）　志愿者有故意或者重大过失的，志愿服务组织可以依法追偿。
条件许可行为
-/
def check_b0e86174e2ee_37 : Rule := ⟨.may, some "志愿者有故意或者重大过失的", some "志愿服务组织", "依法追偿"⟩
theorem rule_b0e86174e2ee_37 (x : Request) :
    basis check_b0e86174e2ee_37 x = .allowed ↔ established check_b0e86174e2ee_37 x :=
  basis_iff check_b0e86174e2ee_37 x
example : tests check_b0e86174e2ee_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第十五条（节选）　市、区县（自治县）人民政府可以根据经济社会发展情况引导、规范和促进慈善信托发展。
主体许可行为
-/
def check_ebebb7db639a_15 : Rule := ⟨.may, none, some "市、区县（自治县）人民政府", "根据经济社会发展情况引导、规范和促进慈善信托发展"⟩
theorem rule_ebebb7db639a_15 (x : Request) :
    basis check_ebebb7db639a_15 x = .allowed ↔ established check_ebebb7db639a_15 x :=
  basis_iff check_ebebb7db639a_15 x
example : tests check_ebebb7db639a_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第十五条（节选）　非国有或者国有控股的，业主可以采取拍卖等方式出让广告位经营权。
条件许可行为
-/
def check_48c03fe9e630_15 : Rule := ⟨.may, some "非国有或者国有控股的", some "业主", "采取拍卖等方式出让广告位经营权"⟩
theorem rule_48c03fe9e630_15 (x : Request) :
    basis check_48c03fe9e630_15 x = .allowed ↔ established check_48c03fe9e630_15 x :=
  basis_iff check_48c03fe9e630_15 x
example : tests check_48c03fe9e630_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第二十一条（节选）　招标人可以委托招标投标交易场所运行服务机构代收代管投标保证金。
主体许可行为
-/
def check_52e643524797_21 : Rule := ⟨.may, none, some "招标人", "委托招标投标交易场所运行服务机构代收代管投标保证金"⟩
theorem rule_52e643524797_21 (x : Request) :
    basis check_52e643524797_21 x = .allowed ↔ established check_52e643524797_21 x :=
  basis_iff check_52e643524797_21 x
example : tests check_52e643524797_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第六十六条（节选）　潜在投标人、投标人或者其他利害关系人认为招标投标活动不符合法律、法规规定的，有权向招标人提出异议或者依法向发展改革部门投诉。
条件权利行使
-/
def check_52e643524797_66 : Rule := ⟨.right, some "潜在投标人、投标人或者其他利害关系人认为招标投标活动不符合法律、法规规定的", none, "向招标人提出异议或者依法向发展改革部门投诉"⟩
theorem rule_52e643524797_66 (x : Request) :
    basis check_52e643524797_66 x = .entitled ↔ established check_52e643524797_66 x :=
  basis_iff check_52e643524797_66 x
example : tests check_52e643524797_66 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文节选
第五条（节选）　有条件的学校可以配备工作人员。
主体许可行为
-/
def check_c2f43f6bf354_5 : Rule := ⟨.may, none, some "有条件的学校", "配备工作人员"⟩
theorem rule_c2f43f6bf354_5 (x : Request) :
    basis check_c2f43f6bf354_5 x = .allowed ↔ established check_c2f43f6bf354_5 x :=
  basis_iff check_c2f43f6bf354_5 x
example : tests check_c2f43f6bf354_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第二十八条（节选）　市、区县（自治县）人民政府及其有关部门可以通过购买服务、公开招募等方式组建文明行为劝导队伍。
主体许可行为
-/
def check_5d1e7e210deb_28 : Rule := ⟨.may, none, some "市、区县（自治县）人民政府及其有关部门", "通过购买服务、公开招募等方式组建文明行为劝导队伍"⟩
theorem rule_5d1e7e210deb_28 (x : Request) :
    basis check_5d1e7e210deb_28 x = .allowed ↔ established check_5d1e7e210deb_28 x :=
  basis_iff check_5d1e7e210deb_28 x
example : tests check_5d1e7e210deb_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第十六条（节选）　旅游资源所在地的居民和农村集体经济组织可以采用入股、租赁、合作等方式参与所在地旅游资源的开发和经营。
主体许可行为
-/
def check_f9de6045d20c_16 : Rule := ⟨.may, none, some "旅游资源所在地的居民和农村集体经济组织", "采用入股、租赁、合作等方式参与所在地旅游资源的开发和经营"⟩
theorem rule_f9de6045d20c_16 (x : Request) :
    basis check_f9de6045d20c_16 x = .allowed ↔ established check_f9de6045d20c_16 x :=
  basis_iff check_f9de6045d20c_16 x
example : tests check_f9de6045d20c_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第二十九条（节选）　政策先行区所在地区县（自治县）人民政府或者开发区管理机构可以通过政策创新、管理创新等方式推动智能网联汽车道路测试、示范应用、示范运营等工作。
主体许可行为
-/
def check_9b47cd5a9146_29 : Rule := ⟨.may, none, some "政策先行区所在地区县（自治县）人民政府或者开发区管理机构", "通过政策创新、管理创新等方式推动智能网联汽车道路测试、示范应用、示范运营等工作"⟩
theorem rule_9b47cd5a9146_29 (x : Request) :
    basis check_9b47cd5a9146_29 x = .allowed ↔ established check_9b47cd5a9146_29 x :=
  basis_iff check_9b47cd5a9146_29 x
example : tests check_9b47cd5a9146_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第十六条（节选）　企业、社会团体之外的教育机构、科研机构等单位需要对本单位产品、服务、管理的技术要求进行规范的，可以参照企业标准的有关规定执行。
条件许可行为
-/
def check_3439c55e06f6_16 : Rule := ⟨.may, some "企业、社会团体之外的教育机构、科研机构等单位需要对本单位产品、服务、管理的技术要求进行规范的", none, "参照企业标准的有关规定执行"⟩
theorem rule_3439c55e06f6_16 (x : Request) :
    basis check_3439c55e06f6_16 x = .allowed ↔ established check_3439c55e06f6_16 x :=
  basis_iff check_3439c55e06f6_16 x
example : tests check_3439c55e06f6_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第二十三条（节选）　任何单位和个人在使用地方标准的过程中，有权向市、区县（自治县）标准化行政主管部门和有关行政主管部门提出意见和建议。
条件权利行使
-/
def check_3439c55e06f6_23 : Rule := ⟨.right, some "任何单位和个人在使用地方标准的过程中", none, "向市、区县（自治县）标准化行政主管部门和有关行政主管部门提出意见和建议"⟩
theorem rule_3439c55e06f6_23 (x : Request) :
    basis check_3439c55e06f6_23 x = .entitled ↔ established check_3439c55e06f6_23 x :=
  basis_iff check_3439c55e06f6_23 x
example : tests check_3439c55e06f6_23 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第三十二条（节选）　任何单位和个人有权向市、区县（自治县）标准化行政主管部门或者有关行政主管部门举报、投诉违反标准化法律法规的行为。
主体权利行使
-/
def check_3439c55e06f6_32 : Rule := ⟨.right, none, some "任何单位和个人", "向市、区县（自治县）标准化行政主管部门或者有关行政主管部门举报、投诉违反标准化法律法规的行为"⟩
theorem rule_3439c55e06f6_32 (x : Request) :
    basis check_3439c55e06f6_32 x = .entitled ↔ established check_3439c55e06f6_32 x :=
  basis_iff check_3439c55e06f6_32 x
example : tests check_3439c55e06f6_32 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第四十六条（节选）　民营经济组织及其经营者符合信用修复条件的，可以申请信用修复。
条件许可行为
-/
def check_b9136bcbbbc2_46 : Rule := ⟨.may, some "民营经济组织及其经营者符合信用修复条件的", none, "申请信用修复"⟩
theorem rule_b9136bcbbbc2_46 (x : Request) :
    basis check_b9136bcbbbc2_46 x = .allowed ↔ established check_b9136bcbbbc2_46 x :=
  basis_iff check_b9136bcbbbc2_46 x
example : tests check_b9136bcbbbc2_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb76ff3b109a
原文节选
第二十三条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或提起行政诉讼。
条件许可行为
-/
def check_bedca01ab4e9_23 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或提起行政诉讼"⟩
theorem rule_bedca01ab4e9_23 (x : Request) :
    basis check_bedca01ab4e9_23 x = .allowed ↔ established check_bedca01ab4e9_23 x :=
  basis_iff check_bedca01ab4e9_23 x
example : tests check_bedca01ab4e9_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第二十七条（节选）　遇有影响水上交通安全情形的，海事管理机构可以根据情况采取限时航行、单航、封航等临时性限制、疏导交通的措施。
条件许可行为
-/
def check_9ab1719119f5_27 : Rule := ⟨.may, some "遇有影响水上交通安全情形的", some "海事管理机构", "根据情况采取限时航行、单航、封航等临时性限制、疏导交通的措施"⟩
theorem rule_9ab1719119f5_27 (x : Request) :
    basis check_9ab1719119f5_27 x = .allowed ↔ established check_9ab1719119f5_27 x :=
  basis_iff check_9ab1719119f5_27 x
example : tests check_9ab1719119f5_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第六十八条（节选）　调解不成的，当事人可以向人民法院提起诉讼。
条件许可行为
-/
def check_a2ce1adef102_68 : Rule := ⟨.may, some "调解不成的", some "当事人", "向人民法院提起诉讼"⟩
theorem rule_a2ce1adef102_68 (x : Request) :
    basis check_a2ce1adef102_68 x = .allowed ↔ established check_a2ce1adef102_68 x :=
  basis_iff check_a2ce1adef102_68 x
example : tests check_a2ce1adef102_68 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第三十一条（节选）　市人民政府可以根据实际需要对区县（自治县）之间的用水总量进行调剂。
主体许可行为
-/
def check_53a67d8c3adb_31 : Rule := ⟨.may, none, some "市人民政府", "根据实际需要对区县（自治县）之间的用水总量进行调剂"⟩
theorem rule_53a67d8c3adb_31 (x : Request) :
    basis check_53a67d8c3adb_31 x = .allowed ↔ established check_53a67d8c3adb_31 x :=
  basis_iff check_53a67d8c3adb_31 x
example : tests check_53a67d8c3adb_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文节选
第二十九条（节选）　运输船舶的所有者、经营者可以委托船舶管理业务经营者为其提供船舶海务、机务和安全与防污染管理服务。
主体许可行为
-/
def check_fe14586dbbc0_29 : Rule := ⟨.may, none, some "运输船舶的所有者、经营者", "委托船舶管理业务经营者为其提供船舶海务、机务和安全与防污染管理服务"⟩
theorem rule_fe14586dbbc0_29 (x : Request) :
    basis check_fe14586dbbc0_29 x = .allowed ↔ established check_fe14586dbbc0_29 x :=
  basis_iff check_fe14586dbbc0_29 x
example : tests check_fe14586dbbc0_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b20616af124e
原文节选
第十条（节选）　经济困难公民、符合法定条件的其他当事人为维护自身合法权益没有委托代理人或者辩护人的，可以申请法律援助。
条件许可行为
-/
def check_f6e3715d753a_10 : Rule := ⟨.may, some "经济困难公民、符合法定条件的其他当事人为维护自身合法权益没有委托代理人或者辩护人的", none, "申请法律援助"⟩
theorem rule_f6e3715d753a_10 (x : Request) :
    basis check_f6e3715d753a_10 x = .allowed ↔ established check_f6e3715d753a_10 x :=
  basis_iff check_f6e3715d753a_10 x
example : tests check_f6e3715d753a_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第四十七条（节选）　任何单位和个人有权向规划自然资源主管部门举报测绘地理信息违法行为。
主体权利行使
-/
def check_df27ece25c7e_47 : Rule := ⟨.right, none, some "任何单位和个人", "向规划自然资源主管部门举报测绘地理信息违法行为"⟩
theorem rule_df27ece25c7e_47 (x : Request) :
    basis check_df27ece25c7e_47 x = .entitled ↔ established check_df27ece25c7e_47 x :=
  basis_iff check_df27ece25c7e_47 x
example : tests check_df27ece25c7e_47 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第四十二条（节选）　展销会的举办者、柜台的出租者赔偿后，有权向销售者或者服务者追偿。
条件权利行使
-/
def check_04601ef9c3f2_42 : Rule := ⟨.right, some "展销会的举办者、柜台的出租者赔偿后", none, "向销售者或者服务者追偿"⟩
theorem rule_04601ef9c3f2_42 (x : Request) :
    basis check_04601ef9c3f2_42 x = .entitled ↔ established check_04601ef9c3f2_42 x :=
  basis_iff check_04601ef9c3f2_42 x
example : tests check_04601ef9c3f2_42 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第五十七条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或者向人民法院提起诉讼。
条件许可行为
-/
def check_04601ef9c3f2_57 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或者向人民法院提起诉讼"⟩
theorem rule_04601ef9c3f2_57 (x : Request) :
    basis check_04601ef9c3f2_57 x = .allowed ↔ established check_04601ef9c3f2_57 x :=
  basis_iff check_04601ef9c3f2_57 x
example : tests check_04601ef9c3f2_57 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第六十三条（节选）　符合条件的国家综合性消防救援队消防员经相关执法资格考试合格后，可以从事消防执法工作。
条件许可行为
-/
def check_e044c29a15fc_63 : Rule := ⟨.may, some "符合条件的国家综合性消防救援队消防员经相关执法资格考试合格后", none, "从事消防执法工作"⟩
theorem rule_e044c29a15fc_63 (x : Request) :
    basis check_e044c29a15fc_63 x = .allowed ↔ established check_e044c29a15fc_63 x :=
  basis_iff check_e044c29a15fc_63 x
example : tests check_e044c29a15fc_63 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文节选
第二十九条（节选）　任何单位、个人发现价格认定机构、价格认定人员在价格认定工作中有违法行为的，有权向市、区县（自治县）人民政府价格主管部门举报；
条件权利行使
-/
def check_8bf2674a0b5d_29 : Rule := ⟨.right, some "任何单位、个人发现价格认定机构、价格认定人员在价格认定工作中有违法行为的", none, "向市、区县（自治县）人民政府价格主管部门举报"⟩
theorem rule_8bf2674a0b5d_29 (x : Request) :
    basis check_8bf2674a0b5d_29 x = .entitled ↔ established check_8bf2674a0b5d_29 x :=
  basis_iff check_8bf2674a0b5d_29 x
example : tests check_8bf2674a0b5d_29 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第三十八条（节选）　对行政处罚决定逾期不申请复议又不提起行政诉讼的，做出处罚决定的行政机关可以申请人民法院强制执行。
条件许可行为
-/
def check_a833291cc530_38 : Rule := ⟨.may, some "对行政处罚决定逾期不申请复议又不提起行政诉讼的", some "做出处罚决定的行政机关", "申请人民法院强制执行"⟩
theorem rule_a833291cc530_38 (x : Request) :
    basis check_a833291cc530_38 x = .allowed ↔ established check_a833291cc530_38 x :=
  basis_iff check_a833291cc530_38 x
example : tests check_a833291cc530_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第四十二条（节选）　业主大会或者业主委员会作出的决定侵害业主合法权益的，受侵害的业主可以请求人民法院予以撤销。
条件许可行为
-/
def check_53b44a05d5c7_42 : Rule := ⟨.may, some "业主大会或者业主委员会作出的决定侵害业主合法权益的", some "受侵害的业主", "请求人民法院予以撤销"⟩
theorem rule_53b44a05d5c7_42 (x : Request) :
    basis check_53b44a05d5c7_42 x = .allowed ↔ established check_53b44a05d5c7_42 x :=
  basis_iff check_53b44a05d5c7_42 x
example : tests check_53b44a05d5c7_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第五十五条（节选）　业主、业主大会、建设单位、物业服务企业可以委托评估机构对物业承接和查验、物业服务标准和费用测算、物业专项维修资金使用方案、物业服务质量等进行评估。
主体许可行为
-/
def check_53b44a05d5c7_55 : Rule := ⟨.may, none, some "业主、业主大会、建设单位、物业服务企业", "委托评估机构对物业承接和查验、物业服务标准和费用测算、物业专项维修资金使用方案、物业服务质量等进行评估"⟩
theorem rule_53b44a05d5c7_55 (x : Request) :
    basis check_53b44a05d5c7_55 x = .allowed ↔ established check_53b44a05d5c7_55 x :=
  basis_iff check_53b44a05d5c7_55 x
example : tests check_53b44a05d5c7_55 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第一百条（节选）　区县（自治县）生态环境主管部门可以委托乡镇人民政府、街道办事处实施有关行政处罚。
主体许可行为
-/
def check_35b3ceb95a12_100 : Rule := ⟨.may, none, some "区县（自治县）生态环境主管部门", "委托乡镇人民政府、街道办事处实施有关行政处罚"⟩
theorem rule_35b3ceb95a12_100 (x : Request) :
    basis check_35b3ceb95a12_100 x = .allowed ↔ established check_35b3ceb95a12_100 x :=
  basis_iff check_35b3ceb95a12_100 x
example : tests check_35b3ceb95a12_100 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市电动自行车充换电设施安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960fa3e55e3807
原文节选
第七条（节选）　确因客观条件无法建设的，可以依法利用周边公共开放空间统筹设置充换电设施。
条件许可行为
-/
def check_f728c9b64678_7 : Rule := ⟨.may, some "确因客观条件无法建设的", none, "依法利用周边公共开放空间统筹设置充换电设施"⟩
theorem rule_f728c9b64678_7 (x : Request) :
    basis check_f728c9b64678_7 x = .allowed ↔ established check_f728c9b64678_7 x :=
  basis_iff check_f728c9b64678_7 x
example : tests check_f728c9b64678_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第二十一条（节选）　当事人可以通过矛盾纠纷多元化解平台或者相关数字化应用系统提出矛盾纠纷事项。
主体许可行为
-/
def check_1200e13e8daf_21 : Rule := ⟨.may, none, some "当事人", "通过矛盾纠纷多元化解平台或者相关数字化应用系统提出矛盾纠纷事项"⟩
theorem rule_1200e13e8daf_21 (x : Request) :
    basis check_1200e13e8daf_21 x = .allowed ↔ established check_1200e13e8daf_21 x :=
  basis_iff check_1200e13e8daf_21 x
example : tests check_1200e13e8daf_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第三十四条（节选）　区县（自治县）人民政府可以根据实际情况对人民调解工作所需经费给予适当补助。
主体许可行为
-/
def check_1200e13e8daf_34 : Rule := ⟨.may, none, some "区县（自治县）人民政府", "根据实际情况对人民调解工作所需经费给予适当补助"⟩
theorem rule_1200e13e8daf_34 (x : Request) :
    basis check_1200e13e8daf_34 x = .allowed ↔ established check_1200e13e8daf_34 x :=
  basis_iff check_1200e13e8daf_34 x
example : tests check_1200e13e8daf_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929d1c99785736
原文节选
第十二条（节选）　有关部门和单位可以通过社会保障卡发放农民工工资、财政供养人员工资待遇、个人所得税退税款、农业保险赔款等。
主体许可行为
-/
def check_c0ee4c4494de_12 : Rule := ⟨.may, none, some "有关部门和单位", "通过社会保障卡发放农民工工资、财政供养人员工资待遇、个人所得税退税款、农业保险赔款等"⟩
theorem rule_c0ee4c4494de_12 (x : Request) :
    basis check_c0ee4c4494de_12 x = .allowed ↔ established check_c0ee4c4494de_12 x :=
  basis_iff check_c0ee4c4494de_12 x
example : tests check_c0ee4c4494de_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第二十三条（节选）　任何单位和个人可以以各种方式对非法增加企业负担的行为向监察、审计、财政、物价、计划等部门或者企业负担监督机构投诉、举报。
主体许可行为
-/
def check_e2af3ded93f5_23 : Rule := ⟨.may, none, some "任何单位和个人", "以各种方式对非法增加企业负担的行为向监察、审计、财政、物价、计划等部门或者企业负担监督机构投诉、举报"⟩
theorem rule_e2af3ded93f5_23 (x : Request) :
    basis check_e2af3ded93f5_23 x = .allowed ↔ established check_e2af3ded93f5_23 x :=
  basis_iff check_e2af3ded93f5_23 x
example : tests check_e2af3ded93f5_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第三十条（节选）　企业认为行政机关非法增加其负担的，可以依法申请行政复议或向人民法院起诉。
条件许可行为
-/
def check_e2af3ded93f5_30 : Rule := ⟨.may, some "企业认为行政机关非法增加其负担的", none, "依法申请行政复议或向人民法院起诉"⟩
theorem rule_e2af3ded93f5_30 (x : Request) :
    basis check_e2af3ded93f5_30 x = .allowed ↔ established check_e2af3ded93f5_30 x :=
  basis_iff check_e2af3ded93f5_30 x
example : tests check_e2af3ded93f5_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第二十三条（节选）　市、区县（自治县）农业农村、林业主管部门可以采用国家规定的快速检测方法对生产经营的种子进行检测或者委托种子质量检验机构对种子质量进行检验。
主体许可行为
-/
def check_a6e075c21a58_23 : Rule := ⟨.may, none, some "市、区县（自治县）农业农村、林业主管部门", "采用国家规定的快速检测方法对生产经营的种子进行检测或者委托种子质量检验机构对种子质量进行检验"⟩
theorem rule_a6e075c21a58_23 (x : Request) :
    basis check_a6e075c21a58_23 x = .allowed ↔ established check_a6e075c21a58_23 x :=
  basis_iff check_a6e075c21a58_23 x
example : tests check_a6e075c21a58_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第二十四条（节选）　对检验结果有异议的，可以向原种子质量检验机构或者其他种子质量检验机构申请复检。
条件许可行为
-/
def check_a6e075c21a58_24 : Rule := ⟨.may, some "对检验结果有异议的", none, "向原种子质量检验机构或者其他种子质量检验机构申请复检"⟩
theorem rule_a6e075c21a58_24 (x : Request) :
    basis check_a6e075c21a58_24 x = .allowed ↔ established check_a6e075c21a58_24 x :=
  basis_iff check_a6e075c21a58_24 x
example : tests check_a6e075c21a58_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第二十七条（节选）　经认证合格的，可以在包装上依法使用认证标志。
条件许可行为
-/
def check_a6e075c21a58_27 : Rule := ⟨.may, some "经认证合格的", none, "在包装上依法使用认证标志"⟩
theorem rule_a6e075c21a58_27 (x : Request) :
    basis check_a6e075c21a58_27 x = .allowed ↔ established check_a6e075c21a58_27 x :=
  basis_iff check_a6e075c21a58_27 x
example : tests check_a6e075c21a58_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第二十九条（节选）　符合条件的，可以向新型研发机构转型。
条件许可行为
-/
def check_5d8cb914bc4c_29 : Rule := ⟨.may, some "符合条件的", none, "向新型研发机构转型"⟩
theorem rule_5d8cb914bc4c_29 (x : Request) :
    basis check_5d8cb914bc4c_29 x = .allowed ↔ established check_5d8cb914bc4c_29 x :=
  basis_iff check_5d8cb914bc4c_29 x
example : tests check_5d8cb914bc4c_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第六十二条（节选）　政府采购的产品尚待研究开发的，可以通过订购方式实施。
条件许可行为
-/
def check_5d8cb914bc4c_62 : Rule := ⟨.may, some "政府采购的产品尚待研究开发的", none, "通过订购方式实施"⟩
theorem rule_5d8cb914bc4c_62 (x : Request) :
    basis check_5d8cb914bc4c_62 x = .allowed ↔ established check_5d8cb914bc4c_62 x :=
  basis_iff check_5d8cb914bc4c_62 x
example : tests check_5d8cb914bc4c_62 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第二十五条（节选）　发现未成年人发生伤害自身、危害他人安全的行为或者有伤害自身、危害他人安全危险的，可以通知公安机关协助就医。
条件许可行为
-/
def check_a2c7177e9fd0_25 : Rule := ⟨.may, some "发现未成年人发生伤害自身、危害他人安全的行为或者有伤害自身、危害他人安全危险的", none, "通知公安机关协助就医"⟩
theorem rule_a2c7177e9fd0_25 (x : Request) :
    basis check_a2c7177e9fd0_25 x = .allowed ↔ established check_a2c7177e9fd0_25 x :=
  basis_iff check_a2c7177e9fd0_25 x
example : tests check_a2c7177e9fd0_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018281b75148538e
原文节选
第十一条（节选）　保护责任人欠缺修缮能力的，市、区县（自治县）人民政府可以给予支持。
条件许可行为
-/
def check_460a103c8bc2_11 : Rule := ⟨.may, some "保护责任人欠缺修缮能力的", some "市、区县（自治县）人民政府", "给予支持"⟩
theorem rule_460a103c8bc2_11 (x : Request) :
    basis check_460a103c8bc2_11 x = .allowed ↔ established check_460a103c8bc2_11 x :=
  basis_iff check_460a103c8bc2_11 x
example : tests check_460a103c8bc2_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第十条（节选）　任何组织和个人有权检举统计违法行为。
主体权利行使
-/
def check_842985b7e795_10 : Rule := ⟨.right, none, some "任何组织和个人", "检举统计违法行为"⟩
theorem rule_842985b7e795_10 (x : Request) :
    basis check_842985b7e795_10 x = .entitled ↔ established check_842985b7e795_10 x :=
  basis_iff check_842985b7e795_10 x
example : tests check_842985b7e795_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第三十八条（节选）　市人民政府统计机构可以直接查处区县（自治县）人民政府统计机构管辖范围内的统计违法案件。
主体许可行为
-/
def check_842985b7e795_38 : Rule := ⟨.may, none, some "市人民政府统计机构", "直接查处区县（自治县）人民政府统计机构管辖范围内的统计违法案件"⟩
theorem rule_842985b7e795_38 (x : Request) :
    basis check_842985b7e795_38 x = .allowed ↔ established check_842985b7e795_38 x :=
  basis_iff check_842985b7e795_38 x
example : tests check_842985b7e795_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第四十四条（节选）　从事养老服务的机构和社会组织符合规定条件的，可以享受相应的税费减免、建设和运营补助等优惠政策。
条件许可行为
-/
def check_829fc067c267_44 : Rule := ⟨.may, some "从事养老服务的机构和社会组织符合规定条件的", none, "享受相应的税费减免、建设和运营补助等优惠政策"⟩
theorem rule_829fc067c267_44 (x : Request) :
    basis check_829fc067c267_44 x = .allowed ↔ established check_829fc067c267_44 x :=
  basis_iff check_829fc067c267_44 x
example : tests check_829fc067c267_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第五十七条（节选）　符合条件的经济困难老年人进行家庭无障碍设施改造的，市、区县（自治县）人民政府可以给予适当补助。
条件许可行为
-/
def check_829fc067c267_57 : Rule := ⟨.may, some "符合条件的经济困难老年人进行家庭无障碍设施改造的", some "市、区县（自治县）人民政府", "给予适当补助"⟩
theorem rule_829fc067c267_57 (x : Request) :
    basis check_829fc067c267_57 x = .allowed ↔ established check_829fc067c267_57 x :=
  basis_iff check_829fc067c267_57 x
example : tests check_829fc067c267_57 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
