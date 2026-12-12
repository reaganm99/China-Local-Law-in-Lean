import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第三十四条（节选）　省人民政府管理专利工作的部门可以根据单位、个人的申请，组织专家对涉及专利保护的事项进行评议，出具专家评价意见。
许可条件与完整事项
-/
def check_8db0bf5a8a17_34 : Rule := ⟨.may, none, some "省人民政府管理专利工作的部门", .none, "根据单位、个人的申请，组织专家对涉及专利保护的事项进行评议，出具专家评价意见"⟩
theorem rule_8db0bf5a8a17_34 (e : Evidence) :
    review check_8db0bf5a8a17_34 e = .allowed ↔ established check_8db0bf5a8a17_34 e :=
  established_iff check_8db0bf5a8a17_34 e
example : tests check_8db0bf5a8a17_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《云南省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838cb877848
原文节选
第十七条（节选）　省人大有关专门委员会、常委会工作机构审议和研究代表议案时，可以邀请提出议案的部分代表列席会议，发表意见；
许可条件与完整事项
-/
def check_e9109e2158a0_17 : Rule := ⟨.may, some "省人大有关专门委员会、常委会工作机构审议和研究代表议案时", none, .none, "邀请提出议案的部分代表列席会议，发表意见"⟩
theorem rule_e9109e2158a0_17 (e : Evidence) :
    review check_e9109e2158a0_17 e = .allowed ↔ established check_e9109e2158a0_17 e :=
  established_iff check_e9109e2158a0_17 e
example : tests check_e9109e2158a0_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第二十八条（节选）　省人大常委会主任会议可以向省人大常委会提出由省人大常委会任命的地方国家机关工作人员的撤职案。
许可条件与完整事项
-/
def check_07c036b9f43e_28 : Rule := ⟨.may, none, some "省人大常委会主任会议", .none, "向省人大常委会提出由省人大常委会任命的地方国家机关工作人员的撤职案"⟩
theorem rule_07c036b9f43e_28 (e : Evidence) :
    review check_07c036b9f43e_28 e = .allowed ↔ established check_07c036b9f43e_28 e :=
  established_iff check_07c036b9f43e_28 e
example : tests check_07c036b9f43e_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《云南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ed7cb7e51
原文节选
第六条（节选）　省人大常委会可以根据需要召开省人大代表座谈会，就有关问题听取意见。
许可条件与完整事项
-/
def check_801d57c97d13_6 : Rule := ⟨.may, none, some "省人大常委会", .none, "根据需要召开省人大代表座谈会，就有关问题听取意见"⟩
theorem rule_801d57c97d13_6 (e : Evidence) :
    review check_801d57c97d13_6 e = .allowed ↔ established check_801d57c97d13_6 e :=
  established_iff check_801d57c97d13_6 e
example : tests check_801d57c97d13_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第十一条（节选）　经主任会议同意，可以邀请全国人民代表大会代表和省人民代表大会代表、部分县（市、区）人民代表大会常务委员会主任及其他有关人员列席会议。
许可条件与完整事项
-/
def check_3160e2171dd0_11 : Rule := ⟨.may, some "经主任会议同意", none, .none, "邀请全国人民代表大会代表和省人民代表大会代表、部分县（市、区）人民代表大会常务委员会主任及其他有关人员列席会议"⟩
theorem rule_3160e2171dd0_11 (e : Evidence) :
    review check_3160e2171dd0_11 e = .allowed ↔ established check_3160e2171dd0_11 e :=
  established_iff check_3160e2171dd0_11 e
example : tests check_3160e2171dd0_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第二十五条（节选）　常务委员会联组会议可以听取和审议专门委员会对议案审议意见的汇报，对会议议题进行讨论。
许可条件与完整事项
-/
def check_3160e2171dd0_25 : Rule := ⟨.may, none, some "常务委员会联组会议", .none, "听取和审议专门委员会对议案审议意见的汇报，对会议议题进行讨论"⟩
theorem rule_3160e2171dd0_25 (e : Evidence) :
    review check_3160e2171dd0_25 e = .allowed ↔ established check_3160e2171dd0_25 e :=
  established_iff check_3160e2171dd0_25 e
