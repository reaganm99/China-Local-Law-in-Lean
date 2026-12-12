import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第五条（节选）　实验区管委会可以根据实际需要，创新与台湾地区和其他境内外相关机构合作开发建设模式。
许可条件与依据
-/
def check_f566009be44a_5 : Rule := ⟨.may, none, some "实验区管委会", .basis "根据实际需要", "创新与台湾地区和其他境内外相关机构合作开发建设模式"⟩
theorem rule_f566009be44a_5 (e : Evidence) :
    review check_f566009be44a_5 e = .allowed ↔ established check_f566009be44a_5 e :=
  established_iff check_f566009be44a_5 e
example : tests check_f566009be44a_5 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第十二条（节选）　实验区管委会工作机构、各功能区管理机构、公共服务机构的管理人员可以从符合条件的台湾地区和其他境内外居民中选聘，聘请条件、年限由实验区管委会确定。
许可条件与完整事项
-/
def check_f566009be44a_12 : Rule := ⟨.may, none, some "实验区管委会工作机构、各功能区管理机构、公共服务机构的管理人员", .none, "从符合条件的台湾地区和其他境内外居民中选聘，聘请条件、年限由实验区管委会确定"⟩
theorem rule_f566009be44a_12 (e : Evidence) :
    review check_f566009be44a_12 e = .allowed ↔ established check_f566009be44a_12 e :=
  established_iff check_f566009be44a_12 e
example : tests check_f566009be44a_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第六十一条（节选）　台湾地区纠纷调处机构、会计师事务所、报关报检机构、检验检测机构、认证机构、公证机构、鉴定机构等专业机构可以在实验区开展业务。
许可条件与完整事项
-/
def check_f566009be44a_61 : Rule := ⟨.may, none, some "台湾地区纠纷调处机构、会计师事务所、报关报检机构、检验检测机构、认证机构、公证机构、鉴定机构等专业机构", .none, "在实验区开展业务"⟩
theorem rule_f566009be44a_61 (e : Evidence) :
    review check_f566009be44a_61 e = .allowed ↔ established check_f566009be44a_61 e :=
  established_iff check_f566009be44a_61 e
example : tests check_f566009be44a_61 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文节选
第二十一条（节选）　省人民政府管理专利工作的部门可以聘请有关专家组成专利鉴定咨询委员会，依照有关法律法规进行专利鉴定的咨询服务。
许可条件与完整事项
-/
def check_cb3d125c8f0f_21 : Rule := ⟨.may, none, some "省人民政府管理专利工作的部门", .none, "聘请有关专家组成专利鉴定咨询委员会，依照有关法律法规进行专利鉴定的咨询服务"⟩
theorem rule_cb3d125c8f0f_21 (e : Evidence) :
    review check_cb3d125c8f0f_21 e = .allowed ↔ established check_cb3d125c8f0f_21 e :=
  established_iff check_cb3d125c8f0f_21 e
example : tests check_cb3d125c8f0f_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第四十二条（节选）　学校可以配备专业人员，面向全体学生开展心理健康教育活动。
许可条件与完整事项
-/
def check_6d460a97e7f6_42 : Rule := ⟨.may, none, some "学校", .none, "配备专业人员，面向全体学生开展心理健康教育活动"⟩
theorem rule_6d460a97e7f6_42 (e : Evidence) :
    review check_6d460a97e7f6_42 e = .allowed ↔ established check_6d460a97e7f6_42 e :=
  established_iff check_6d460a97e7f6_42 e
example : tests check_6d460a97e7f6_42 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第三十二条（节选）　合同约定监理单位不承担抽检工作的，建设单位可以根据工程规模和实际情况，将建设单位和监理单位的抽检工作合并委托有资质的试验检测机构承担。
许可条件与依据
-/
def check_88fe87251209_32 : Rule := ⟨.may, some "合同约定监理单位不承担抽检工作的", some "建设单位", .basis "根据工程规模和实际情况", "将建设单位和监理单位的抽检工作合并委托有资质的试验检测机构承担"⟩
theorem rule_88fe87251209_32 (e : Evidence) :
    review check_88fe87251209_32 e = .allowed ↔ established check_88fe87251209_32 e :=
  established_iff check_88fe87251209_32 e
example : tests check_88fe87251209_32 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第五十九条（节选）　常务委员会可以根据需要，组织对相关法规开展执法检查，了解法规的执行情况，提出完善法规的意见。
许可条件与完整事项
-/
def check_a8dc95d80edd_59 : Rule := ⟨.may, none, some "常务委员会", .none, "根据需要，组织对相关法规开展执法检查，了解法规的执行情况，提出完善法规的意见"⟩
theorem rule_a8dc95d80edd_59 (e : Evidence) :
    review check_a8dc95d80edd_59 e = .allowed ↔ established check_a8dc95d80edd_59 e :=
  established_iff check_a8dc95d80edd_59 e
example : tests check_a8dc95d80edd_59 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第六条（节选）　代理省长的人选不是副省长的，可以根据主任会议的提名，决定任命为副省长后，决定其代理省长的职务。
许可条件与完整事项
-/
def check_810702b3ed5d_6 : Rule := ⟨.may, some "代理省长的人选不是副省长的", none, .none, "根据主任会议的提名，决定任命为副省长后，决定其代理省长的职务"⟩
theorem rule_810702b3ed5d_6 (e : Evidence) :
    review check_810702b3ed5d_6 e = .allowed ↔ established check_810702b3ed5d_6 e :=
  established_iff check_810702b3ed5d_6 e
example : tests check_810702b3ed5d_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第七条（节选）　省人大常委会可以根据主任会议的提名，通过省人大常委会特定问题调查委员会的主任委员、副主任委员和委员的人选。
许可条件与完整事项
-/
def check_810702b3ed5d_7 : Rule := ⟨.may, none, some "省人大常委会", .none, "根据主任会议的提名，通过省人大常委会特定问题调查委员会的主任委员、副主任委员和委员的人选"⟩
theorem rule_810702b3ed5d_7 (e : Evidence) :
    review check_810702b3ed5d_7 e = .allowed ↔ established check_810702b3ed5d_7 e :=
  established_iff check_810702b3ed5d_7 e
example : tests check_810702b3ed5d_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第十七条（节选）　审议撤职案时，被提出撤职的人员有权提出申诉意见。
行使条件与完整事项
-/
def check_810702b3ed5d_17 : Rule := ⟨.right, some "审议撤职案时", some "被提出撤职的人员", .none, "提出申诉意见"⟩
theorem rule_810702b3ed5d_17 (e : Evidence) :
    review check_810702b3ed5d_17 e = .entitled ↔ established check_810702b3ed5d_17 e :=
  established_iff check_810702b3ed5d_17 e