example : tests check_3160e2171dd0_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第二十五条（节选）　省人民代表大会全体会议可以设立旁听席。
许可条件与完整事项
-/
def check_b8a7c30951b7_25 : Rule := ⟨.may, none, some "省人民代表大会全体会议", .none, "设立旁听席"⟩
theorem rule_b8a7c30951b7_25 (e : Evidence) :
    review check_b8a7c30951b7_25 e = .allowed ↔ established check_b8a7c30951b7_25 e :=
  established_iff check_b8a7c30951b7_25 e
example : tests check_b8a7c30951b7_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第二十六条（节选）　代表团可以组织本代表团代表接受新闻媒体采访。
许可条件与完整事项
-/
def check_b8a7c30951b7_26 : Rule := ⟨.may, none, some "代表团", .none, "组织本代表团代表接受新闻媒体采访"⟩
theorem rule_b8a7c30951b7_26 (e : Evidence) :
    review check_b8a7c30951b7_26 e = .allowed ↔ established check_b8a7c30951b7_26 e :=
  established_iff check_b8a7c30951b7_26 e
example : tests check_b8a7c30951b7_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第四十三条（节选）　经审议后，会议可以作出相应的决议。
许可条件与完整事项
-/
def check_b8a7c30951b7_43 : Rule := ⟨.may, some "经审议后", some "会议", .none, "作出相应的决议"⟩
theorem rule_b8a7c30951b7_43 (e : Evidence) :
    review check_b8a7c30951b7_43 e = .allowed ↔ established check_b8a7c30951b7_43 e :=
  established_iff check_b8a7c30951b7_43 e
example : tests check_b8a7c30951b7_43 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第三十九条（节选）　企业未及时足额缴纳工会经费的，地方工会可以向企业发出催缴通知书，限期申报缴纳。
许可条件与完整事项
-/
def check_7f8c9d6542a0_39 : Rule := ⟨.may, some "企业未及时足额缴纳工会经费的", some "地方工会", .none, "向企业发出催缴通知书，限期申报缴纳"⟩
theorem rule_7f8c9d6542a0_39 (e : Evidence) :
    review check_7f8c9d6542a0_39 e = .allowed ↔ established check_7f8c9d6542a0_39 e :=
  established_iff check_7f8c9d6542a0_39 e
example : tests check_7f8c9d6542a0_39 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第三十条（节选）　尚未组建区域、行业工会的，可以由上一级工会代行职能进行协商。
许可条件与完整事项
-/
def check_0cffaca70271_30 : Rule := ⟨.may, some "尚未组建区域、行业工会的", none, .none, "由上一级工会代行职能进行协商"⟩
theorem rule_0cffaca70271_30 (e : Evidence) :
    review check_0cffaca70271_30 e = .allowed ↔ established check_0cffaca70271_30 e :=
  established_iff check_0cffaca70271_30 e
example : tests check_0cffaca70271_30 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《云南省企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b882a384700a
原文节选
第二十一条（节选）　社会保险机构根据工作需要，有权核查用人单位和从业人员缴纳基本养老保险费的情况。
行使条件与完整事项
-/
def check_b22d08aeb300_21 : Rule := ⟨.right, some "社会保险机构根据工作需要", none, .none, "核查用人单位和从业人员缴纳基本养老保险费的情况"⟩
theorem rule_b22d08aeb300_21 (e : Evidence) :
    review check_b22d08aeb300_21 e = .entitled ↔ established check_b22d08aeb300_21 e :=
  established_iff check_b22d08aeb300_21 e
example : tests check_b22d08aeb300_21 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第三十五条（节选）　民族自治地方根据《中华人民共和国民族区域自治法》及我省的有关规定，可以采取特殊政策和措施，加速少数民族出版事业的繁荣和发展。
许可条件与方式
-/
def check_2599469c35d0_35 : Rule := ⟨.may, some "民族自治地方根据《中华人民共和国民族区域自治法》及我省的有关规定", none, .method "采取特殊政策和措施", "加速少数民族出版事业的繁荣和发展"⟩
theorem rule_2599469c35d0_35 (e : Evidence) :
    review check_2599469c35d0_35 e = .allowed ↔ established check_2599469c35d0_35 e :=
  established_iff check_2599469c35d0_35 e