example : tests check_810702b3ed5d_17 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第二十七条（节选）　省人大常委会可以通过视察、听取专项工作报告、执法检查、询问和质询、特定问题调查等方式，了解所任命的国家机关工作人员履行职务的情况，进行法律监督和工作监督。
许可条件与方式
-/
def check_810702b3ed5d_27 : Rule := ⟨.may, none, some "省人大常委会", .method "通过视察、听取专项工作报告、执法检查、询问和质询、特定问题调查等方式", "了解所任命的国家机关工作人员履行职务的情况，进行法律监督和工作监督"⟩
theorem rule_810702b3ed5d_27 (e : Evidence) :
    review check_810702b3ed5d_27 e = .allowed ↔ established check_810702b3ed5d_27 e :=
  established_iff check_810702b3ed5d_27 e
example : tests check_810702b3ed5d_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第二十二条（节选）　主任会议根据工作需要，可以委托常务委员会办事机构、工作机构起草议案草案，并向常务委员会会议作说明。
许可条件与完整事项
-/
def check_4a0f2003a56d_22 : Rule := ⟨.may, some "主任会议根据工作需要", none, .none, "委托常务委员会办事机构、工作机构起草议案草案，并向常务委员会会议作说明"⟩
theorem rule_4a0f2003a56d_22 (e : Evidence) :
    review check_4a0f2003a56d_22 e = .allowed ↔ established check_4a0f2003a56d_22 e :=
  established_iff check_4a0f2003a56d_22 e
example : tests check_4a0f2003a56d_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第二十五条（节选）　常务委员会联组会议可以听取和审议专门委员会对议案审议意见的汇报，对会议议题进行讨论。
许可条件与完整事项
-/
def check_4a0f2003a56d_25 : Rule := ⟨.may, none, some "常务委员会联组会议", .none, "听取和审议专门委员会对议案审议意见的汇报，对会议议题进行讨论"⟩
theorem rule_4a0f2003a56d_25 (e : Evidence) :
    review check_4a0f2003a56d_25 e = .allowed ↔ established check_4a0f2003a56d_25 e :=
  established_iff check_4a0f2003a56d_25 e
example : tests check_4a0f2003a56d_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第二十四条（节选）　大会全体会议可以设旁听席。
许可条件与完整事项
-/
def check_5c39907991c8_24 : Rule := ⟨.may, none, some "大会全体会议", .none, "设旁听席"⟩
theorem rule_5c39907991c8_24 (e : Evidence) :
    review check_5c39907991c8_24 e = .allowed ↔ established check_5c39907991c8_24 e :=
  established_iff check_5c39907991c8_24 e
example : tests check_5c39907991c8_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第二十七条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_5c39907991c8_27 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_5c39907991c8_27 (e : Evidence) :
    review check_5c39907991c8_27 e = .allowed ↔ established check_5c39907991c8_27 e :=
  established_iff check_5c39907991c8_27 e
example : tests check_5c39907991c8_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc01233cf5
原文节选
第十六条（节选）　政府在粮食市场价格过低时，可以实行保护价收购，并采取相应的经济措施保证其实现。
许可条件与完整事项
-/
def check_888be99381b8_16 : Rule := ⟨.may, some "政府在粮食市场价格过低时", none, .none, "实行保护价收购，并采取相应的经济措施保证其实现"⟩
theorem rule_888be99381b8_16 (e : Evidence) :
    review check_888be99381b8_16 e = .allowed ↔ established check_888be99381b8_16 e :=
  established_iff check_888be99381b8_16 e
example : tests check_888be99381b8_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第三十五条（节选）　企业在进出口贸易中遭遇国外不公正待遇时，可以向县级以上地方人民政府商务主管部门申诉，并配合有关行政主管部门对外开展贸易壁垒调查交涉工作。
许可条件与完整事项
-/
def check_88be323fca16_35 : Rule := ⟨.may, some "企业在进出口贸易中遭遇国外不公正待遇时", none, .none, "向县级以上地方人民政府商务主管部门申诉，并配合有关行政主管部门对外开展贸易壁垒调查交涉工作"⟩
theorem rule_88be323fca16_35 (e : Evidence) :
    review check_88be323fca16_35 e = .allowed ↔ established check_88be323fca16_35 e :=
  established_iff check_88be323fca16_35 e
example : tests check_88be323fca16_35 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省企业职工合法权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286280f8218d
原文节选
第八条（节选）　企业工会有权代表职工与企业就劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利和职工参与管理等问题进行协商谈判，订立集体合同。
行使条件与完整事项
-/
def check_f623fb229e98_8 : Rule := ⟨.right, none, some "企业工会", .none, "代表职工与企业就劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利和职工参与管理等问题进行协商谈判，订立集体合同"⟩
theorem rule_f623fb229e98_8 (e : Evidence) :
    review check_f623fb229e98_8 e = .entitled ↔ established check_f623fb229e98_8 e :=
  established_iff check_f623fb229e98_8 e
example : tests check_f623fb229e98_8 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第三十三条（节选）　监督检查部门在调查过程中，可以依法约谈被调查人，进行告诫并提出整改要求。
许可条件与完整事项
-/
def check_189e56389d61_33 : Rule := ⟨.may, some "监督检查部门在调查过程中", none, .none, "依法约谈被调查人，进行告诫并提出整改要求"⟩
theorem rule_189e56389d61_33 (e : Evidence) :
    review check_189e56389d61_33 e = .allowed ↔ established check_189e56389d61_33 e :=
  established_iff check_189e56389d61_33 e
example : tests check_189e56389d61_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第三十六条（节选）　县级以上地方人民政府按照国家有关规定，可以通过政府首购、订购等方式，鼓励和支持自主创新产品的研究和应用，优先支持自主创新产品的首次应用；
许可条件与方式
-/
def check_36b1793e431f_36 : Rule := ⟨.may, some "县级以上地方人民政府按照国家有关规定", none, .method "通过政府首购、订购等方式", "鼓励和支持自主创新产品的研究和应用，优先支持自主创新产品的首次应用"⟩
theorem rule_36b1793e431f_36 (e : Evidence) :
    review check_36b1793e431f_36 e = .allowed ↔ established check_36b1793e431f_36 e :=
  established_iff check_36b1793e431f_36 e
example : tests check_36b1793e431f_36 =
    [.allowed, .outside, .outside, .outside, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第二十条（节选）　闽台农业合作企业可以申报农业产业化龙头企业和品牌农业企业，经认定后享受县级以上地方人民政府相应的优惠政策。
许可条件与完整事项
-/
def check_ef0f175013c2_20 : Rule := ⟨.may, none, some "闽台农业合作企业", .none, "申报农业产业化龙头企业和品牌农业企业，经认定后享受县级以上地方人民政府相应的优惠政策"⟩
theorem rule_ef0f175013c2_20 (e : Evidence) :
    review check_ef0f175013c2_20 e = .allowed ↔ established check_ef0f175013c2_20 e :=
  established_iff check_ef0f175013c2_20 e
example : tests check_ef0f175013c2_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省促进首台（套）技术装备推广应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f08aa998963b6
原文节选
第十条（节选）　政府采购经依法批准，可以通过公开招标以外的政府采购方式，采购达到公开招标限额标准的首台（套）技术装备。
许可条件与方式
-/
def check_adacbab48a8b_10 : Rule := ⟨.may, some "政府采购经依法批准", none, .method "通过公开招标以外的政府采购方式", "采购达到公开招标限额标准的首台（套）技术装备"⟩
theorem rule_adacbab48a8b_10 (e : Evidence) :
    review check_adacbab48a8b_10 e = .allowed ↔ established check_adacbab48a8b_10 e :=
  established_iff check_adacbab48a8b_10 e
example : tests check_adacbab48a8b_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第四十八条（节选）　县级以上地方人民政府及其有关部门可以通过消费补贴等方式，对公民在特定全民健身设施内发生的健身消费给予一定比例的补助。
许可条件与方式
-/
def check_5c63d7728e3c_48 : Rule := ⟨.may, none, some "县级以上地方人民政府及其有关部门", .method "通过消费补贴等方式", "对公民在特定全民健身设施内发生的健身消费给予一定比例的补助"⟩
theorem rule_5c63d7728e3c_48 (e : Evidence) :
    review check_5c63d7728e3c_48 e = .allowed ↔ established check_5c63d7728e3c_48 e :=
  established_iff check_5c63d7728e3c_48 e
example : tests check_5c63d7728e3c_48 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第二十九条（节选）　县级以上地方人民政府可以根据当地实际制定华侨历史文化遗存合理利用的具体办法，挖掘、阐释、宣传华侨历史文化遗存的文化内涵、历史价值和时代精神，推动华侨历史文化遗存的保护、传承与利用。
许可条件与完整事项
-/
def check_b7c73e090ffa_29 : Rule := ⟨.may, none, some "县级以上地方人民政府", .none, "根据当地实际制定华侨历史文化遗存合理利用的具体办法，挖掘、阐释、宣传华侨历史文化遗存的文化内涵、历史价值和时代精神，推动华侨历史文化遗存的保护、传承与利用"⟩
theorem rule_b7c73e090ffa_29 (e : Evidence) :
    review check_b7c73e090ffa_29 e = .allowed ↔ established check_b7c73e090ffa_29 e :=
  established_iff check_b7c73e090ffa_29 e
example : tests check_b7c73e090ffa_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第九条（节选）　县级以上政治协商会议可以邀请华侨列席会议。
许可条件与完整事项
-/
def check_adcfa1acd905_9 : Rule := ⟨.may, none, some "县级以上政治协商会议", .none, "邀请华侨列席会议"⟩
theorem rule_adcfa1acd905_9 (e : Evidence) :
    review check_adcfa1acd905_9 e = .allowed ↔ established check_adcfa1acd905_9 e :=
  established_iff check_adcfa1acd905_9 e
example : tests check_adcfa1acd905_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第二十一条（节选）　上一级人大常委会指定的工作机构可以要求下一级人大常委会指定的工作机构对其所在地有关国家机关制定的规范性文件进行研究处理，并在六十日内报告处理结果。
许可条件与完整事项
-/
def check_74d45ed4ac3e_21 : Rule := ⟨.may, none, some "上一级人大常委会指定的工作机构", .none, "要求下一级人大常委会指定的工作机构对其所在地有关国家机关制定的规范性文件进行研究处理，并在六十日内报告处理结果"⟩
theorem rule_74d45ed4ac3e_21 (e : Evidence) :
    review check_74d45ed4ac3e_21 e = .allowed ↔ established check_74d45ed4ac3e_21 e :=
  established_iff check_74d45ed4ac3e_21 e
example : tests check_74d45ed4ac3e_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第二十三条（节选）　人大常委会指定的工作机构发现规范性文件存在涉及其他机关备案审查工作职责范围的共性问题的，可以与其他机关备案审查工作机构开展联合审查，共同研究提出审查意见和建议。
许可条件与完整事项
-/
def check_74d45ed4ac3e_23 : Rule := ⟨.may, some "人大常委会指定的工作机构发现规范性文件存在涉及其他机关备案审查工作职责范围的共性问题的", none, .none, "与其他机关备案审查工作机构开展联合审查，共同研究提出审查意见和建议"⟩
theorem rule_74d45ed4ac3e_23 (e : Evidence) :
    review check_74d45ed4ac3e_23 e = .allowed ↔ established check_74d45ed4ac3e_23 e :=
  established_iff check_74d45ed4ac3e_23 e
example : tests check_74d45ed4ac3e_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df70e8c2e4e24
原文节选
第二十条（节选）　设区的市、县（市、区）人大常委会可以根据本规定，结合实际情况作出具体规定。
许可条件与完整事项
-/
def check_08c489470381_20 : Rule := ⟨.may, none, some "设区的市、县（市、区）人大常委会", .none, "根据本规定，结合实际情况作出具体规定"⟩
theorem rule_08c489470381_20 (e : Evidence) :
    review check_08c489470381_20 e = .allowed ↔ established check_08c489470381_20 e :=
  established_iff check_08c489470381_20 e
example : tests check_08c489470381_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第十一条（节选）　省人民政府可以结合本省实际，依法制定、完善土壤环境质量、风险管控等标准和土壤环境调查、监测、评估、修复等技术规范。
许可条件与依据
-/
def check_6460a94dc013_11 : Rule := ⟨.may, none, some "省人民政府", .basis "结合本省实际", "依法制定、完善土壤环境质量、风险管控等标准和土壤环境调查、监测、评估、修复等技术规范"⟩
theorem rule_6460a94dc013_11 (e : Evidence) :
    review check_6460a94dc013_11 e = .allowed ↔ established check_6460a94dc013_11 e :=
  established_iff check_6460a94dc013_11 e
example : tests check_6460a94dc013_11 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第十二条（节选）　省、设区的市人民政府可以根据本行政区域实际情况，组织生态环境、农业农村、自然资源、林业等主管部门开展土壤污染状况详查。
许可条件与依据
-/
def check_6460a94dc013_12 : Rule := ⟨.may, none, some "省、设区的市人民政府", .basis "根据本行政区域实际情况", "组织生态环境、农业农村、自然资源、林业等主管部门开展土壤污染状况详查"⟩
theorem rule_6460a94dc013_12 (e : Evidence) :
    review check_6460a94dc013_12 e = .allowed ↔ established check_6460a94dc013_12 e :=
  established_iff check_6460a94dc013_12 e
example : tests check_6460a94dc013_12 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第十三条（节选）　地方金融组织可以依法建立行业组织，发挥服务、协调和行业自律作用，配合地方金融监管部门开展行业监督管理工作，引导地方金融组织依法经营、公平竞争。
许可条件与完整事项
-/
def check_1559be5bd051_13 : Rule := ⟨.may, none, some "地方金融组织", .none, "依法建立行业组织，发挥服务、协调和行业自律作用，配合地方金融监管部门开展行业监督管理工作，引导地方金融组织依法经营、公平竞争"⟩
theorem rule_1559be5bd051_13 (e : Evidence) :
    review check_1559be5bd051_13 e = .allowed ↔ established check_1559be5bd051_13 e :=
  established_iff check_1559be5bd051_13 e
example : tests check_1559be5bd051_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第二十七条（节选）　地方金融监管部门可以对地方金融组织的经营活动及其风险状况进行非现场监管，做好实时监测、统计分析、风险处置等工作。
许可条件与完整事项
-/
def check_1559be5bd051_27 : Rule := ⟨.may, none, some "地方金融监管部门", .none, "对地方金融组织的经营活动及其风险状况进行非现场监管，做好实时监测、统计分析、风险处置等工作"⟩
theorem rule_1559be5bd051_27 (e : Evidence) :
    review check_1559be5bd051_27 e = .allowed ↔ established check_1559be5bd051_27 e :=
  established_iff check_1559be5bd051_27 e
example : tests check_1559be5bd051_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第二十九条（节选）　地方金融监管部门可以根据需要，聘请会计师事务所、法律服务机构等第三方机构协助监督检查。
许可条件与完整事项
-/
def check_1559be5bd051_29 : Rule := ⟨.may, none, some "地方金融监管部门", .none, "根据需要，聘请会计师事务所、法律服务机构等第三方机构协助监督检查"⟩
theorem rule_1559be5bd051_29 (e : Evidence) :
    review check_1559be5bd051_29 e = .allowed ↔ established check_1559be5bd051_29 e :=
  established_iff check_1559be5bd051_29 e
example : tests check_1559be5bd051_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128631cca2229
原文节选
第三条（节选）　外商投资企业职工有权依照我国工会法和工会章程的规定，建立工会组织。
行使条件与依据
-/
def check_397580c0f0a6_3 : Rule := ⟨.right, none, some "外商投资企业职工", .basis "依照我国工会法和工会章程的规定", "建立工会组织"⟩
theorem rule_397580c0f0a6_3 (e : Evidence) :
    review check_397580c0f0a6_3 e = .entitled ↔ established check_397580c0f0a6_3 e :=
  established_iff check_397580c0f0a6_3 e
example : tests check_397580c0f0a6_3 =
    [.entitled, .outside, .outside, .entitled, .outside, .entitled, .pending, .pending, .outside] := by rfl

/- 《福建省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128631cca2229
原文节选
第七条（节选）　工会有权代表职工与企业签订集体合同，指导帮助职工与企业签订劳动合同，并监督合同的执行。
行使条件与完整事项
-/
def check_397580c0f0a6_7 : Rule := ⟨.right, none, some "工会", .none, "代表职工与企业签订集体合同，指导帮助职工与企业签订劳动合同，并监督合同的执行"⟩
theorem rule_397580c0f0a6_7 (e : Evidence) :
    review check_397580c0f0a6_7 e = .entitled ↔ established check_397580c0f0a6_7 e :=
  established_iff check_397580c0f0a6_7 e
example : tests check_397580c0f0a6_7 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第二十八条（节选）　行政机关在法定职权范围内，可以通过建议、辅导、规劝、示范和约谈等非强制方式实施行政指导，引导当事人协商解决纠纷。
许可条件与完整事项
-/
def check_9f21feb486e4_28 : Rule := ⟨.may, some "行政机关在法定职权范围内", none, .none, "通过建议、辅导、规劝、示范和约谈等非强制方式实施行政指导，引导当事人协商解决纠纷"⟩
theorem rule_9f21feb486e4_28 (e : Evidence) :
    review check_9f21feb486e4_28 e = .allowed ↔ established check_9f21feb486e4_28 e :=
  established_iff check_9f21feb486e4_28 e
example : tests check_9f21feb486e4_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文节选
第二十七条（节选）　单位招用失业人员并与其签订一年以上劳动合同的，可以接受被招用的失业人员的委托，向失业保险经办机构申请职业培训补贴，用于再就业培训。
许可条件与完整事项
-/
def check_0bf2f3cfdc27_27 : Rule := ⟨.may, some "单位招用失业人员并与其签订一年以上劳动合同的", none, .none, "接受被招用的失业人员的委托，向失业保险经办机构申请职业培训补贴，用于再就业培训"⟩
theorem rule_0bf2f3cfdc27_27 (e : Evidence) :
    review check_0bf2f3cfdc27_27 e = .allowed ↔ established check_0bf2f3cfdc27_27 e :=
  established_iff check_0bf2f3cfdc27_27 e
example : tests check_0bf2f3cfdc27_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第四十条（节选）　企业、行业协会与工会可以就灵活就业和新就业形态女性劳动者的特殊权益保护和相关待遇开展协商，依法合理确定假期时间与工资、社会保险、健康体检等待遇标准。
许可条件与完整事项
-/
def check_6b6067f62677_40 : Rule := ⟨.may, none, some "企业、行业协会与工会", .none, "就灵活就业和新就业形态女性劳动者的特殊权益保护和相关待遇开展协商，依法合理确定假期时间与工资、社会保险、健康体检等待遇标准"⟩
theorem rule_6b6067f62677_40 (e : Evidence) :
    review check_6b6067f62677_40 e = .allowed ↔ established check_6b6067f62677_40 e :=
  established_iff check_6b6067f62677_40 e
example : tests check_6b6067f62677_40 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第五十二条（节选）　地方各级人民政府、有关部门和群团组织可以通过购买社会服务、开展志愿活动等方式，提供托育托管、婚恋交友、心理咨询、家庭教育指导等服务。
许可条件与方式
-/
def check_6b6067f62677_52 : Rule := ⟨.may, none, some "地方各级人民政府、有关部门和群团组织", .method "通过购买社会服务、开展志愿活动等方式", "提供托育托管、婚恋交友、心理咨询、家庭教育指导等服务"⟩
theorem rule_6b6067f62677_52 (e : Evidence) :
    review check_6b6067f62677_52 e = .allowed ↔ established check_6b6067f62677_52 e :=
  established_iff check_6b6067f62677_52 e
example : tests check_6b6067f62677_52 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第五十七条（节选）　用人单位侵害妇女劳动和社会保障权益的，人力资源和社会保障部门可以联合工会、妇女联合会、残疾人联合会等单位约谈用人单位，依法进行监督并要求其限期纠正。
许可条件与完整事项
-/
def check_6b6067f62677_57 : Rule := ⟨.may, some "用人单位侵害妇女劳动和社会保障权益的", some "人力资源和社会保障部门", .none, "联合工会、妇女联合会、残疾人联合会等单位约谈用人单位，依法进行监督并要求其限期纠正"⟩
theorem rule_6b6067f62677_57 (e : Evidence) :
    review check_6b6067f62677_57 e = .allowed ↔ established check_6b6067f62677_57 e :=
  established_iff check_6b6067f62677_57 e
example : tests check_6b6067f62677_57 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第三十九条（节选）　宗教教职人员可以按照所在地有关规定，享受基本公共服务和便利。
许可条件与依据
-/
def check_ac423f2b220e_39 : Rule := ⟨.may, none, some "宗教教职人员", .basis "按照所在地有关规定", "享受基本公共服务和便利"⟩
theorem rule_ac423f2b220e_39 (e : Evidence) :
    review check_ac423f2b220e_39 e = .allowed ↔ established check_ac423f2b220e_39 e :=
  established_iff check_ac423f2b220e_39 e
example : tests check_ac423f2b220e_39 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第三十三条（节选）　上级人民代表大会常务委员会根据需要，可以与下级人民代表大会常务委员会联动开展执法检查。
许可条件与完整事项
-/
def check_0b08bedcdc43_33 : Rule := ⟨.may, some "上级人民代表大会常务委员会根据需要", none, .none, "与下级人民代表大会常务委员会联动开展执法检查"⟩
theorem rule_0b08bedcdc43_33 (e : Evidence) :
    review check_0b08bedcdc43_33 e = .allowed ↔ established check_0b08bedcdc43_33 e :=
  established_iff check_0b08bedcdc43_33 e
example : tests check_0b08bedcdc43_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第三十九条（节选）　上级人民代表大会常务委员会根据需要，可以与下级人民代表大会常务委员会联动开展专题询问。
许可条件与完整事项
-/
def check_0b08bedcdc43_39 : Rule := ⟨.may, some "上级人民代表大会常务委员会根据需要", none, .none, "与下级人民代表大会常务委员会联动开展专题询问"⟩
theorem rule_0b08bedcdc43_39 (e : Evidence) :
    review check_0b08bedcdc43_39 e = .allowed ↔ established check_0b08bedcdc43_39 e :=
  established_iff check_0b08bedcdc43_39 e
example : tests check_0b08bedcdc43_39 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第四十五条（节选）　在专门委员会会议上答复的，提质询案的常务委员会组成人员有权列席会议，发表意见。
行使条件与完整事项
-/
def check_0b08bedcdc43_45 : Rule := ⟨.right, some "在专门委员会会议上答复的", some "提质询案的常务委员会组成人员", .none, "列席会议，发表意见"⟩
theorem rule_0b08bedcdc43_45 (e : Evidence) :
    review check_0b08bedcdc43_45 e = .entitled ↔ established check_0b08bedcdc43_45 e :=
  established_iff check_0b08bedcdc43_45 e
example : tests check_0b08bedcdc43_45 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第四十九条（节选）　主任会议可以向常务委员会提议组织关于特定问题的调查委员会，提请常务委员会会议审议。
许可条件与完整事项
-/
def check_0b08bedcdc43_49 : Rule := ⟨.may, none, some "主任会议", .none, "向常务委员会提议组织关于特定问题的调查委员会，提请常务委员会会议审议"⟩
theorem rule_0b08bedcdc43_49 (e : Evidence) :
    review check_0b08bedcdc43_49 e = .allowed ↔ established check_0b08bedcdc43_49 e :=
  established_iff check_0b08bedcdc43_49 e
example : tests check_0b08bedcdc43_49 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第十七条（节选）　其他地块需要编制修建性详细规划的，可以由建设单位组织编制，并经城市、县人民政府城乡规划主管部门依据控制性详细规划审定。
许可条件与完整事项
-/
def check_8bb9819fece5_17 : Rule := ⟨.may, some "其他地块需要编制修建性详细规划的", none, .none, "由建设单位组织编制，并经城市、县人民政府城乡规划主管部门依据控制性详细规划审定"⟩
theorem rule_8bb9819fece5_17 (e : Evidence) :
    review check_8bb9819fece5_17 e = .allowed ↔ established check_8bb9819fece5_17 e :=
  established_iff check_8bb9819fece5_17 e
example : tests check_8bb9819fece5_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第二十六条（节选）　企业、事业单位、社会组织工会委员会可以依法通过与用人单位商定的其他形式丰富民主管理方式，组织职工参与本单位民主管理。
许可条件与完整事项
-/
def check_e6a3cf3b0c02_26 : Rule := ⟨.may, none, some "企业、事业单位、社会组织工会委员会", .none, "依法通过与用人单位商定的其他形式丰富民主管理方式，组织职工参与本单位民主管理"⟩
theorem rule_e6a3cf3b0c02_26 (e : Evidence) :
    review check_e6a3cf3b0c02_26 e = .allowed ↔ established check_e6a3cf3b0c02_26 e :=
  established_iff check_e6a3cf3b0c02_26 e
example : tests check_e6a3cf3b0c02_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第四十三条（节选）　工会可以通过购买社会服务、开展志愿活动、招聘工作人员等，为劳动者提供疗休养、托育托管、婚恋交友、心理咨询等服务，提升劳动者生活品质。
许可条件与完整事项
-/
def check_e6a3cf3b0c02_43 : Rule := ⟨.may, none, some "工会", .none, "通过购买社会服务、开展志愿活动、招聘工作人员等，为劳动者提供疗休养、托育托管、婚恋交友、心理咨询等服务，提升劳动者生活品质"⟩
theorem rule_e6a3cf3b0c02_43 (e : Evidence) :
    review check_e6a3cf3b0c02_43 e = .allowed ↔ established check_e6a3cf3b0c02_43 e :=
  established_iff check_e6a3cf3b0c02_43 e
example : tests check_e6a3cf3b0c02_43 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第六条（节选）　消费者有权要求经营者提供的商品和服务，符合国家技术规范强制性要求；
行使条件与完整事项
-/
def check_daa5c4dc28a9_6 : Rule := ⟨.right, none, some "消费者", .none, "要求经营者提供的商品和服务，符合国家技术规范强制性要求"⟩
theorem rule_daa5c4dc28a9_6 (e : Evidence) :
    review check_daa5c4dc28a9_6 e = .entitled ↔ established check_daa5c4dc28a9_6 e :=
  established_iff check_daa5c4dc28a9_6 e
example : tests check_daa5c4dc28a9_6 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第十一条（节选）　消费者有权依法成立维护自身合法权益的消费者组织，依法开展社会监督。
行使条件与完整事项
-/
def check_daa5c4dc28a9_11 : Rule := ⟨.right, none, some "消费者", .none, "依法成立维护自身合法权益的消费者组织，依法开展社会监督"⟩
theorem rule_daa5c4dc28a9_11 (e : Evidence) :
    review check_daa5c4dc28a9_11 e = .entitled ↔ established check_daa5c4dc28a9_11 e :=
  established_iff check_daa5c4dc28a9_11 e
example : tests check_daa5c4dc28a9_11 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第五十五条（节选）　仲裁机构可以设立消费争议仲裁办事机构，为当事人解决消费争议提供方便。
许可条件与完整事项
-/
def check_daa5c4dc28a9_55 : Rule := ⟨.may, none, some "仲裁机构", .none, "设立消费争议仲裁办事机构，为当事人解决消费争议提供方便"⟩
theorem rule_daa5c4dc28a9_55 (e : Evidence) :
    review check_daa5c4dc28a9_55 e = .allowed ↔ established check_daa5c4dc28a9_55 e :=
  established_iff check_daa5c4dc28a9_55 e
example : tests check_daa5c4dc28a9_55 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第二十六条（节选）　劳动行政主管部门的矿山安全监督人员有权进入矿山企业，在现场检查安全状况；
行使条件与完整事项
-/
def check_536d3066d874_26 : Rule := ⟨.right, none, some "劳动行政主管部门的矿山安全监督人员", .none, "进入矿山企业，在现场检查安全状况"⟩
theorem rule_536d3066d874_26 (e : Evidence) :
    review check_536d3066d874_26 e = .entitled ↔ established check_536d3066d874_26 e :=
  established_iff check_536d3066d874_26 e
example : tests check_536d3066d874_26 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文节选
第十四条（节选）　工会劳动法律监督委员会可以根据实际需要，聘请人大代表、政协委员、专家学者、社会人士等担任特邀监督员，任期根据聘请协议确定。
许可条件与依据
-/
def check_65c6174df4a3_14 : Rule := ⟨.may, none, some "工会劳动法律监督委员会", .basis "根据实际需要", "聘请人大代表、政协委员、专家学者、社会人士等担任特邀监督员，任期根据聘请协议确定"⟩
theorem rule_65c6174df4a3_14 (e : Evidence) :
    review check_65c6174df4a3_14 e = .allowed ↔ established check_65c6174df4a3_14 e :=
  established_iff check_65c6174df4a3_14 e
example : tests check_65c6174df4a3_14 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198df5ee39c00d8
原文节选
第四十二条（节选）　地方各级人民政府可以通过购买服务的方式，依法将矛盾纠纷调解、特殊人群服务管理、预防未成年人违法犯罪、社会心理服务等事项委托符合条件的社会组织承担。
许可条件与方式
-/
def check_55dd285e32aa_42 : Rule := ⟨.may, none, some "地方各级人民政府", .method "通过购买服务的方式", "依法将矛盾纠纷调解、特殊人群服务管理、预防未成年人违法犯罪、社会心理服务等事项委托符合条件的社会组织承担"⟩
theorem rule_55dd285e32aa_42 (e : Evidence) :
    review check_55dd285e32aa_42 e = .allowed ↔ established check_55dd285e32aa_42 e :=
  established_iff check_55dd285e32aa_42 e
example : tests check_55dd285e32aa_42 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第二十七条（节选）　地方各级人民政府及其有关部门可以依法通过购买服务等方式，支持志愿服务运营管理，并依照国家有关规定向社会公开购买服务的项目目录、服务标准、资金预算等相关情况。
许可条件与完整事项
-/
def check_6a930fcade2b_27 : Rule := ⟨.may, none, some "地方各级人民政府及其有关部门", .none, "依法通过购买服务等方式，支持志愿服务运营管理，并依照国家有关规定向社会公开购买服务的项目目录、服务标准、资金预算等相关情况"⟩
theorem rule_6a930fcade2b_27 (e : Evidence) :
    review check_6a930fcade2b_27 e = .allowed ↔ established check_6a930fcade2b_27 e :=
  established_iff check_6a930fcade2b_27 e
example : tests check_6a930fcade2b_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第四十条（节选）　志愿服务组织可以通过服务积分、时间存取及会员互助等方式，激励志愿者长期参与志愿服务活动。
许可条件与方式
-/
def check_6a930fcade2b_40 : Rule := ⟨.may, none, some "志愿服务组织", .method "通过服务积分、时间存取及会员互助等方式", "激励志愿者长期参与志愿服务活动"⟩
theorem rule_6a930fcade2b_40 (e : Evidence) :
    review check_6a930fcade2b_40 e = .allowed ↔ established check_6a930fcade2b_40 e :=
  established_iff check_6a930fcade2b_40 e
example : tests check_6a930fcade2b_40 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省房屋消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eef8352eca
原文节选
第十二条（节选）　逾期满一年未能交付使用的，消费者有权要求经营者退还预付款，并赔偿消费者受到的损失。
行使条件与完整事项
-/
def check_63ac0f9702a5_12 : Rule := ⟨.right, some "逾期满一年未能交付使用的", some "消费者", .none, "要求经营者退还预付款，并赔偿消费者受到的损失"⟩
theorem rule_63ac0f9702a5_12 (e : Evidence) :
    review check_63ac0f9702a5_12 e = .entitled ↔ established check_63ac0f9702a5_12 e :=
  established_iff check_63ac0f9702a5_12 e
example : tests check_63ac0f9702a5_12 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第二十六条（节选）　学校、教师基于教育目的，可以按照国家和省有关规定对违规违纪的未成年学生予以教育惩戒，及时纠正未成年学生错误言行，培养未成年学生的规则意识和责任意识。
许可条件与完整事项
-/
def check_db4030f7699c_26 : Rule := ⟨.may, some "学校、教师基于教育目的", none, .none, "按照国家和省有关规定对违规违纪的未成年学生予以教育惩戒，及时纠正未成年学生错误言行，培养未成年学生的规则意识和责任意识"⟩
theorem rule_db4030f7699c_26 (e : Evidence) :
    review check_db4030f7699c_26 e = .allowed ↔ established check_db4030f7699c_26 e :=
  established_iff check_db4030f7699c_26 e
example : tests check_db4030f7699c_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第三十三条（节选）　保护区管理机构可以依照森林法、野生动物保护法等有关法律、法规的规定，对在保护区内的违法行为予以查处。
许可条件与依据
-/
def check_8c2a5e439b99_33 : Rule := ⟨.may, none, some "保护区管理机构", .basis "依照森林法、野生动物保护法等有关法律、法规的规定", "对在保护区内的违法行为予以查处"⟩
theorem rule_8c2a5e439b99_33 (e : Evidence) :
    review check_8c2a5e439b99_33 e = .allowed ↔ established check_8c2a5e439b99_33 e :=
  established_iff check_8c2a5e439b99_33 e
example : tests check_8c2a5e439b99_33 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第三十三条（节选）　武夷山国家公园所在地县（市、区）人民政府可以根据保护和管理需要，会同国家公园管理机构建立考核检查评价机制，对国家公园所在地乡（镇）人民政府、街道办事处在国家公园自然资源管理和生态保护等方面的情况进行考核。
许可条件与依据
-/
def check_3111ea86d4ef_33 : Rule := ⟨.may, none, some "武夷山国家公园所在地县（市、区）人民政府", .basis "根据保护和管理需要", "会同国家公园管理机构建立考核检查评价机制，对国家公园所在地乡（镇）人民政府、街道办事处在国家公园自然资源管理和生态保护等方面的情况进行考核"⟩
theorem rule_3111ea86d4ef_33 (e : Evidence) :
    review check_3111ea86d4ef_33 e = .allowed ↔ established check_3111ea86d4ef_33 e :=
  established_iff check_3111ea86d4ef_33 e
example : tests check_3111ea86d4ef_33 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第五十四条（节选）　武夷山国家公园所在地县级以上地方人民代表大会常务委员会可以与江西省武夷山国家公园所在地县级以上地方人民代表大会常务委员会，通过协同组织代表调研、视察、执法检查等方式，加强对国家公园保护、建设和管理工作的监督。
许可条件与完整事项
-/
def check_3111ea86d4ef_54 : Rule := ⟨.may, none, some "武夷山国家公园所在地县级以上地方人民代表大会常务委员会", .none, "与江西省武夷山国家公园所在地县级以上地方人民代表大会常务委员会，通过协同组织代表调研、视察、执法检查等方式，加强对国家公园保护、建设和管理工作的监督"⟩
theorem rule_3111ea86d4ef_54 (e : Evidence) :
    review check_3111ea86d4ef_54 e = .allowed ↔ established check_3111ea86d4ef_54 e :=
  established_iff check_3111ea86d4ef_54 e
example : tests check_3111ea86d4ef_54 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第五条（节选）　省人民政府生态环境主管部门依照法律、法规等规定，可以会同有关部门，采取约谈、区域限批、考核评价等方式，督促设区的市、县（市、区）人民政府落实水污染防治工作。
许可条件与完整事项
-/
def check_b68f96ee18c7_5 : Rule := ⟨.may, some "省人民政府生态环境主管部门依照法律、法规等规定", none, .none, "会同有关部门，采取约谈、区域限批、考核评价等方式，督促设区的市、县（市、区）人民政府落实水污染防治工作"⟩
theorem rule_b68f96ee18c7_5 (e : Evidence) :
    review check_b68f96ee18c7_5 e = .allowed ↔ established check_b68f96ee18c7_5 e :=
  established_iff check_b68f96ee18c7_5 e
example : tests check_b68f96ee18c7_5 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第十三条（节选）　省人民政府可以根据水环境质量改善目标的需要，确定水污染物排放标准中特别排放限值的实施范围。
许可条件与依据
-/
def check_b68f96ee18c7_13 : Rule := ⟨.may, none, some "省人民政府", .basis "根据水环境质量改善目标的需要", "确定水污染物排放标准中特别排放限值的实施范围"⟩
theorem rule_b68f96ee18c7_13 (e : Evidence) :
    review check_b68f96ee18c7_13 e = .allowed ↔ established check_b68f96ee18c7_13 e :=
  established_iff check_b68f96ee18c7_13 e
example : tests check_b68f96ee18c7_13 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第四十条（节选）　沿海县级以上地方人民政府可以通过为参加海上搜寻救助的人员购买相关商业保险等方式，提高救助保障水平。
许可条件与方式
-/
def check_f310a655a25c_40 : Rule := ⟨.may, none, some "沿海县级以上地方人民政府", .method "通过为参加海上搜寻救助的人员购买相关商业保险等方式", "提高救助保障水平"⟩
theorem rule_f310a655a25c_40 (e : Evidence) :
    review check_f310a655a25c_40 e = .allowed ↔ established check_f310a655a25c_40 e :=
  established_iff check_f310a655a25c_40 e
example : tests check_f310a655a25c_40 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第二十二条（节选）　地方各级人民政府及有关部门可以通过政府购买服务等方式，推进消防教育培训、技术服务和物防、技防等工作。
许可条件与方式
-/
def check_ef8e53219b83_22 : Rule := ⟨.may, none, some "地方各级人民政府及有关部门", .method "通过政府购买服务等方式", "推进消防教育培训、技术服务和物防、技防等工作"⟩
theorem rule_ef8e53219b83_22 (e : Evidence) :
    review check_ef8e53219b83_22 e = .allowed ↔ established check_ef8e53219b83_22 e :=
  established_iff check_ef8e53219b83_22 e
example : tests check_ef8e53219b83_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文节选
第三十条（节选）　县级以上地方人民政府可以采取资金补助、委托管理、定向扶持、产业转移、吸引社会资金、社区共建等方式，加强湿地保护与建设。
许可条件与方式
-/
def check_34bc449f8e32_30 : Rule := ⟨.may, none, some "县级以上地方人民政府", .method "采取资金补助、委托管理、定向扶持、产业转移、吸引社会资金、社区共建等方式", "加强湿地保护与建设"⟩
theorem rule_34bc449f8e32_30 (e : Evidence) :
    review check_34bc449f8e32_30 e = .allowed ↔ established check_34bc449f8e32_30 e :=
  established_iff check_34bc449f8e32_30 e
example : tests check_34bc449f8e32_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第三十四条（节选）　县级以上地方人民政府可以建立横向生态保护补偿机制，推动生态公益林所在地区和受益地区通过资金补偿、对口协作等方式建立补偿关系。
许可条件与完整事项
-/
def check_f4396bc09c9d_34 : Rule := ⟨.may, none, some "县级以上地方人民政府", .none, "建立横向生态保护补偿机制，推动生态公益林所在地区和受益地区通过资金补偿、对口协作等方式建立补偿关系"⟩
theorem rule_f4396bc09c9d_34 (e : Evidence) :
    review check_f4396bc09c9d_34 e = .allowed ↔ established check_f4396bc09c9d_34 e :=
  established_iff check_f4396bc09c9d_34 e
example : tests check_f4396bc09c9d_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853b3a21349
原文节选
第四条（节选）　若干个私营企业工会小组可以组成联合基层工会。
许可条件与完整事项
-/
def check_1c002fee1a01_4 : Rule := ⟨.may, none, some "若干个私营企业工会小组", .none, "组成联合基层工会"⟩
theorem rule_1c002fee1a01_4 (e : Evidence) :
    review check_1c002fee1a01_4 e = .allowed ↔ established check_1c002fee1a01_4 e :=
  established_iff check_1c002fee1a01_4 e
example : tests check_1c002fee1a01_4 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017443d41e0804b8
原文节选
第四条（节选）　地方各级人民政府可以通过购买服务等方式支持红十字会承接与其职责相关的政府公共服务职能，扶持红十字会兴办与其宗旨相符的公益事业，并对其工作和活动进行监督。
许可条件与完整事项
-/
def check_73a95ddf73e6_4 : Rule := ⟨.may, none, some "地方各级人民政府", .none, "通过购买服务等方式支持红十字会承接与其职责相关的政府公共服务职能，扶持红十字会兴办与其宗旨相符的公益事业，并对其工作和活动进行监督"⟩
theorem rule_73a95ddf73e6_4 (e : Evidence) :
    review check_73a95ddf73e6_4 e = .allowed ↔ established check_73a95ddf73e6_4 e :=
  established_iff check_73a95ddf73e6_4 e
example : tests check_73a95ddf73e6_4 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第三十三条（节选）　有关部门可以根据经济发展情况扩大优待项目，提高优待水平。
许可条件与完整事项
-/
def check_852b3b54a213_33 : Rule := ⟨.may, none, some "有关部门", .none, "根据经济发展情况扩大优待项目，提高优待水平"⟩
theorem rule_852b3b54a213_33 (e : Evidence) :
    review check_852b3b54a213_33 e = .allowed ↔ established check_852b3b54a213_33 e :=
  established_iff check_852b3b54a213_33 e
example : tests check_852b3b54a213_33 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第四十一条（节选）　从事养老服务的机构和社会化组织符合规定条件的，可以享受相应的税费减免、建设补助和运营补贴等优惠政策，用水、用电、用气等按照居民生活类价格执行，并免收相应配套费。
许可条件与完整事项
-/
def check_852b3b54a213_41 : Rule := ⟨.may, some "从事养老服务的机构和社会化组织符合规定条件的", none, .none, "享受相应的税费减免、建设补助和运营补贴等优惠政策，用水、用电、用气等按照居民生活类价格执行，并免收相应配套费"⟩
theorem rule_852b3b54a213_41 (e : Evidence) :
    review check_852b3b54a213_41 e = .allowed ↔ established check_852b3b54a213_41 e :=
  established_iff check_852b3b54a213_41 e
example : tests check_852b3b54a213_41 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第六十六条（节选）　人民法院可以予以训诫，责令具结悔过。
许可条件与完整事项
-/
def check_852b3b54a213_66 : Rule := ⟨.may, none, some "人民法院", .none, "予以训诫，责令具结悔过"⟩
theorem rule_852b3b54a213_66 (e : Evidence) :
    review check_852b3b54a213_66 e = .allowed ↔ established check_852b3b54a213_66 e :=
  established_iff check_852b3b54a213_66 e
example : tests check_852b3b54a213_66 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第二十一条（节选）　县级以上行政执法机关根据行政执法需要，可以组织相关行政执法机关联合执法。
许可条件与完整事项
-/
def check_10af3cef6da8_21 : Rule := ⟨.may, some "县级以上行政执法机关根据行政执法需要", none, .none, "组织相关行政执法机关联合执法"⟩
theorem rule_10af3cef6da8_21 (e : Evidence) :
    review check_10af3cef6da8_21 e = .allowed ↔ established check_10af3cef6da8_21 e :=
  established_iff check_10af3cef6da8_21 e
example : tests check_10af3cef6da8_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第十条（节选）　县级以上道路运输管理机构根据当地客运市场的供求状况、主要客流流向和流量变化情况，可以适时调整客运结构，完善客运布局，满足公众出行要求。
许可条件与完整事项
-/
def check_5a4237eca946_10 : Rule := ⟨.may, some "县级以上道路运输管理机构根据当地客运市场的供求状况、主要客流流向和流量变化情况", none, .none, "适时调整客运结构，完善客运布局，满足公众出行要求"⟩
theorem rule_5a4237eca946_10 (e : Evidence) :
    review check_5a4237eca946_10 e = .allowed ↔ established check_5a4237eca946_10 e :=
  established_iff check_5a4237eca946_10 e
example : tests check_5a4237eca946_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第四十九条（节选）　县级以上人大常委会可以综合运用听取和审议专项工作报告、询问、质询、特定问题调查等方式，对审计查出问题整改情况开展跟踪督办。
许可条件与完整事项
-/
def check_d4eef2272051_49 : Rule := ⟨.may, none, some "县级以上人大常委会", .none, "综合运用听取和审议专项工作报告、询问、质询、特定问题调查等方式，对审计查出问题整改情况开展跟踪督办"⟩
theorem rule_d4eef2272051_49 (e : Evidence) :
    review check_d4eef2272051_49 e = .allowed ↔ established check_d4eef2272051_49 e :=
  established_iff check_d4eef2272051_49 e
example : tests check_d4eef2272051_49 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第五十条（节选）　根据需要，可以要求审计查出突出问题的被审计部门、单位负责人到会听取意见，回答询问。
许可条件与完整事项
-/
def check_d4eef2272051_50 : Rule := ⟨.may, some "根据需要", none, .none, "要求审计查出突出问题的被审计部门、单位负责人到会听取意见，回答询问"⟩
theorem rule_d4eef2272051_50 (e : Evidence) :
    review check_d4eef2272051_50 e = .allowed ↔ established check_d4eef2272051_50 e :=
  established_iff check_d4eef2272051_50 e
example : tests check_d4eef2272051_50 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第五条（节选）　各级食品安全委员会可以成立专家委员会，参与食品安全风险分析与评估活动，为重大决策、查处食品安全违法行为等提供专家意见。
许可条件与完整事项
-/
def check_13c31f72871c_5 : Rule := ⟨.may, none, some "各级食品安全委员会", .none, "成立专家委员会，参与食品安全风险分析与评估活动，为重大决策、查处食品安全违法行为等提供专家意见"⟩
theorem rule_13c31f72871c_5 (e : Evidence) :
    review check_13c31f72871c_5 e = .allowed ↔ established check_13c31f72871c_5 e :=
  established_iff check_13c31f72871c_5 e
example : tests check_13c31f72871c_5 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省高质量充分就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b43b47cd742bb
原文节选
第六条（节选）　行业协会、商会等社会组织可以向地方各级人民政府及有关部门反映本行业在招聘用工、职业培训、稳定岗位等方面的需求和信息，并根据需要为用人单位提供相关服务。
许可条件与完整事项
-/
def check_b5b6bf305be7_6 : Rule := ⟨.may, none, some "行业协会、商会等社会组织", .none, "向地方各级人民政府及有关部门反映本行业在招聘用工、职业培训、稳定岗位等方面的需求和信息，并根据需要为用人单位提供相关服务"⟩
theorem rule_b5b6bf305be7_6 (e : Evidence) :
    review check_b5b6bf305be7_6 e = .allowed ↔ established check_b5b6bf305be7_6 e :=
  established_iff check_b5b6bf305be7_6 e
example : tests check_b5b6bf305be7_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福建省高质量充分就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b43b47cd742bb
原文节选
第四十二条（节选）　县级以上地方人民政府可以通过政府购买服务、有关部门与高校共建就业创业服务站等方式，提供毕业生离校前就业服务；
许可条件与方式
-/
def check_b5b6bf305be7_42 : Rule := ⟨.may, none, some "县级以上地方人民政府", .method "通过政府购买服务、有关部门与高校共建就业创业服务站等方式", "提供毕业生离校前就业服务"⟩
theorem rule_b5b6bf305be7_42 (e : Evidence) :
    review check_b5b6bf305be7_42 e = .allowed ↔ established check_b5b6bf305be7_42 e :=
  established_iff check_b5b6bf305be7_42 e
example : tests check_b5b6bf305be7_42 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