example : tests check_2599469c35d0_35 =
    [.allowed, .outside, .outside, .outside, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第四十二条（节选）　选民居住比较集中的，可以召开选举大会，进行选举；
许可条件与完整事项
-/
def check_dbd3652ddcc7_42 : Rule := ⟨.may, some "选民居住比较集中的", none, .none, "召开选举大会，进行选举"⟩
theorem rule_dbd3652ddcc7_42 (e : Evidence) :
    review check_dbd3652ddcc7_42 e = .allowed ↔ established check_dbd3652ddcc7_42 e :=
  established_iff check_dbd3652ddcc7_42 e
example : tests check_dbd3652ddcc7_42 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第五十二条（节选）　选民有权依法罢免自己选出的代表。
行使条件与完整事项
-/
def check_dbd3652ddcc7_52 : Rule := ⟨.right, none, some "选民", .none, "依法罢免自己选出的代表"⟩
theorem rule_dbd3652ddcc7_52 (e : Evidence) :
    review check_dbd3652ddcc7_52 e = .entitled ↔ established check_dbd3652ddcc7_52 e :=
  established_iff check_dbd3652ddcc7_52 e
example : tests check_dbd3652ddcc7_52 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第三十七条（节选）　社会工作服务机构等社会组织可以为家庭暴力受害人、加害人提供法律咨询、心理疏导、心理矫治、婚姻家庭关系调适等服务。
许可条件与完整事项
-/
def check_169c35ea7c19_37 : Rule := ⟨.may, none, some "社会工作服务机构等社会组织", .none, "为家庭暴力受害人、加害人提供法律咨询、心理疏导、心理矫治、婚姻家庭关系调适等服务"⟩
theorem rule_169c35ea7c19_37 (e : Evidence) :
    review check_169c35ea7c19_37 e = .allowed ↔ established check_169c35ea7c19_37 e :=
  established_iff check_169c35ea7c19_37 e
example : tests check_169c35ea7c19_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第四十一条（节选）　根据需要，司法鉴定协会可以设立专门委员会和专业委员会。
许可条件与完整事项
-/
def check_1e78d0a27883_41 : Rule := ⟨.may, some "根据需要", some "司法鉴定协会", .none, "设立专门委员会和专业委员会"⟩
theorem rule_1e78d0a27883_41 (e : Evidence) :
    review check_1e78d0a27883_41 e = .allowed ↔ established check_1e78d0a27883_41 e :=
  established_iff check_1e78d0a27883_41 e
example : tests check_1e78d0a27883_41 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第二十三条（节选）　根据工作需要，可以对规范性文件进行联合审查。
许可条件与完整事项
-/
def check_82e591382a37_23 : Rule := ⟨.may, some "根据工作需要", none, .none, "对规范性文件进行联合审查"⟩
theorem rule_82e591382a37_23 (e : Evidence) :
    review check_82e591382a37_23 e = .allowed ↔ established check_82e591382a37_23 e :=
  established_iff check_82e591382a37_23 e
example : tests check_82e591382a37_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第五十五条（节选）　监察委员会、人民法院、人民检察院在办理案件中发现有关规范性文件不合法的，可以向制定机关提出监察建议、司法建议、检察建议，并抄送接受规范性文件备案的人民代表大会常务委员会。
许可条件与完整事项
-/
def check_82e591382a37_55 : Rule := ⟨.may, some "监察委员会、人民法院、人民检察院在办理案件中发现有关规范性文件不合法的", none, .none, "向制定机关提出监察建议、司法建议、检察建议，并抄送接受规范性文件备案的人民代表大会常务委员会"⟩
theorem rule_82e591382a37_55 (e : Evidence) :
    review check_82e591382a37_55 e = .allowed ↔ established check_82e591382a37_55 e :=
  established_iff check_82e591382a37_55 e
example : tests check_82e591382a37_55 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第四十三条（节选）　县级以上人民政府可以根据经济社会发展和城乡土地资源情况，通过城乡建设用地增减挂钩等方式将复垦腾退的建设用地，统筹用于农村一二三产业融合发展和城镇建设用地发展需要，优化城乡用地布局。
许可条件与依据
-/
def check_05f6355fd45e_43 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据经济社会发展和城乡土地资源情况", "通过城乡建设用地增减挂钩等方式将复垦腾退的建设用地，统筹用于农村一二三产业融合发展和城镇建设用地发展需要，优化城乡用地布局"⟩
theorem rule_05f6355fd45e_43 (e : Evidence) :
    review check_05f6355fd45e_43 e = .allowed ↔ established check_05f6355fd45e_43 e :=
  established_iff check_05f6355fd45e_43 e
example : tests check_05f6355fd45e_43 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第三十条（节选）　实施土壤污染风险管控、修复活动前，县级以上人民政府有关部门有权根据实际情况，要求土壤污染责任人、土地使用权人采取移除污染源、防止污染扩散、实施安全隔离等措施。
行使条件与依据
-/
def check_ab2f3d2a2ddd_30 : Rule := ⟨.right, some "实施土壤污染风险管控、修复活动前", some "县级以上人民政府有关部门", .basis "根据实际情况", "要求土壤污染责任人、土地使用权人采取移除污染源、防止污染扩散、实施安全隔离等措施"⟩
theorem rule_ab2f3d2a2ddd_30 (e : Evidence) :
    review check_ab2f3d2a2ddd_30 e = .entitled ↔ established check_ab2f3d2a2ddd_30 e :=
  established_iff check_ab2f3d2a2ddd_30 e
example : tests check_ab2f3d2a2ddd_30 =
    [.entitled, .outside, .outside, .outside, .outside, .entitled, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第十五条（节选）　主任会议可以决定将报告交有关专门委员会审议、常务委员会有关工作机构研究，提出意见。
许可条件与完整事项
-/
def check_3bc990566fe4_15 : Rule := ⟨.may, none, some "主任会议", .none, "决定将报告交有关专门委员会审议、常务委员会有关工作机构研究，提出意见"⟩
theorem rule_3bc990566fe4_15 (e : Evidence) :
    review check_3bc990566fe4_15 e = .allowed ↔ established check_3bc990566fe4_15 e :=
  established_iff check_3bc990566fe4_15 e
example : tests check_3bc990566fe4_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第三十五条（节选）　执法检查组根据工作需要，可以邀请有关专家协助执法检查工作。
许可条件与完整事项
-/
def check_3bc990566fe4_35 : Rule := ⟨.may, some "执法检查组根据工作需要", none, .none, "邀请有关专家协助执法检查工作"⟩
theorem rule_3bc990566fe4_35 (e : Evidence) :
    review check_3bc990566fe4_35 e = .allowed ↔ established check_3bc990566fe4_35 e :=
  established_iff check_3bc990566fe4_35 e
example : tests check_3bc990566fe4_35 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第四十二条（节选）　上级人民代表大会常务委员会根据需要，可以与下级人民代表大会常务委员会联动开展执法检查。
许可条件与完整事项
-/
def check_3bc990566fe4_42 : Rule := ⟨.may, some "上级人民代表大会常务委员会根据需要", none, .none, "与下级人民代表大会常务委员会联动开展执法检查"⟩
theorem rule_3bc990566fe4_42 (e : Evidence) :
    review check_3bc990566fe4_42 e = .allowed ↔ established check_3bc990566fe4_42 e :=
  established_iff check_3bc990566fe4_42 e
example : tests check_3bc990566fe4_42 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第五十三条（节选）　质询案在专门委员会会议上答复的，提质询案的常务委员会组成人员有权列席会议，发表意见；
行使条件与完整事项
-/
def check_3bc990566fe4_53 : Rule := ⟨.right, some "质询案在专门委员会会议上答复的", some "提质询案的常务委员会组成人员", .none, "列席会议，发表意见"⟩
theorem rule_3bc990566fe4_53 (e : Evidence) :
    review check_3bc990566fe4_53 e = .entitled ↔ established check_3bc990566fe4_53 e :=
  established_iff check_3bc990566fe4_53 e
example : tests check_3bc990566fe4_53 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第六十四条（节选）　主任会议可以向常务委员会提出对本办法第六十三条所列国家机关工作人员的撤职案。
许可条件与完整事项
-/
def check_3bc990566fe4_64 : Rule := ⟨.may, none, some "主任会议", .none, "向常务委员会提出对本办法第六十三条所列国家机关工作人员的撤职案"⟩
theorem rule_3bc990566fe4_64 (e : Evidence) :
    review check_3bc990566fe4_64 e = .allowed ↔ established check_3bc990566fe4_64 e :=
  established_iff check_3bc990566fe4_64 e
example : tests check_3bc990566fe4_64 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第二十条（节选）　工会可以孵化培育、联系引导社会组织，培育使用社会工作专业人才，为职工提供专业化服务；
许可条件与完整事项
-/
def check_422f3b11db0d_20 : Rule := ⟨.may, none, some "工会", .none, "孵化培育、联系引导社会组织，培育使用社会工作专业人才，为职工提供专业化服务"⟩
theorem rule_422f3b11db0d_20 (e : Evidence) :
    review check_422f3b11db0d_20 e = .allowed ↔ established check_422f3b11db0d_20 e :=
  established_iff check_422f3b11db0d_20 e
example : tests check_422f3b11db0d_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第十八条（节选）　报考高等学校未被录取而本人愿意继续报考升学的，可以留原校继续学习一年，其学习费用按照应届学生标准收取。
许可条件与完整事项
-/
def check_e50a3e8d0d6a_18 : Rule := ⟨.may, some "报考高等学校未被录取而本人愿意继续报考升学的", none, .none, "留原校继续学习一年，其学习费用按照应届学生标准收取"⟩
theorem rule_e50a3e8d0d6a_18 (e : Evidence) :
    review check_e50a3e8d0d6a_18 e = .allowed ↔ established check_e50a3e8d0d6a_18 e :=
  established_iff check_e50a3e8d0d6a_18 e
example : tests check_e50a3e8d0d6a_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第三十六条（节选）　村民委员会作出的决定侵害村民合法权益的，受侵害的村民可以申请人民法院予以撤销，责任人依法承担法律责任。
许可条件与完整事项
-/
def check_338b9f9fd12f_36 : Rule := ⟨.may, some "村民委员会作出的决定侵害村民合法权益的", some "受侵害的村民", .none, "申请人民法院予以撤销，责任人依法承担法律责任"⟩
theorem rule_338b9f9fd12f_36 (e : Evidence) :
    review check_338b9f9fd12f_36 e = .allowed ↔ established check_338b9f9fd12f_36 e :=
  established_iff check_338b9f9fd12f_36 e
example : tests check_338b9f9fd12f_36 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第十一条（节选）　镇人民政府（街道办事处）、村（居）民委员会、村民小组可以按照规定对预留宅基地进行统一调配。
许可条件与完整事项
-/
def check_9374027db797_11 : Rule := ⟨.may, none, some "镇人民政府（街道办事处）、村（居）民委员会、村民小组", .none, "按照规定对预留宅基地进行统一调配"⟩
theorem rule_9374027db797_11 (e : Evidence) :
    review check_9374027db797_11 e = .allowed ↔ established check_9374027db797_11 e :=
  established_iff check_9374027db797_11 e
example : tests check_9374027db797_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第十二条（节选）　省人民政府可以根据特殊情况发布命令，调整森林防火期和森林高火险期。
许可条件与完整事项
-/
def check_329dec0875f5_12 : Rule := ⟨.may, none, some "省人民政府", .none, "根据特殊情况发布命令，调整森林防火期和森林高火险期"⟩
theorem rule_329dec0875f5_12 (e : Evidence) :
    review check_329dec0875f5_12 e = .allowed ↔ established check_329dec0875f5_12 e :=
  established_iff check_329dec0875f5_12 e
example : tests check_329dec0875f5_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第十三条（节选）　县级以上人民政府可以根据森林火灾发生的特点及危险程度划定森林防火区、森林高火险区，并向社会公布。
许可条件与完整事项
-/
def check_329dec0875f5_13 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "根据森林火灾发生的特点及危险程度划定森林防火区、森林高火险区，并向社会公布"⟩
theorem rule_329dec0875f5_13 (e : Evidence) :
    review check_329dec0875f5_13 e = .allowed ↔ established check_329dec0875f5_13 e :=
  established_iff check_329dec0875f5_13 e
example : tests check_329dec0875f5_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文节选
第二十八条（节选）　受援人有证据证明法律援助人员未依法履行职责的，可以请求法律援助机构更换法律援助人员，是否更换由法律援助机构决定。
许可条件与完整事项
-/
def check_88ed7bdd31cf_28 : Rule := ⟨.may, some "受援人有证据证明法律援助人员未依法履行职责的", none, .none, "请求法律援助机构更换法律援助人员，是否更换由法律援助机构决定"⟩
theorem rule_88ed7bdd31cf_28 (e : Evidence) :
    review check_88ed7bdd31cf_28 e = .allowed ↔ established check_88ed7bdd31cf_28 e :=
  established_iff check_88ed7bdd31cf_28 e
example : tests check_88ed7bdd31cf_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第六条（节选）　县级以上人民政府渔业行政主管部门可以依法在重要渔业水域、渔港设立渔政渔港监督管理机构，行使渔政渔港监督管理职能。
许可条件与完整事项
-/
def check_2d2efe5c1d31_6 : Rule := ⟨.may, none, some "县级以上人民政府渔业行政主管部门", .none, "依法在重要渔业水域、渔港设立渔政渔港监督管理机构，行使渔政渔港监督管理职能"⟩
theorem rule_2d2efe5c1d31_6 (e : Evidence) :
    review check_2d2efe5c1d31_6 e = .allowed ↔ established check_2d2efe5c1d31_6 e :=
  established_iff check_2d2efe5c1d31_6 e
example : tests check_2d2efe5c1d31_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第二十一条（节选）　行业协会、商会、民办非企业单位和其他组织可以依法设立行业性、专业性人民调解组织，调解成员之间、成员与其他主体之间的特定行业、专业领域的矛盾纠纷。
许可条件与完整事项
-/
def check_107e7062defb_21 : Rule := ⟨.may, none, some "行业协会、商会、民办非企业单位和其他组织", .none, "依法设立行业性、专业性人民调解组织，调解成员之间、成员与其他主体之间的特定行业、专业领域的矛盾纠纷"⟩
theorem rule_107e7062defb_21 (e : Evidence) :
    review check_107e7062defb_21 e = .allowed ↔ established check_107e7062defb_21 e :=
  established_iff check_107e7062defb_21 e
example : tests check_107e7062defb_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第六条（节选）　县级人民政府地质矿产行政主管部门根据工作需要，可以在乡、镇设立派出机构，进行矿产资源开发和保护的监督管理工作。
许可条件与完整事项
-/
def check_6f9021159113_6 : Rule := ⟨.may, some "县级人民政府地质矿产行政主管部门根据工作需要", none, .none, "在乡、镇设立派出机构，进行矿产资源开发和保护的监督管理工作"⟩
theorem rule_6f9021159113_6 (e : Evidence) :
    review check_6f9021159113_6 e = .allowed ↔ established check_6f9021159113_6 e :=
  established_iff check_6f9021159113_6 e
example : tests check_6f9021159113_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文节选
第三条（节选）　省人民政府可以根据经济社会发展情况，依法调整社会保险费的征缴项目、范围和费率。
许可条件与依据
-/
def check_86cf78450574_3 : Rule := ⟨.may, none, some "省人民政府", .basis "根据经济社会发展情况", "依法调整社会保险费的征缴项目、范围和费率"⟩
theorem rule_86cf78450574_3 (e : Evidence) :
    review check_86cf78450574_3 e = .allowed ↔ established check_86cf78450574_3 e :=
  established_iff check_86cf78450574_3 e
example : tests check_86cf78450574_3 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第二十一条（节选）　县级以上社会信用工作主管部门可以以公共信用信息为基础，对信用主体开展公共信用综合评价；
许可条件与完整事项
-/
def check_646339c1cae0_21 : Rule := ⟨.may, none, some "县级以上社会信用工作主管部门", .none, "以公共信用信息为基础，对信用主体开展公共信用综合评价"⟩
theorem rule_646339c1cae0_21 (e : Evidence) :
    review check_646339c1cae0_21 e = .allowed ↔ established check_646339c1cae0_21 e :=
  established_iff check_646339c1cae0_21 e
example : tests check_646339c1cae0_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第二十八条（节选）　各级人民政府可以向中国人民保险公司在本省设立的各分支机构拨放保险基金，为见义勇为、与犯罪分子作斗争而牺牲、致伤、致残的公民设专项保险。
许可条件与完整事项
-/
def check_7782c8f83ee5_28 : Rule := ⟨.may, none, some "各级人民政府", .none, "向中国人民保险公司在本省设立的各分支机构拨放保险基金，为见义勇为、与犯罪分子作斗争而牺牲、致伤、致残的公民设专项保险"⟩
theorem rule_7782c8f83ee5_28 (e : Evidence) :
    review check_7782c8f83ee5_28 e = .allowed ↔ established check_7782c8f83ee5_28 e :=
  established_iff check_7782c8f83ee5_28 e
example : tests check_7782c8f83ee5_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第四十二条（节选）　县级以上人民政府根据需要，可以设立关爱机构。
许可条件与完整事项
-/
def check_0b7bf317dc4a_42 : Rule := ⟨.may, some "县级以上人民政府根据需要", none, .none, "设立关爱机构"⟩
theorem rule_0b7bf317dc4a_42 (e : Evidence) :
    review check_0b7bf317dc4a_42 e = .allowed ↔ established check_0b7bf317dc4a_42 e :=
  established_iff check_0b7bf317dc4a_42 e
example : tests check_0b7bf317dc4a_42 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第五十条（节选）　省人民政府和边境地区州（市）、县（市、区）人民政府及有关部门可以根据国家相关部门授权依法开展禁毒国际交流与合作，与周边国家、地区建立禁毒合作机制，开展情报交流、案件协查、国际合作研究及培训等活动。
许可条件与完整事项
-/
def check_0b7bf317dc4a_50 : Rule := ⟨.may, none, some "省人民政府和边境地区州（市）、县（市、区）人民政府及有关部门", .none, "根据国家相关部门授权依法开展禁毒国际交流与合作，与周边国家、地区建立禁毒合作机制，开展情报交流、案件协查、国际合作研究及培训等活动"⟩
theorem rule_0b7bf317dc4a_50 (e : Evidence) :
    review check_0b7bf317dc4a_50 e = .allowed ↔ established check_0b7bf317dc4a_50 e :=
  established_iff check_0b7bf317dc4a_50 e
example : tests check_0b7bf317dc4a_50 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第五十七条（节选）　各级人民政府和有关部门可以通过政府购买服务等方式，购买禁毒宣传、戒毒康复等社会服务；
许可条件与方式
-/
def check_0b7bf317dc4a_57 : Rule := ⟨.may, none, some "各级人民政府和有关部门", .method "通过政府购买服务等方式", "购买禁毒宣传、戒毒康复等社会服务"⟩
theorem rule_0b7bf317dc4a_57 (e : Evidence) :
    review check_0b7bf317dc4a_57 e = .allowed ↔ established check_0b7bf317dc4a_57 e :=
  established_iff check_0b7bf317dc4a_57 e
example : tests check_0b7bf317dc4a_57 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第二十一条（节选）　县级以上红十字会和红十字会基层组织可以参与开展养老服务人员知识和技能培训，参与兴办公益性养老机构和对老年人的公益援助项目。
许可条件与完整事项
-/
def check_73c3d006b287_21 : Rule := ⟨.may, none, some "县级以上红十字会和红十字会基层组织", .none, "参与开展养老服务人员知识和技能培训，参与兴办公益性养老机构和对老年人的公益援助项目"⟩
theorem rule_73c3d006b287_21 (e : Evidence) :
    review check_73c3d006b287_21 e = .allowed ↔ established check_73c3d006b287_21 e :=
  established_iff check_73c3d006b287_21 e
example : tests check_73c3d006b287_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第三十七条（节选）　县级以上红十字会和红十字会基层组织可以兴办医疗、康复、养老等与其宗旨相符的社会公益事业，县级以上人民政府按照规定在土地、资金、人才等方面给予扶持。
许可条件与完整事项
-/
def check_73c3d006b287_37 : Rule := ⟨.may, none, some "县级以上红十字会和红十字会基层组织", .none, "兴办医疗、康复、养老等与其宗旨相符的社会公益事业，县级以上人民政府按照规定在土地、资金、人才等方面给予扶持"⟩
theorem rule_73c3d006b287_37 (e : Evidence) :
    review check_73c3d006b287_37 e = .allowed ↔ established check_73c3d006b287_37 e :=
  established_iff check_73c3d006b287_37 e
example : tests check_73c3d006b287_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第三十七条（节选）　提供居家养老服务的组织、个人可以向县级人民政府民政部门申请备案，备案办法由省人民政府制定。
许可条件与完整事项
-/
def check_7f478852bd49_37 : Rule := ⟨.may, none, some "提供居家养老服务的组织、个人", .none, "向县级人民政府民政部门申请备案，备案办法由省人民政府制定"⟩
theorem rule_7f478852bd49_37 (e : Evidence) :
    review check_7f478852bd49_37 e = .allowed ↔ established check_7f478852bd49_37 e :=
  established_iff check_7f478852bd49_37 e
example : tests check_7f478852bd49_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第十三条（节选）　职工有权监督和罢免本选举单位的职工代表，监督和罢免办法由本单位职工代表大会确定。
行使条件与完整事项
-/
def check_70e25de10976_13 : Rule := ⟨.right, none, some "职工", .none, "监督和罢免本选举单位的职工代表，监督和罢免办法由本单位职工代表大会确定"⟩
theorem rule_70e25de10976_13 (e : Evidence) :
    review check_70e25de10976_13 e = .entitled ↔ established check_70e25de10976_13 e :=
  established_iff check_70e25de10976_13 e
example : tests check_70e25de10976_13 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第五十二条（节选）　红十字会和慈善机构可以设立艾滋病救助专项资金，接受社会捐助，为生活困难的感染者和病人及受艾滋病影响的未成年人、老年人提供帮助。
许可条件与完整事项
-/
def check_e18947a3f914_52 : Rule := ⟨.may, none, some "红十字会和慈善机构", .none, "设立艾滋病救助专项资金，接受社会捐助，为生活困难的感染者和病人及受艾滋病影响的未成年人、老年人提供帮助"⟩
theorem rule_e18947a3f914_52 (e : Evidence) :
    review check_e18947a3f914_52 e = .allowed ↔ established check_e18947a3f914_52 e :=
  established_iff check_e18947a3f914_52 e
example : tests check_e18947a3f914_52 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第三十二条（节选）　经本级人大常委会主任会议批准，可以对本级各部门、各单位、重大建设项目的预算资金使用和专项资金的使用进行调查。
许可条件与完整事项
-/
def check_e7cdf2e70fbc_32 : Rule := ⟨.may, some "经本级人大常委会主任会议批准", none, .none, "对本级各部门、各单位、重大建设项目的预算资金使用和专项资金的使用进行调查"⟩
theorem rule_e7cdf2e70fbc_32 (e : Evidence) :
    review check_e7cdf2e70fbc_32 e = .allowed ↔ established check_e7cdf2e70fbc_32 e :=
  established_iff check_e7cdf2e70fbc_32 e
example : tests check_e7cdf2e70fbc_32 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第九条（节选）　各级人民政府有关部门、司法机关、人民团体可以将属于自身职责范围且适合通过市场化方式提供的预防未成年人犯罪服务事项，按照政府采购方式和程序，交由符合条件的社会力量承担。
许可条件与完整事项
-/
def check_ad2cf94bfbcd_9 : Rule := ⟨.may, none, some "各级人民政府有关部门、司法机关、人民团体", .none, "将属于自身职责范围且适合通过市场化方式提供的预防未成年人犯罪服务事项，按照政府采购方式和程序，交由符合条件的社会力量承担"⟩
theorem rule_ad2cf94bfbcd_9 (e : Evidence) :
    review check_ad2cf94bfbcd_9 e = .allowed ↔ established check_ad2cf94bfbcd_9 e :=
  established_iff check_ad2cf94bfbcd_9 e
example : tests check_ad2cf94bfbcd_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
