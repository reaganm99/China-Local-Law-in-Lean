import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第十九条（节选）　经培训、考核合格后，可以在执业活动中采用与其专业相关的现代科学技术方法。
条件许可行为
-/
def check_bf5cddcf6d71_19 : Rule := ⟨.may, some "经培训、考核合格后", none, "在执业活动中采用与其专业相关的现代科学技术方法"⟩
theorem rule_bf5cddcf6d71_19 (x : Request) :
    basis check_bf5cddcf6d71_19 x = .allowed ↔ established check_bf5cddcf6d71_19 x :=
  basis_iff check_bf5cddcf6d71_19 x
example : tests check_bf5cddcf6d71_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第二十五条（节选）　不同选区选出的代表可以酝酿、联合提出候选人。
主体许可行为
-/
def check_c2c6ff74b783_25 : Rule := ⟨.may, none, some "不同选区选出的代表", "酝酿、联合提出候选人"⟩
theorem rule_c2c6ff74b783_25 (x : Request) :
    basis check_c2c6ff74b783_25 x = .allowed ↔ established check_c2c6ff74b783_25 x :=
  basis_iff check_c2c6ff74b783_25 x
example : tests check_c2c6ff74b783_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第三十八条（节选）　乡镇人民代表大会代表在乡镇人民代表大会闭会期间，有权向主席团提出对各方面工作的建议、批评和意见。
条件权利行使
-/
def check_c2c6ff74b783_38 : Rule := ⟨.right, some "乡镇人民代表大会代表在乡镇人民代表大会闭会期间", none, "向主席团提出对各方面工作的建议、批评和意见"⟩
theorem rule_c2c6ff74b783_38 (x : Request) :
    basis check_c2c6ff74b783_38 x = .entitled ↔ established check_c2c6ff74b783_38 x :=
  basis_iff check_c2c6ff74b783_38 x
example : tests check_c2c6ff74b783_38 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省人民代表大会及其常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bea140abc
原文节选
第八条（节选）　旁听公民对省人大及其常委会会议审议、讨论的主要事项有意见的，可以在会场外以口头或者书面形式向省人民代表大会会议秘书处或者省人大常委会办公厅反映。
条件许可行为
-/
def check_0d81353fb96d_8 : Rule := ⟨.may, some "旁听公民对省人大及其常委会会议审议、讨论的主要事项有意见的", none, "在会场外以口头或者书面形式向省人民代表大会会议秘书处或者省人大常委会办公厅反映"⟩
theorem rule_0d81353fb96d_8 (x : Request) :
    basis check_0d81353fb96d_8 x = .allowed ↔ established check_0d81353fb96d_8 x :=
  basis_iff check_0d81353fb96d_8 x
example : tests check_0d81353fb96d_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第十八条（节选）　主任会议认为法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_f6f074ff7291_18 : Rule := ⟨.may, some "主任会议认为法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_f6f074ff7291_18 (x : Request) :
    basis check_f6f074ff7291_18 x = .allowed ↔ established check_f6f074ff7291_18 x :=
  basis_iff check_f6f074ff7291_18 x
example : tests check_f6f074ff7291_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第二十二条（节选）　对法规案审议意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件许可行为
-/
def check_f6f074ff7291_22 : Rule := ⟨.may, some "对法规案审议意见比较一致的", none, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_f6f074ff7291_22 (x : Request) :
    basis check_f6f074ff7291_22 x = .allowed ↔ established check_f6f074ff7291_22 x :=
  basis_iff check_f6f074ff7291_22 x
example : tests check_f6f074ff7291_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第五十二条（节选）　设区的市在组织起草、论证法规草案过程中，可以邀请省人民代表大会有关专门委员会或者常务委员会工作委员会派员参与。
条件许可行为
-/
def check_f6f074ff7291_52 : Rule := ⟨.may, some "设区的市在组织起草、论证法规草案过程中", none, "邀请省人民代表大会有关专门委员会或者常务委员会工作委员会派员参与"⟩
theorem rule_f6f074ff7291_52 (x : Request) :
    basis check_f6f074ff7291_52 x = .allowed ↔ established check_f6f074ff7291_52 x :=
  basis_iff check_f6f074ff7291_52 x
example : tests check_f6f074ff7291_52 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第八十九条（节选）　省人民代表大会专门委员会、常务委员会工作委员会可以组织对有关法规或者法规中的有关规定进行立法后评估。
主体许可行为
-/
def check_f6f074ff7291_89 : Rule := ⟨.may, none, some "省人民代表大会专门委员会、常务委员会工作委员会", "组织对有关法规或者法规中的有关规定进行立法后评估"⟩
theorem rule_f6f074ff7291_89 (x : Request) :
    basis check_f6f074ff7291_89 x = .allowed ↔ established check_f6f074ff7291_89 x :=
  basis_iff check_f6f074ff7291_89 x
example : tests check_f6f074ff7291_89 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第五条（节选）　在省人民代表大会闭会期间，省人民代表大会常务委员会可以决定撤销省人民政府个别副省长和由常务委员会任命的省人民政府其他组成人员的职务。
条件许可行为
-/
def check_71f958398023_5 : Rule := ⟨.may, some "在省人民代表大会闭会期间", some "省人民代表大会常务委员会", "决定撤销省人民政府个别副省长和由常务委员会任命的省人民政府其他组成人员的职务"⟩
theorem rule_71f958398023_5 (x : Request) :
    basis check_71f958398023_5 x = .allowed ↔ established check_71f958398023_5 x :=
  basis_iff check_71f958398023_5 x
example : tests check_71f958398023_5 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df26841dfe
原文节选
第七条（节选）　常委会可以向社会公开征集听取和审议专项工作报告的议题建议。
主体许可行为
-/
def check_00c214b84e8b_7 : Rule := ⟨.may, none, some "常委会", "向社会公开征集听取和审议专项工作报告的议题建议"⟩
theorem rule_00c214b84e8b_7 (x : Request) :
    basis check_00c214b84e8b_7 x = .allowed ↔ established check_00c214b84e8b_7 x :=
  basis_iff check_00c214b84e8b_7 x
example : tests check_00c214b84e8b_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df26841dfe
原文节选
第九条（节选）　有关专门委员会或者工作机构可以对有关工作进行调查研究。
主体许可行为
-/
def check_00c214b84e8b_9 : Rule := ⟨.may, none, some "有关专门委员会或者工作机构", "对有关工作进行调查研究"⟩
theorem rule_00c214b84e8b_9 (x : Request) :
    basis check_00c214b84e8b_9 x = .allowed ↔ established check_00c214b84e8b_9 x :=
  basis_iff check_00c214b84e8b_9 x
example : tests check_00c214b84e8b_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第十二条（节选）　常务委员会可以邀请全国人民代表大会代表、省人民代表大会代表以及有关的县级人民代表大会常务委员会的负责人、省人民代表大会常务委员会基层立法联系点的负责人列席会议。
主体许可行为
-/
def check_2ae63ddb6c9a_12 : Rule := ⟨.may, none, some "常务委员会", "邀请全国人民代表大会代表、省人民代表大会代表以及有关的县级人民代表大会常务委员会的负责人、省人民代表大会常务委员会基层立法联系点的负责人列席会议"⟩
theorem rule_2ae63ddb6c9a_12 (x : Request) :
    basis check_2ae63ddb6c9a_12 x = .allowed ↔ established check_2ae63ddb6c9a_12 x :=
  basis_iff check_2ae63ddb6c9a_12 x
example : tests check_2ae63ddb6c9a_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第十七条（节选）　常务委员会工作机构可以向主任会议提出有关议案的建议。
主体许可行为
-/
def check_2ae63ddb6c9a_17 : Rule := ⟨.may, none, some "常务委员会工作机构", "向主任会议提出有关议案的建议"⟩
theorem rule_2ae63ddb6c9a_17 (x : Request) :
    basis check_2ae63ddb6c9a_17 x = .allowed ↔ established check_2ae63ddb6c9a_17 x :=
  basis_iff check_2ae63ddb6c9a_17 x
example : tests check_2ae63ddb6c9a_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第六十六条（节选）　代表审议议案和报告时，可以向有关地方国家机关提出询问。
条件许可行为
-/
def check_718df954bca4_66 : Rule := ⟨.may, some "代表审议议案和报告时", none, "向有关地方国家机关提出询问"⟩
theorem rule_718df954bca4_66 (x : Request) :
    basis check_718df954bca4_66 x = .allowed ↔ established check_718df954bca4_66 x :=
  basis_iff check_718df954bca4_66 x
example : tests check_718df954bca4_66 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第七十条（节选）　省人民代表大会可以组织关于特定问题的调查委员会。
主体许可行为
-/
def check_718df954bca4_70 : Rule := ⟨.may, none, some "省人民代表大会", "组织关于特定问题的调查委员会"⟩
theorem rule_718df954bca4_70 (x : Request) :
    basis check_718df954bca4_70 x = .allowed ↔ established check_718df954bca4_70 x :=
  basis_iff check_718df954bca4_70 x
example : tests check_718df954bca4_70 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第七十一条（节选）　调查委员会可以聘请有关专家参加工作。
主体许可行为
-/
def check_718df954bca4_71 : Rule := ⟨.may, none, some "调查委员会", "聘请有关专家参加工作"⟩
theorem rule_718df954bca4_71 (x : Request) :
    basis check_718df954bca4_71 x = .allowed ↔ established check_718df954bca4_71 x :=
  basis_iff check_718df954bca4_71 x
example : tests check_718df954bca4_71 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第二十五条（节选）　纠纷当事人可以委托代理人提出申请、参加调解和订立调解协议。
主体许可行为
-/
def check_d4b4f63cb8ab_25 : Rule := ⟨.may, none, some "纠纷当事人", "委托代理人提出申请、参加调解和订立调解协议"⟩
theorem rule_d4b4f63cb8ab_25 (x : Request) :
    basis check_d4b4f63cb8ab_25 x = .allowed ↔ established check_d4b4f63cb8ab_25 x :=
  basis_iff check_d4b4f63cb8ab_25 x
example : tests check_d4b4f63cb8ab_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第三十六条（节选）　基层人民法院可以组织人民调解员旁听依法公开审理的案件。
主体许可行为
-/
def check_d4b4f63cb8ab_36 : Rule := ⟨.may, none, some "基层人民法院", "组织人民调解员旁听依法公开审理的案件"⟩
theorem rule_d4b4f63cb8ab_36 (x : Request) :
    basis check_d4b4f63cb8ab_36 x = .allowed ↔ established check_d4b4f63cb8ab_36 x :=
  basis_iff check_d4b4f63cb8ab_36 x
example : tests check_d4b4f63cb8ab_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第二十八条（节选）　县级以上人民政府可以设立价格调节基金。
主体许可行为
-/
def check_a3d6ad48f021_28 : Rule := ⟨.may, none, some "县级以上人民政府", "设立价格调节基金"⟩
theorem rule_a3d6ad48f021_28 (x : Request) :
    basis check_a3d6ad48f021_28 x = .allowed ↔ established check_a3d6ad48f021_28 x :=
  basis_iff check_a3d6ad48f021_28 x
example : tests check_a3d6ad48f021_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd58140d75
原文节选
第七条（节选）　自然人、法人或者其他组织有权对损害企业和企业经营管理者合法权益的行为进行检举、揭发。
主体权利行使
-/
def check_7a3bfb0c86f2_7 : Rule := ⟨.right, none, some "自然人、法人或者其他组织", "对损害企业和企业经营管理者合法权益的行为进行检举、揭发"⟩
theorem rule_7a3bfb0c86f2_7 (x : Request) :
    basis check_7a3bfb0c86f2_7 x = .entitled ↔ established check_7a3bfb0c86f2_7 x :=
  basis_iff check_7a3bfb0c86f2_7 x
example : tests check_7a3bfb0c86f2_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd58140d75
原文节选
第十六条（节选）　企业和企业经营管理者认为行政机关的具体行政行为侵犯其合法权益的，可以自行或者委托有关社会组织依法申请行政复议或者提起行政诉讼；
条件许可行为
-/
def check_7a3bfb0c86f2_16 : Rule := ⟨.may, some "企业和企业经营管理者认为行政机关的具体行政行为侵犯其合法权益的", none, "自行或者委托有关社会组织依法申请行政复议或者提起行政诉讼"⟩
theorem rule_7a3bfb0c86f2_16 (x : Request) :
    basis check_7a3bfb0c86f2_16 x = .allowed ↔ established check_7a3bfb0c86f2_16 x :=
  basis_iff check_7a3bfb0c86f2_16 x
example : tests check_7a3bfb0c86f2_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第十三条（节选）　企业可以建立职工代表大会团（组）长联席会议制度。
主体许可行为
-/
def check_a57eea822575_13 : Rule := ⟨.may, none, some "企业", "建立职工代表大会团（组）长联席会议制度"⟩
theorem rule_a57eea822575_13 (x : Request) :
    basis check_a57eea822575_13 x = .allowed ↔ established check_a57eea822575_13 x :=
  basis_iff check_a57eea822575_13 x
example : tests check_a57eea822575_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第十五条（节选）　企业可以召开职工大会。
主体许可行为
-/
def check_a57eea822575_15 : Rule := ⟨.may, none, some "企业", "召开职工大会"⟩
theorem rule_a57eea822575_15 (x : Request) :
    basis check_a57eea822575_15 x = .allowed ↔ established check_a57eea822575_15 x :=
  basis_iff check_a57eea822575_15 x
example : tests check_a57eea822575_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文节选
第四条（节选）　任何单位和个人有权对违法增加企业负担的行为进行举报、投诉。
主体权利行使
-/
def check_638c84fa5d80_4 : Rule := ⟨.right, none, some "任何单位和个人", "对违法增加企业负担的行为进行举报、投诉"⟩
theorem rule_638c84fa5d80_4 (x : Request) :
    basis check_638c84fa5d80_4 x = .entitled ↔ established check_638c84fa5d80_4 x :=
  basis_iff check_638c84fa5d80_4 x
example : tests check_638c84fa5d80_4 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文节选
第十九条（节选）　企业认为人民政府及其他国家机关、组织制定的规范性文件侵犯企业合法权益的，可以要求有关机关对规范性文件予以审查处理。
条件许可行为
-/
def check_638c84fa5d80_19 : Rule := ⟨.may, some "企业认为人民政府及其他国家机关、组织制定的规范性文件侵犯企业合法权益的", none, "要求有关机关对规范性文件予以审查处理"⟩
theorem rule_638c84fa5d80_19 (x : Request) :
    basis check_638c84fa5d80_19 x = .allowed ↔ established check_638c84fa5d80_19 x :=
  basis_iff check_638c84fa5d80_19 x
example : tests check_638c84fa5d80_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文节选
第二十条（节选）　企业认为具体行政行为违法增加其负担的，可以依法申请行政复议或者提起行政诉讼；
条件许可行为
-/
def check_638c84fa5d80_20 : Rule := ⟨.may, some "企业认为具体行政行为违法增加其负担的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_638c84fa5d80_20 (x : Request) :
    basis check_638c84fa5d80_20 x = .allowed ↔ established check_638c84fa5d80_20 x :=
  basis_iff check_638c84fa5d80_20 x
example : tests check_638c84fa5d80_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第三十二条（节选）　成绩突出的，可以按照规定破格申报相应的专业技术职务任职资格、享受政府特殊津贴和相关荣誉称号。
条件许可行为
-/
def check_b856d81d772a_32 : Rule := ⟨.may, some "成绩突出的", none, "按照规定破格申报相应的专业技术职务任职资格、享受政府特殊津贴和相关荣誉称号"⟩
theorem rule_b856d81d772a_32 (x : Request) :
    basis check_b856d81d772a_32 x = .allowed ↔ established check_b856d81d772a_32 x :=
  basis_iff check_b856d81d772a_32 x
example : tests check_b856d81d772a_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第三十五条（节选）　企业、事业单位可以与参加科技成果转化的有关人员签订在职期间或者离职、退休后一定期限内保守本单位技术秘密的协议；
主体许可行为
-/
def check_b856d81d772a_35 : Rule := ⟨.may, none, some "企业、事业单位", "与参加科技成果转化的有关人员签订在职期间或者离职、退休后一定期限内保守本单位技术秘密的协议"⟩
theorem rule_b856d81d772a_35 (x : Request) :
    basis check_b856d81d772a_35 x = .allowed ↔ established check_b856d81d772a_35 x :=
  basis_iff check_b856d81d772a_35 x
example : tests check_b856d81d772a_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第三十四条（节选）　符合条件的茶叶生产经营者经申请后，可以依法使用茶叶地理标志产品专用标志。
条件许可行为
-/
def check_0bfba7b0e29b_34 : Rule := ⟨.may, some "符合条件的茶叶生产经营者经申请后", none, "依法使用茶叶地理标志产品专用标志"⟩
theorem rule_0bfba7b0e29b_34 (x : Request) :
    basis check_0bfba7b0e29b_34 x = .allowed ↔ established check_0bfba7b0e29b_34 x :=
  basis_iff check_0bfba7b0e29b_34 x
example : tests check_0bfba7b0e29b_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文节选
第二十六条（节选）　公民、法人或者其他组织有权要求采集、使用其信息的单位和个人更正、删除与其相关的不实信息。
主体权利行使
-/
def check_37bd207a107a_26 : Rule := ⟨.right, none, some "公民、法人或者其他组织", "要求采集、使用其信息的单位和个人更正、删除与其相关的不实信息"⟩
theorem rule_37bd207a107a_26 (x : Request) :
    basis check_37bd207a107a_26 x = .entitled ↔ established check_37bd207a107a_26 x :=
  basis_iff check_37bd207a107a_26 x
example : tests check_37bd207a107a_26 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第十三条（节选）　公证机构可以依法在人民法院取证、送达、保全、执行等环节提供公证法律服务。
主体许可行为
-/
def check_76c26e2caae5_13 : Rule := ⟨.may, none, some "公证机构", "依法在人民法院取证、送达、保全、执行等环节提供公证法律服务"⟩
theorem rule_76c26e2caae5_13 (x : Request) :
    basis check_76c26e2caae5_13 x = .allowed ↔ established check_76c26e2caae5_13 x :=
  basis_iff check_76c26e2caae5_13 x
example : tests check_76c26e2caae5_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第四十三条（节选）　公证机构赔偿后，可以向有故意或者重大过失的公证员追偿。
条件许可行为
-/
def check_76c26e2caae5_43 : Rule := ⟨.may, some "公证机构赔偿后", none, "向有故意或者重大过失的公证员追偿"⟩
theorem rule_76c26e2caae5_43 (x : Request) :
    basis check_76c26e2caae5_43 x = .allowed ↔ established check_76c26e2caae5_43 x :=
  basis_iff check_76c26e2caae5_43 x
example : tests check_76c26e2caae5_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第五十条（节选）　逾期不接受处理的，交通运输综合执法机构或者公安交通管理部门可以根据有关技术监控记录资料依法对超限运输车辆实施处罚。
条件许可行为
-/
def check_1546c9175fe3_50 : Rule := ⟨.may, some "逾期不接受处理的", some "交通运输综合执法机构或者公安交通管理部门", "根据有关技术监控记录资料依法对超限运输车辆实施处罚"⟩
theorem rule_1546c9175fe3_50 (x : Request) :
    basis check_1546c9175fe3_50 x = .allowed ↔ established check_1546c9175fe3_50 x :=
  basis_iff check_1546c9175fe3_50 x
example : tests check_1546c9175fe3_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文节选
第十六条（节选）　在案件申诉、再审过程中，有权依法查阅、摘抄、复制原审案件的案卷材料。
条件权利行使
-/
def check_24e6fb19d3e7_16 : Rule := ⟨.right, some "在案件申诉、再审过程中", none, "依法查阅、摘抄、复制原审案件的案卷材料"⟩
theorem rule_24e6fb19d3e7_16 (x : Request) :
    basis check_24e6fb19d3e7_16 x = .entitled ↔ established check_24e6fb19d3e7_16 x :=
  basis_iff check_24e6fb19d3e7_16 x
example : tests check_24e6fb19d3e7_16 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文节选
第二十二条（节选）　律师认为公安机关、人民检察院、人民法院及其工作人员阻碍其依法行使执业权利的，有权向同级或者上一级人民检察院申诉或者控告。
条件权利行使
-/
def check_24e6fb19d3e7_22 : Rule := ⟨.right, some "律师认为公安机关、人民检察院、人民法院及其工作人员阻碍其依法行使执业权利的", none, "向同级或者上一级人民检察院申诉或者控告"⟩
theorem rule_24e6fb19d3e7_22 (x : Request) :
    basis check_24e6fb19d3e7_22 x = .entitled ↔ established check_24e6fb19d3e7_22 x :=
  basis_iff check_24e6fb19d3e7_22 x
example : tests check_24e6fb19d3e7_22 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文节选
第二十八条（节选）　律师事务所赔偿后，可以向有故意或者重大过失行为的律师追偿。
条件许可行为
-/
def check_24e6fb19d3e7_28 : Rule := ⟨.may, some "律师事务所赔偿后", none, "向有故意或者重大过失行为的律师追偿"⟩
theorem rule_24e6fb19d3e7_28 (x : Request) :
    basis check_24e6fb19d3e7_28 x = .allowed ↔ established check_24e6fb19d3e7_28 x :=
  basis_iff check_24e6fb19d3e7_28 x
example : tests check_24e6fb19d3e7_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文节选
第十八条（节选）　被审计对象对审计结论有异议的，可以向本单位主要负责人或者权力机构提起申诉。
条件许可行为
-/
def check_403083af73ea_18 : Rule := ⟨.may, some "被审计对象对审计结论有异议的", none, "向本单位主要负责人或者权力机构提起申诉"⟩
theorem rule_403083af73ea_18 (x : Request) :
    basis check_403083af73ea_18 x = .allowed ↔ established check_403083af73ea_18 x :=
  basis_iff check_403083af73ea_18 x
example : tests check_403083af73ea_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文节选
第十一条（节选）　因农业机械产品销售、维修、作业质量发生争议的，当事人可以协商解决；
条件许可行为
-/
def check_ad99656251ee_11 : Rule := ⟨.may, some "因农业机械产品销售、维修、作业质量发生争议的", some "当事人", "协商解决"⟩
theorem rule_ad99656251ee_11 (x : Request) :
    basis check_ad99656251ee_11 x = .allowed ↔ established check_ad99656251ee_11 x :=
  basis_iff check_ad99656251ee_11 x
example : tests check_ad99656251ee_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第三十四条（节选）　被抽查人对检测结果有异议的，可以申请复检。
条件许可行为
-/
def check_a962fe5dc407_34 : Rule := ⟨.may, some "被抽查人对检测结果有异议的", none, "申请复检"⟩
theorem rule_a962fe5dc407_34 (x : Request) :
    basis check_a962fe5dc407_34 x = .allowed ↔ established check_a962fe5dc407_34 x :=
  basis_iff check_a962fe5dc407_34 x
example : tests check_a962fe5dc407_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第十八条（节选）　县级人民政府交通运输行政主管部门和乡镇人民政府可以聘请群众代表参与农村公路建设质量和施工安全的监督工作。
主体许可行为
-/
def check_77511b143c63_18 : Rule := ⟨.may, none, some "县级人民政府交通运输行政主管部门和乡镇人民政府", "聘请群众代表参与农村公路建设质量和施工安全的监督工作"⟩
theorem rule_77511b143c63_18 (x : Request) :
    basis check_77511b143c63_18 x = .allowed ↔ established check_77511b143c63_18 x :=
  basis_iff check_77511b143c63_18 x
example : tests check_77511b143c63_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省办理人民代表大会代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b26a0b0a6c
原文节选
第十九条（节选）　人大代表有权对有关机关、单位负责人依法提出询问和质询。
主体权利行使
-/
def check_ae8044a84025_19 : Rule := ⟨.right, none, some "人大代表", "对有关机关、单位负责人依法提出询问和质询"⟩
theorem rule_ae8044a84025_19 (x : Request) :
    basis check_ae8044a84025_19 x = .entitled ↔ established check_ae8044a84025_19 x :=
  basis_iff check_ae8044a84025_19 x
example : tests check_ae8044a84025_19 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文节选
第二十条（节选）　双方当事人可以依法申请仲裁审查或者司法确认。
主体许可行为
-/
def check_5546a2343297_20 : Rule := ⟨.may, none, some "双方当事人", "依法申请仲裁审查或者司法确认"⟩
theorem rule_5546a2343297_20 (x : Request) :
    basis check_5546a2343297_20 x = .allowed ↔ established check_5546a2343297_20 x :=
  basis_iff check_5546a2343297_20 x
example : tests check_5546a2343297_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文节选
第二十八条（节选）　仲裁委员会在案件处理完结后，可以向用人单位和有关部门提出依法规范用工行为、加强监督管理的书面建议。
条件许可行为
-/
def check_5546a2343297_28 : Rule := ⟨.may, some "仲裁委员会在案件处理完结后", none, "向用人单位和有关部门提出依法规范用工行为、加强监督管理的书面建议"⟩
theorem rule_5546a2343297_28 (x : Request) :
    basis check_5546a2343297_28 x = .allowed ↔ established check_5546a2343297_28 x :=
  basis_iff check_5546a2343297_28 x
example : tests check_5546a2343297_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第三十六条（节选）　发现危及劳动者安全和健康的紧急情况时，有权采取或要求采取紧急措施。
条件权利行使
-/
def check_4c8391f57392_36 : Rule := ⟨.right, some "发现危及劳动者安全和健康的紧急情况时", none, "采取或要求采取紧急措施"⟩
theorem rule_4c8391f57392_36 (x : Request) :
    basis check_4c8391f57392_36 x = .entitled ↔ established check_4c8391f57392_36 x :=
  basis_iff check_4c8391f57392_36 x
example : tests check_4c8391f57392_36 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第四十八条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者起诉。
条件许可行为
-/
def check_4c8391f57392_48 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者起诉"⟩
theorem rule_4c8391f57392_48 (x : Request) :
    basis check_4c8391f57392_48 x = .allowed ↔ established check_4c8391f57392_48 x :=
  basis_iff check_4c8391f57392_48 x
example : tests check_4c8391f57392_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fcae3a7330
原文节选
第九条（节选）　县级以上人民政府侨务部门可以协助受赠人办理有关入境手续。
主体许可行为
-/
def check_0cd88a91fe5b_9 : Rule := ⟨.may, none, some "县级以上人民政府侨务部门", "协助受赠人办理有关入境手续"⟩
theorem rule_0cd88a91fe5b_9 (x : Request) :
    basis check_0cd88a91fe5b_9 x = .allowed ↔ established check_0cd88a91fe5b_9 x :=
  basis_iff check_0cd88a91fe5b_9 x
example : tests check_0cd88a91fe5b_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fcae3a7330
原文节选
第十五条（节选）　政府有关部门可以对其财务进行审计。
主体许可行为
-/
def check_0cd88a91fe5b_15 : Rule := ⟨.may, none, some "政府有关部门", "对其财务进行审计"⟩
theorem rule_0cd88a91fe5b_15 (x : Request) :
    basis check_0cd88a91fe5b_15 x = .allowed ↔ established check_0cd88a91fe5b_15 x :=
  basis_iff check_0cd88a91fe5b_15 x
example : tests check_0cd88a91fe5b_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第二十六条（节选）　被侵害者的合法权益受到不正当竞争行为损害的，可以向人民法院提起诉讼。
条件许可行为
-/
def check_9dac0ab1fb2e_26 : Rule := ⟨.may, some "被侵害者的合法权益受到不正当竞争行为损害的", none, "向人民法院提起诉讼"⟩
theorem rule_9dac0ab1fb2e_26 (x : Request) :
    basis check_9dac0ab1fb2e_26 x = .allowed ↔ established check_9dac0ab1fb2e_26 x :=
  basis_iff check_9dac0ab1fb2e_26 x
example : tests check_9dac0ab1fb2e_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文节选
第九条（节选）　有关单位或者个人对古树名木的认定有异议的，可以向省人民政府绿化委员会提出。
条件许可行为
-/
def check_9b05e902156a_9 : Rule := ⟨.may, some "有关单位或者个人对古树名木的认定有异议的", none, "向省人民政府绿化委员会提出"⟩
theorem rule_9b05e902156a_9 (x : Request) :
    basis check_9b05e902156a_9 x = .allowed ↔ established check_9b05e902156a_9 x :=
  basis_iff check_9b05e902156a_9 x
example : tests check_9b05e902156a_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文节选
第十一条（节选）　有关单位或者个人对确定的古树名木养护责任有异议的，可以向县级以上人民政府林业、城市绿化行政主管部门申请复核。
条件许可行为
-/
def check_9b05e902156a_11 : Rule := ⟨.may, some "有关单位或者个人对确定的古树名木养护责任有异议的", none, "向县级以上人民政府林业、城市绿化行政主管部门申请复核"⟩
theorem rule_9b05e902156a_11 (x : Request) :
    basis check_9b05e902156a_11 x = .allowed ↔ established check_9b05e902156a_11 x :=
  basis_iff check_9b05e902156a_11 x
example : tests check_9b05e902156a_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第四十九条（节选）　其所在的司法鉴定机构承担赔偿责任后，可以向有过错的司法鉴定人追偿。
条件许可行为
-/
def check_f750bbe7913a_49 : Rule := ⟨.may, some "其所在的司法鉴定机构承担赔偿责任后", none, "向有过错的司法鉴定人追偿"⟩
theorem rule_f750bbe7913a_49 (x : Request) :
    basis check_f750bbe7913a_49 x = .allowed ↔ established check_f750bbe7913a_49 x :=
  basis_iff check_f750bbe7913a_49 x
example : tests check_f750bbe7913a_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省各级人民代表大会及其常务委员会执行地方组织法的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4307b92d9d
原文节选
第四条（节选）　代表可以跨代表团联合提名候选人。
主体许可行为
-/
def check_9f16616b1ed6_4 : Rule := ⟨.may, none, some "代表", "跨代表团联合提名候选人"⟩
theorem rule_9f16616b1ed6_4 (x : Request) :
    basis check_9f16616b1ed6_4 x = .allowed ↔ established check_9f16616b1ed6_4 x :=
  basis_iff check_9f16616b1ed6_4 x
example : tests check_9f16616b1ed6_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省各级人民代表大会常务委员会执法检查工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0dcaaec25ee
原文节选
第二条（节选）　执法检查前，本级人民代表大会有关专门委员会或者常务委员会有关工作机构可以对重点问题开展专题调查研究。
条件许可行为
-/
def check_f14b4dd1680f_2 : Rule := ⟨.may, some "执法检查前", some "本级人民代表大会有关专门委员会或者常务委员会有关工作机构", "对重点问题开展专题调查研究"⟩
theorem rule_f14b4dd1680f_2 (x : Request) :
    basis check_f14b4dd1680f_2 x = .allowed ↔ established check_f14b4dd1680f_2 x :=
  basis_iff check_f14b4dd1680f_2 x
example : tests check_f14b4dd1680f_2 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省各级人民代表大会常务委员会执法检查工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0dcaaec25ee
原文节选
第十八条（节选）　任何单位和个人可以向组织执法检查的常务委员会或者上级常务委员会反映执法检查组成员的违纪违法行为；
主体许可行为
-/
def check_f14b4dd1680f_18 : Rule := ⟨.may, none, some "任何单位和个人", "向组织执法检查的常务委员会或者上级常务委员会反映执法检查组成员的违纪违法行为"⟩
theorem rule_f14b4dd1680f_18 (x : Request) :
    basis check_f14b4dd1680f_18 x = .allowed ↔ established check_f14b4dd1680f_18 x :=
  basis_iff check_f14b4dd1680f_18 x
example : tests check_f14b4dd1680f_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督司法工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba05aa6db493d
原文节选
第五条（节选）　常务委员会可以邀请本级人民代表大会代表和有关专家参与监督司法的相关工作。
主体许可行为
-/
def check_2610cae826b7_5 : Rule := ⟨.may, none, some "常务委员会", "邀请本级人民代表大会代表和有关专家参与监督司法的相关工作"⟩
theorem rule_2610cae826b7_5 (x : Request) :
    basis check_2610cae826b7_5 x = .allowed ↔ established check_2610cae826b7_5 x :=
  basis_iff check_2610cae826b7_5 x
example : tests check_2610cae826b7_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督司法工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba05aa6db493d
原文节选
第九条（节选）　常务委员会可以对司法工作专项工作报告、执法检查报告作出决议；
主体许可行为
-/
def check_2610cae826b7_9 : Rule := ⟨.may, none, some "常务委员会", "对司法工作专项工作报告、执法检查报告作出决议"⟩
theorem rule_2610cae826b7_9 (x : Request) :
    basis check_2610cae826b7_9 x = .allowed ↔ established check_2610cae826b7_9 x :=
  basis_iff check_2610cae826b7_9 x
example : tests check_2610cae826b7_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第三十七条（节选）　常务委员会会议审议议案和相关报告时，常务委员会组成人员可以向有关机关提出询问。
条件许可行为
-/
def check_4c700194e7f5_37 : Rule := ⟨.may, some "常务委员会会议审议议案和相关报告时", some "常务委员会组成人员", "向有关机关提出询问"⟩
theorem rule_4c700194e7f5_37 (x : Request) :
    basis check_4c700194e7f5_37 x = .allowed ↔ established check_4c700194e7f5_37 x :=
  basis_iff check_4c700194e7f5_37 x
example : tests check_4c700194e7f5_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第六十二条（节选）　受监督的国家机关或者工作人员认为常务委员会对其作出的有关监督的决议、决定或者监督意见书不适当的，可以向本级或者上一级常务委员会提出书面意见。
条件许可行为
-/
def check_4c700194e7f5_62 : Rule := ⟨.may, some "受监督的国家机关或者工作人员认为常务委员会对其作出的有关监督的决议、决定或者监督意见书不适当的", none, "向本级或者上一级常务委员会提出书面意见"⟩
theorem rule_4c700194e7f5_62 (x : Request) :
    basis check_4c700194e7f5_62 x = .allowed ↔ established check_4c700194e7f5_62 x :=
  basis_iff check_4c700194e7f5_62 x
example : tests check_4c700194e7f5_62 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第六十三条（节选）　受监督的国家机关或者工作人员认为常务委员会组成人员或者工作人员履行职责不适当的，可以建议常务委员会调查处理；
条件许可行为
-/
def check_4c700194e7f5_63 : Rule := ⟨.may, some "受监督的国家机关或者工作人员认为常务委员会组成人员或者工作人员履行职责不适当的", none, "建议常务委员会调查处理"⟩
theorem rule_4c700194e7f5_63 (x : Request) :
    basis check_4c700194e7f5_63 x = .allowed ↔ established check_4c700194e7f5_63 x :=
  basis_iff check_4c700194e7f5_63 x
example : tests check_4c700194e7f5_63 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第二十条（节选）　乡、民族乡、镇的直属机关的人口总数够产生一至三名代表的，可以单独划分选区；
条件许可行为
-/
def check_8238333422ae_20 : Rule := ⟨.may, some "乡、民族乡、镇的直属机关的人口总数够产生一至三名代表的", none, "单独划分选区"⟩
theorem rule_8238333422ae_20 (x : Request) :
    basis check_8238333422ae_20 x = .allowed ↔ established check_8238333422ae_20 x :=
  basis_iff check_8238333422ae_20 x
example : tests check_8238333422ae_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第二十四条（节选）　旅居国外的中华人民共和国公民在县级以下人民代表大会代表选举期间在国内的，可以参加原籍地或者出国前居住地的选举。
条件许可行为
-/
def check_8238333422ae_24 : Rule := ⟨.may, some "旅居国外的中华人民共和国公民在县级以下人民代表大会代表选举期间在国内的", none, "参加原籍地或者出国前居住地的选举"⟩
theorem rule_8238333422ae_24 (x : Request) :
    basis check_8238333422ae_24 x = .allowed ↔ established check_8238333422ae_24 x :=
  basis_iff check_8238333422ae_24 x
example : tests check_8238333422ae_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第二十九条（节选）　各政党、各人民团体可以联合或者单独向选举委员会或本级人民代表大会主席团推荐代表候选人。
主体许可行为
-/
def check_8238333422ae_29 : Rule := ⟨.may, none, some "各政党、各人民团体", "联合或者单独向选举委员会或本级人民代表大会主席团推荐代表候选人"⟩
theorem rule_8238333422ae_29 (x : Request) :
    basis check_8238333422ae_29 x = .allowed ↔ established check_8238333422ae_29 x :=
  basis_iff check_8238333422ae_29 x
example : tests check_8238333422ae_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第四十条（节选）　选民如果是文盲或者因残疾不能写选票的，可以委托他信任的人代写。
条件许可行为
-/
def check_8238333422ae_40 : Rule := ⟨.may, some "选民如果是文盲或者因残疾不能写选票的", none, "委托他信任的人代写"⟩
theorem rule_8238333422ae_40 (x : Request) :
    basis check_8238333422ae_40 x = .allowed ↔ established check_8238333422ae_40 x :=
  basis_iff check_8238333422ae_40 x
example : tests check_8238333422ae_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省商会条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdad744254e60
原文节选
第十三条（节选）　经商会人民调解委员会调解达成调解协议的，双方当事人可以依法向人民法院申请司法确认。
条件许可行为
-/
def check_9a2f85d84462_13 : Rule := ⟨.may, some "经商会人民调解委员会调解达成调解协议的", some "双方当事人", "依法向人民法院申请司法确认"⟩
theorem rule_9a2f85d84462_13 (x : Request) :
    basis check_9a2f85d84462_13 x = .allowed ↔ established check_9a2f85d84462_13 x :=
  basis_iff check_9a2f85d84462_13 x
example : tests check_9a2f85d84462_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省商会条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdad744254e60
原文节选
第十七条（节选）　县级以上人民政府及其有关部门可以将适宜由商会承接的行业管理与协调、社会事务服务与管理、技术和市场服务等事项通过竞争性方式交由具备条件的商会承担；
主体许可行为
-/
def check_9a2f85d84462_17 : Rule := ⟨.may, none, some "县级以上人民政府及其有关部门", "将适宜由商会承接的行业管理与协调、社会事务服务与管理、技术和市场服务等事项通过竞争性方式交由具备条件的商会承担"⟩
theorem rule_9a2f85d84462_17 (x : Request) :
    basis check_9a2f85d84462_17 x = .allowed ↔ established check_9a2f85d84462_17 x :=
  basis_iff check_9a2f85d84462_17 x
example : tests check_9a2f85d84462_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第十八条（节选）　城市、县人民政府城乡规划主管部门和镇人民政府可以组织编制重要街区、重点景观区、广场、公园、大型公共服务设施用地、重要交通枢纽用地以及其他重要地块的修建性详细规划。
主体许可行为
-/
def check_c6e0413dde15_18 : Rule := ⟨.may, none, some "城市、县人民政府城乡规划主管部门和镇人民政府", "组织编制重要街区、重点景观区、广场、公园、大型公共服务设施用地、重要交通枢纽用地以及其他重要地块的修建性详细规划"⟩
theorem rule_c6e0413dde15_18 (x : Request) :
    basis check_c6e0413dde15_18 x = .allowed ↔ established check_c6e0413dde15_18 x :=
  basis_iff check_c6e0413dde15_18 x
example : tests check_c6e0413dde15_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第四十条（节选）　城镇体系规划、城市总体规划、镇总体规划有《中华人民共和国城乡规划法》第四十七条规定情形的，组织编制机关可以依法进行修改。
条件许可行为
-/
def check_c6e0413dde15_40 : Rule := ⟨.may, some "城镇体系规划、城市总体规划、镇总体规划有《中华人民共和国城乡规划法》第四十七条规定情形的", some "组织编制机关", "依法进行修改"⟩
theorem rule_c6e0413dde15_40 (x : Request) :
    basis check_c6e0413dde15_40 x = .allowed ↔ established check_c6e0413dde15_40 x :=
  basis_iff check_c6e0413dde15_40 x
example : tests check_c6e0413dde15_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第四十七条（节选）　任何单位或者个人有权就涉嫌违法的建设活动向城乡规划主管部门或者其他有关部门举报。
主体权利行使
-/
def check_c6e0413dde15_47 : Rule := ⟨.right, none, some "任何单位或者个人", "就涉嫌违法的建设活动向城乡规划主管部门或者其他有关部门举报"⟩
theorem rule_c6e0413dde15_47 (x : Request) :
    basis check_c6e0413dde15_47 x = .entitled ↔ established check_c6e0413dde15_47 x :=
  basis_iff check_c6e0413dde15_47 x
example : tests check_c6e0413dde15_47 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceb8109e0743
原文节选
第十五条（节选）　建设监察组织在收集证据时，可以采取抽样取证的方法；
条件许可行为
-/
def check_3ba6a20c9171_15 : Rule := ⟨.may, some "建设监察组织在收集证据时", none, "采取抽样取证的方法"⟩
theorem rule_3ba6a20c9171_15 (x : Request) :
    basis check_3ba6a20c9171_15 x = .allowed ↔ established check_3ba6a20c9171_15 x :=
  basis_iff check_3ba6a20c9171_15 x
example : tests check_3ba6a20c9171_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第十条（节选）　房地产交易当事人可以委托代理人代理交易。
主体许可行为
-/
def check_3134aba95732_10 : Rule := ⟨.may, none, some "房地产交易当事人", "委托代理人代理交易"⟩
theorem rule_3134aba95732_10 (x : Request) :
    basis check_3134aba95732_10 x = .allowed ↔ established check_3134aba95732_10 x :=
  basis_iff check_3134aba95732_10 x
example : tests check_3134aba95732_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第三十八条（节选）　当事人对处罚决定不服的，可以依法申请复议或提起诉讼。
条件许可行为
-/
def check_3134aba95732_38 : Rule := ⟨.may, some "当事人对处罚决定不服的", none, "依法申请复议或提起诉讼"⟩
theorem rule_3134aba95732_38 (x : Request) :
    basis check_3134aba95732_38 x = .allowed ↔ established check_3134aba95732_38 x :=
  basis_iff check_3134aba95732_38 x
example : tests check_3134aba95732_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第三十六条（节选）　燃气用户对管道燃气计量表准确度有异议的，可以委托法定计量检定机构检定。
条件许可行为
-/
def check_5a97323663a8_36 : Rule := ⟨.may, some "燃气用户对管道燃气计量表准确度有异议的", none, "委托法定计量检定机构检定"⟩
theorem rule_5a97323663a8_36 (x : Request) :
    basis check_5a97323663a8_36 x = .allowed ↔ established check_5a97323663a8_36 x :=
  basis_iff check_5a97323663a8_36 x
example : tests check_5a97323663a8_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第十一条（节选）　公安机关可以参与乡镇（街道）、村（社区）化解纠纷工作；
主体许可行为
-/
def check_45e59abc919f_11 : Rule := ⟨.may, none, some "公安机关", "参与乡镇（街道）、村（社区）化解纠纷工作"⟩
theorem rule_45e59abc919f_11 (x : Request) :
    basis check_45e59abc919f_11 x = .allowed ↔ established check_45e59abc919f_11 x :=
  basis_iff check_45e59abc919f_11 x
example : tests check_45e59abc919f_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第二十三条（节选）　化解纠纷过程中，可以邀请有关组织以及党代表、人大代表、政协委员、法律专家、心理专家、社区工作者、社会志愿者等参与化解纠纷。
条件许可行为
-/
def check_45e59abc919f_23 : Rule := ⟨.may, some "化解纠纷过程中", none, "邀请有关组织以及党代表、人大代表、政协委员、法律专家、心理专家、社区工作者、社会志愿者等参与化解纠纷"⟩
theorem rule_45e59abc919f_23 (x : Request) :
    basis check_45e59abc919f_23 x = .allowed ↔ established check_45e59abc919f_23 x :=
  basis_iff check_45e59abc919f_23 x
example : tests check_45e59abc919f_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第二十八条（节选）　不同意调解或者调解不成的，当事人可以通过行政裁决、行政复议、仲裁、诉讼等方式化解纠纷。
条件许可行为
-/
def check_45e59abc919f_28 : Rule := ⟨.may, some "不同意调解或者调解不成的", some "当事人", "通过行政裁决、行政复议、仲裁、诉讼等方式化解纠纷"⟩
theorem rule_45e59abc919f_28 (x : Request) :
    basis check_45e59abc919f_28 x = .allowed ↔ established check_45e59abc919f_28 x :=
  basis_iff check_45e59abc919f_28 x
example : tests check_45e59abc919f_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第三十条（节选）　宗教教职人员经宗教团体按照规定程序认定并报县级以上宗教事务主管部门备案后，可以从事宗教教务活动。
条件许可行为
-/
def check_761811f510b9_30 : Rule := ⟨.may, some "宗教教职人员经宗教团体按照规定程序认定并报县级以上宗教事务主管部门备案后", none, "从事宗教教务活动"⟩
theorem rule_761811f510b9_30 (x : Request) :
    basis check_761811f510b9_30 x = .allowed ↔ established check_761811f510b9_30 x :=
  basis_iff check_761811f510b9_30 x
example : tests check_761811f510b9_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8be793cb08fd
原文节选
第二十七条（节选）　县级人民政府可以根据实际情况定期举办综合性运动会。
主体许可行为
-/
def check_e178674ad6ff_27 : Rule := ⟨.may, none, some "县级人民政府", "根据实际情况定期举办综合性运动会"⟩
theorem rule_e178674ad6ff_27 (x : Request) :
    basis check_e178674ad6ff_27 x = .allowed ↔ established check_e178674ad6ff_27 x :=
  basis_iff check_e178674ad6ff_27 x
example : tests check_e178674ad6ff_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第九条（节选）　代表在审议议案和报告时，可以向本级有关国家机关提出询问。
条件许可行为
-/
def check_18ed021294cb_9 : Rule := ⟨.may, some "代表在审议议案和报告时", none, "向本级有关国家机关提出询问"⟩
theorem rule_18ed021294cb_9 (x : Request) :
    basis check_18ed021294cb_9 x = .allowed ↔ established check_18ed021294cb_9 x :=
  basis_iff check_18ed021294cb_9 x
example : tests check_18ed021294cb_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第十条（节选）　提质询案的代表半数以上对答复不满意的，可以要求受质询机关再作答复。
条件许可行为
-/
def check_18ed021294cb_10 : Rule := ⟨.may, some "提质询案的代表半数以上对答复不满意的", none, "要求受质询机关再作答复"⟩
theorem rule_18ed021294cb_10 (x : Request) :
    basis check_18ed021294cb_10 x = .allowed ↔ established check_18ed021294cb_10 x :=
  basis_iff check_18ed021294cb_10 x
example : tests check_18ed021294cb_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第十一条（节选）　不同选区或者选举单位的代表可以酝酿、联合提出候选人。
主体许可行为
-/
def check_18ed021294cb_11 : Rule := ⟨.may, none, some "不同选区或者选举单位的代表", "酝酿、联合提出候选人"⟩
theorem rule_18ed021294cb_11 (x : Request) :
    basis check_18ed021294cb_11 x = .allowed ↔ established check_18ed021294cb_11 x :=
  basis_iff check_18ed021294cb_11 x
example : tests check_18ed021294cb_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第十四条（节选）　代表有权向本级人民代表大会提出对各方面工作的建议、批评和意见。
主体权利行使
-/
def check_18ed021294cb_14 : Rule := ⟨.right, none, some "代表", "向本级人民代表大会提出对各方面工作的建议、批评和意见"⟩
theorem rule_18ed021294cb_14 (x : Request) :
    basis check_18ed021294cb_14 x = .entitled ↔ established check_18ed021294cb_14 x :=
  basis_iff check_18ed021294cb_14 x
example : tests check_18ed021294cb_14 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第十六条（节选）　代表可以通过多种方式听取、反映原选区选民或者原选举单位的意见和要求。
主体许可行为
-/
def check_18ed021294cb_16 : Rule := ⟨.may, none, some "代表", "通过多种方式听取、反映原选区选民或者原选举单位的意见和要求"⟩
theorem rule_18ed021294cb_16 (x : Request) :
    basis check_18ed021294cb_16 x = .allowed ↔ established check_18ed021294cb_16 x :=
  basis_iff check_18ed021294cb_16 x
example : tests check_18ed021294cb_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第十七条（节选）　县级以上的各级人民代表大会代表可以参加下级人民代表大会代表的代表小组活动。
主体许可行为
-/
def check_18ed021294cb_17 : Rule := ⟨.may, none, some "县级以上的各级人民代表大会代表", "参加下级人民代表大会代表的代表小组活动"⟩
theorem rule_18ed021294cb_17 (x : Request) :
    basis check_18ed021294cb_17 x = .allowed ↔ established check_18ed021294cb_17 x :=
  basis_iff check_18ed021294cb_17 x
example : tests check_18ed021294cb_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第十八条（节选）　代表可以持代表证就地进行视察。
主体许可行为
-/
def check_18ed021294cb_18 : Rule := ⟨.may, none, some "代表", "持代表证就地进行视察"⟩
theorem rule_18ed021294cb_18 (x : Request) :
    basis check_18ed021294cb_18 x = .allowed ↔ established check_18ed021294cb_18 x :=
  basis_iff check_18ed021294cb_18 x
example : tests check_18ed021294cb_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第二十四条（节选）　代表在本级人民代表大会闭会期间，有权向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见。
条件权利行使
-/
def check_18ed021294cb_24 : Rule := ⟨.right, some "代表在本级人民代表大会闭会期间", none, "向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见"⟩
theorem rule_18ed021294cb_24 (x : Request) :
    basis check_18ed021294cb_24 x = .entitled ↔ established check_18ed021294cb_24 x :=
  basis_iff check_18ed021294cb_24 x
example : tests check_18ed021294cb_24 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第三十条（节选）　市辖区、不设区的市的人民代表大会常务委员会可以在街道设立工作机构。
主体许可行为
-/
def check_18ed021294cb_30 : Rule := ⟨.may, none, some "市辖区、不设区的市的人民代表大会常务委员会", "在街道设立工作机构"⟩
theorem rule_18ed021294cb_30 (x : Request) :
    basis check_18ed021294cb_30 x = .allowed ↔ established check_18ed021294cb_30 x :=
  basis_iff check_18ed021294cb_30 x
example : tests check_18ed021294cb_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831be8c3376d6f
原文节选
第二十六条（节选）　当事人遭受家庭暴力或者面临家庭暴力现实危险的，可以依法向人民法院申请人身安全保护令。
条件许可行为
-/
def check_d3fa09ece13e_26 : Rule := ⟨.may, some "当事人遭受家庭暴力或者面临家庭暴力现实危险的", none, "依法向人民法院申请人身安全保护令"⟩
theorem rule_d3fa09ece13e_26 (x : Request) :
    basis check_d3fa09ece13e_26 x = .allowed ↔ established check_d3fa09ece13e_26 x :=
  basis_iff check_d3fa09ece13e_26 x
example : tests check_d3fa09ece13e_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831be8c3376d6f
原文节选
第二十八条（节选）　情况紧急的，可以向公安机关报案。
条件许可行为
-/
def check_d3fa09ece13e_28 : Rule := ⟨.may, some "情况紧急的", none, "向公安机关报案"⟩
theorem rule_d3fa09ece13e_28 (x : Request) :
    basis check_d3fa09ece13e_28 x = .allowed ↔ established check_d3fa09ece13e_28 x :=
  basis_iff check_d3fa09ece13e_28 x
example : tests check_d3fa09ece13e_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第二十三条（节选）　设区的市、县（市）人民政府可以要求占用耕地的单位将所占用耕地耕作层的土壤用于新开垦耕地、劣质地或者其他耕地的土壤改良；
主体许可行为
-/
def check_9f8569187095_23 : Rule := ⟨.may, none, some "设区的市、县（市）人民政府", "要求占用耕地的单位将所占用耕地耕作层的土壤用于新开垦耕地、劣质地或者其他耕地的土壤改良"⟩
theorem rule_9f8569187095_23 (x : Request) :
    basis check_9f8569187095_23 x = .allowed ↔ established check_9f8569187095_23 x :=
  basis_iff check_9f8569187095_23 x
example : tests check_9f8569187095_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第五十五条（节选）　进城落户的农村村民可以依法自愿有偿退出宅基地。
主体许可行为
-/
def check_9f8569187095_55 : Rule := ⟨.may, none, some "进城落户的农村村民", "依法自愿有偿退出宅基地"⟩
theorem rule_9f8569187095_55 (x : Request) :
    basis check_9f8569187095_55 x = .allowed ↔ established check_9f8569187095_55 x :=
  basis_iff check_9f8569187095_55 x
example : tests check_9f8569187095_55 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第三十一条（节选）　组织监督检查直接涉及职工切身利益的法律、法规、规章的贯彻执行情况时，可以吸收工会参加。
条件许可行为
-/
def check_62a0a78be093_31 : Rule := ⟨.may, some "组织监督检查直接涉及职工切身利益的法律、法规、规章的贯彻执行情况时", none, "吸收工会参加"⟩
theorem rule_62a0a78be093_31 (x : Request) :
    basis check_62a0a78be093_31 x = .allowed ↔ established check_62a0a78be093_31 x :=
  basis_iff check_62a0a78be093_31 x
example : tests check_62a0a78be093_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第三十七条（节选）　各级人民政府和企业、事业单位、机关可以每年给工会一定的经费补助。
主体许可行为
-/
def check_62a0a78be093_37 : Rule := ⟨.may, none, some "各级人民政府和企业、事业单位、机关", "每年给工会一定的经费补助"⟩
theorem rule_62a0a78be093_37 (x : Request) :
    basis check_62a0a78be093_37 x = .allowed ↔ established check_62a0a78be093_37 x :=
  basis_iff check_62a0a78be093_37 x
example : tests check_62a0a78be093_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第四十二条（节选）　工会对侵犯其合法权益的，可以直接向人民法院提起诉讼。
条件许可行为
-/
def check_62a0a78be093_42 : Rule := ⟨.may, some "工会对侵犯其合法权益的", none, "直接向人民法院提起诉讼"⟩
theorem rule_62a0a78be093_42 (x : Request) :
    basis check_62a0a78be093_42 x = .allowed ↔ established check_62a0a78be093_42 x :=
  basis_iff check_62a0a78be093_42 x
example : tests check_62a0a78be093_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文节选
第二十八条（节选）　公民、组织依法收藏文物的，可以要求文物行政部门对其收藏的文物提供鉴定、修复、保管等方面的咨询。
条件许可行为
-/
def check_13b2d9a92c3e_28 : Rule := ⟨.may, some "公民、组织依法收藏文物的", none, "要求文物行政部门对其收藏的文物提供鉴定、修复、保管等方面的咨询"⟩
theorem rule_13b2d9a92c3e_28 (x : Request) :
    basis check_13b2d9a92c3e_28 x = .allowed ↔ established check_13b2d9a92c3e_28 x :=
  basis_iff check_13b2d9a92c3e_28 x
example : tests check_13b2d9a92c3e_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文节选
第九条（节选）　社会团体、企业事业组织以及公民可以向省、设区的市人民政府标准化主管部门或者有关部门提出地方标准立项建议。
主体许可行为
-/
def check_bf4738d333a2_9 : Rule := ⟨.may, none, some "社会团体、企业事业组织以及公民", "向省、设区的市人民政府标准化主管部门或者有关部门提出地方标准立项建议"⟩
theorem rule_bf4738d333a2_9 (x : Request) :
    basis check_bf4738d333a2_9 x = .allowed ↔ established check_bf4738d333a2_9 x :=
  basis_iff check_bf4738d333a2_9 x
example : tests check_bf4738d333a2_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fc20126210
原文节选
第十八条（节选）　县级以上人民政府林业行政主管部门可以在其法定权限内依法委托林业管理事业单位实施行政处罚。
主体许可行为
-/
def check_772ad1cc7705_18 : Rule := ⟨.may, none, some "县级以上人民政府林业行政主管部门", "在其法定权限内依法委托林业管理事业单位实施行政处罚"⟩
theorem rule_772ad1cc7705_18 (x : Request) :
    basis check_772ad1cc7705_18 x = .allowed ↔ established check_772ad1cc7705_18 x :=
  basis_iff check_772ad1cc7705_18 x
example : tests check_772ad1cc7705_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第三十四条（节选）　县级以上地方人民政府渔业行政主管部门可以设置渔政监督管理机构或者配备渔政检查人员。
主体许可行为
-/
def check_8d566647e2ed_34 : Rule := ⟨.may, none, some "县级以上地方人民政府渔业行政主管部门", "设置渔政监督管理机构或者配备渔政检查人员"⟩
theorem rule_8d566647e2ed_34 (x : Request) :
    basis check_8d566647e2ed_34 x = .allowed ↔ established check_8d566647e2ed_34 x :=
  basis_iff check_8d566647e2ed_34 x
example : tests check_8d566647e2ed_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第十条（节选）　烟叶种植者或者烟叶收购站点对复核结果不服的，可以向县级以上地方质量技术监督部门申请核定。
条件许可行为
-/
def check_88171c16cdfe_10 : Rule := ⟨.may, some "烟叶种植者或者烟叶收购站点对复核结果不服的", none, "向县级以上地方质量技术监督部门申请核定"⟩
theorem rule_88171c16cdfe_10 (x : Request) :
    basis check_88171c16cdfe_10 x = .allowed ↔ established check_88171c16cdfe_10 x :=
  basis_iff check_88171c16cdfe_10 x
example : tests check_88171c16cdfe_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第五十四条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或直接向人民法院起诉。
条件许可行为
-/
def check_f641ea2e23fc_54 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或直接向人民法院起诉"⟩
theorem rule_f641ea2e23fc_54 (x : Request) :
    basis check_f641ea2e23fc_54 x = .allowed ↔ established check_f641ea2e23fc_54 x :=
  basis_iff check_f641ea2e23fc_54 x
example : tests check_f641ea2e23fc_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d583fe659d0
原文节选
第二条（节选）　乡镇（街道）、村（社区）以及学校、医疗机构等单位和其他组织可以按照规定建立红十字会基层组织。
主体许可行为
-/
def check_91d7f8d04b25_2 : Rule := ⟨.may, none, some "乡镇（街道）、村（社区）以及学校、医疗机构等单位和其他组织", "按照规定建立红十字会基层组织"⟩
theorem rule_91d7f8d04b25_2 (x : Request) :
    basis check_91d7f8d04b25_2 x = .allowed ↔ established check_91d7f8d04b25_2 x :=
  basis_iff check_91d7f8d04b25_2 x
example : tests check_91d7f8d04b25_2 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d583fe659d0
原文节选
第二十二条（节选）　任何组织或者个人有权对红十字领域的违法行为进行投诉、举报。
主体权利行使
-/
def check_91d7f8d04b25_22 : Rule := ⟨.right, none, some "任何组织或者个人", "对红十字领域的违法行为进行投诉、举报"⟩
theorem rule_91d7f8d04b25_22 (x : Request) :
    basis check_91d7f8d04b25_22 x = .entitled ↔ established check_91d7f8d04b25_22 x :=
  basis_iff check_91d7f8d04b25_22 x
example : tests check_91d7f8d04b25_22 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第二十八条（节选）　单位和个人有权向有关机关和组织举报。
主体权利行使
-/
def check_c7d8836680aa_28 : Rule := ⟨.right, none, some "单位和个人", "向有关机关和组织举报"⟩
theorem rule_c7d8836680aa_28 (x : Request) :
    basis check_c7d8836680aa_28 x = .entitled ↔ established check_c7d8836680aa_28 x :=
  basis_iff check_c7d8836680aa_28 x
example : tests check_c7d8836680aa_28 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第二十八条（节选）　公安机关交通管理部门可以通过高速公路的技术监控设施了解过往车辆的情况。
主体许可行为
-/
def check_aef7a980b8d3_28 : Rule := ⟨.may, none, some "公安机关交通管理部门", "通过高速公路的技术监控设施了解过往车辆的情况"⟩
theorem rule_aef7a980b8d3_28 (x : Request) :
    basis check_aef7a980b8d3_28 x = .allowed ↔ established check_aef7a980b8d3_28 x :=
  basis_iff check_aef7a980b8d3_28 x
example : tests check_aef7a980b8d3_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第三十一条（节选）　设置时，可以要求公安机关交通管理部门进行指导。
条件许可行为
-/
def check_aef7a980b8d3_31 : Rule := ⟨.may, some "设置时", none, "要求公安机关交通管理部门进行指导"⟩
theorem rule_aef7a980b8d3_31 (x : Request) :
    basis check_aef7a980b8d3_31 x = .allowed ↔ established check_aef7a980b8d3_31 x :=
  basis_iff check_aef7a980b8d3_31 x
example : tests check_aef7a980b8d3_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第三十三条（节选）　同方向有三条以上机动车道的，可以增设快速车道或者常速车道。
条件许可行为
-/
def check_aef7a980b8d3_33 : Rule := ⟨.may, some "同方向有三条以上机动车道的", none, "增设快速车道或者常速车道"⟩
theorem rule_aef7a980b8d3_33 (x : Request) :
    basis check_aef7a980b8d3_33 x = .allowed ↔ established check_aef7a980b8d3_33 x :=
  basis_iff check_aef7a980b8d3_33 x
example : tests check_aef7a980b8d3_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第八十三条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者提起诉讼；
条件许可行为
-/
def check_aef7a980b8d3_83 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者提起诉讼"⟩
theorem rule_aef7a980b8d3_83 (x : Request) :
    basis check_aef7a980b8d3_83 x = .allowed ↔ established check_aef7a980b8d3_83 x :=
  basis_iff check_aef7a980b8d3_83 x
example : tests check_aef7a980b8d3_83 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第三十八条（节选）　审计机关有权检查被审计单位运用计算机管理财政收支、财务收支的财务会计核算系统及其有关的其他业务管理系统。
主体权利行使
-/
def check_21f3867fc71d_38 : Rule := ⟨.right, none, some "审计机关", "检查被审计单位运用计算机管理财政收支、财务收支的财务会计核算系统及其有关的其他业务管理系统"⟩
theorem rule_21f3867fc71d_38 (x : Request) :
    basis check_21f3867fc71d_38 x = .entitled ↔ established check_21f3867fc71d_38 x :=
  basis_iff check_21f3867fc71d_38 x
example : tests check_21f3867fc71d_38 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第四十七条（节选）　被审计单位对审计机关作出的有关财务收支的审计决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_21f3867fc71d_47 : Rule := ⟨.may, some "被审计单位对审计机关作出的有关财务收支的审计决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_21f3867fc71d_47 (x : Request) :
    basis check_21f3867fc71d_47 x = .allowed ↔ established check_21f3867fc71d_47 x :=
  basis_iff check_21f3867fc71d_47 x
example : tests check_21f3867fc71d_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第二十六条（节选）　父母或者其他监护人履行家庭教育义务有困难的，可以申请幼儿园、学校、居民委员会、村民委员会等提供家庭教育指导和帮助。
条件许可行为
-/
def check_129b2d25c469_26 : Rule := ⟨.may, some "父母或者其他监护人履行家庭教育义务有困难的", none, "申请幼儿园、学校、居民委员会、村民委员会等提供家庭教育指导和帮助"⟩
theorem rule_129b2d25c469_26 (x : Request) :
    basis check_129b2d25c469_26 x = .allowed ↔ established check_129b2d25c469_26 x :=
  basis_iff check_129b2d25c469_26 x
example : tests check_129b2d25c469_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第十条（节选）　市辖区、乡（镇）以及大专院校等企业事业单位可以依照国家有关规定申请设立广播电视站。
主体许可行为
-/
def check_a6fb4b4326b4_10 : Rule := ⟨.may, none, some "市辖区、乡（镇）以及大专院校等企业事业单位", "依照国家有关规定申请设立广播电视站"⟩
theorem rule_a6fb4b4326b4_10 (x : Request) :
    basis check_a6fb4b4326b4_10 x = .allowed ↔ established check_a6fb4b4326b4_10 x :=
  basis_iff check_a6fb4b4326b4_10 x
example : tests check_a6fb4b4326b4_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第十九条（节选）　用户与有线广播电视网络运营单位因收视效果、服务质量等发生争议的，可以向当地广播电视行政部门或者消费者协会投诉。
条件许可行为
-/
def check_a6fb4b4326b4_19 : Rule := ⟨.may, some "用户与有线广播电视网络运营单位因收视效果、服务质量等发生争议的", none, "向当地广播电视行政部门或者消费者协会投诉"⟩
theorem rule_a6fb4b4326b4_19 (x : Request) :
    basis check_a6fb4b4326b4_19 x = .allowed ↔ established check_a6fb4b4326b4_19 x :=
  basis_iff check_a6fb4b4326b4_19 x
example : tests check_a6fb4b4326b4_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第十七条（节选）　应征公民为普通高等学校的全日制在校生、应届毕业生的，可以在入学前户籍所在地或者学校所在地应征。
条件许可行为
-/
def check_57076d6f3e8a_17 : Rule := ⟨.may, some "应征公民为普通高等学校的全日制在校生、应届毕业生的", none, "在入学前户籍所在地或者学校所在地应征"⟩
theorem rule_57076d6f3e8a_17 (x : Request) :
    basis check_57076d6f3e8a_17 x = .allowed ↔ established check_57076d6f3e8a_17 x :=
  basis_iff check_57076d6f3e8a_17 x
example : tests check_57076d6f3e8a_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第十一条（节选）　志愿服务组织可以依法采取社会团体、社会服务机构、基金会等组织形式。
主体许可行为
-/
def check_66b8747fe55b_11 : Rule := ⟨.may, none, some "志愿服务组织", "依法采取社会团体、社会服务机构、基金会等组织形式"⟩
theorem rule_66b8747fe55b_11 (x : Request) :
    basis check_66b8747fe55b_11 x = .allowed ↔ established check_66b8747fe55b_11 x :=
  basis_iff check_66b8747fe55b_11 x
example : tests check_66b8747fe55b_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第二十四条（节选）　符合条件的，可以按照规定享受创业担保贷款及贴息政策待遇。
条件许可行为
-/
def check_95cb8e645411_24 : Rule := ⟨.may, some "符合条件的", none, "按照规定享受创业担保贷款及贴息政策待遇"⟩
theorem rule_95cb8e645411_24 (x : Request) :
    basis check_95cb8e645411_24 x = .allowed ↔ established check_95cb8e645411_24 x :=
  basis_iff check_95cb8e645411_24 x
example : tests check_95cb8e645411_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807428dbf70a75
原文节选
第十八条（节选）　教育督导机构可以要求被督导单位组织自评。
主体许可行为
-/
def check_96c7bb66ac1e_18 : Rule := ⟨.may, none, some "教育督导机构", "要求被督导单位组织自评"⟩
theorem rule_96c7bb66ac1e_18 (x : Request) :
    basis check_96c7bb66ac1e_18 x = .allowed ↔ established check_96c7bb66ac1e_18 x :=
  basis_iff check_96c7bb66ac1e_18 x
example : tests check_96c7bb66ac1e_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第十八条（节选）　对于难以判明是否已成年的，营业性歌舞娱乐场所、设置电子游戏机的游艺娱乐场所的管理人员可以要求其出示有效证件。
条件许可行为
-/
def check_fe34fe33036a_18 : Rule := ⟨.may, some "对于难以判明是否已成年的", some "营业性歌舞娱乐场所、设置电子游戏机的游艺娱乐场所的管理人员", "要求其出示有效证件"⟩
theorem rule_fe34fe33036a_18 (x : Request) :
    basis check_fe34fe33036a_18 x = .allowed ↔ established check_fe34fe33036a_18 x :=
  basis_iff check_fe34fe33036a_18 x
example : tests check_fe34fe33036a_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文节选
第十五条（节选）　发现林权证错登、漏登或者遗失、损坏的，有关权利人可以到原林权登记机关申请更正或者补办。
条件许可行为
-/
def check_bad1e7055965_15 : Rule := ⟨.may, some "发现林权证错登、漏登或者遗失、损坏的", some "有关权利人", "到原林权登记机关申请更正或者补办"⟩
theorem rule_bad1e7055965_15 (x : Request) :
    basis check_bad1e7055965_15 x = .allowed ↔ established check_bad1e7055965_15 x :=
  basis_iff check_bad1e7055965_15 x
example : tests check_bad1e7055965_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文节选
第三十一条（节选）　发生林权争议的，当事人可以请求村民委员会、乡级人民政府等调解。
条件许可行为
-/
def check_bad1e7055965_31 : Rule := ⟨.may, some "发生林权争议的", some "当事人", "请求村民委员会、乡级人民政府等调解"⟩
theorem rule_bad1e7055965_31 (x : Request) :
    basis check_bad1e7055965_31 x = .allowed ↔ established check_bad1e7055965_31 x :=
  basis_iff check_bad1e7055965_31 x
example : tests check_bad1e7055965_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文节选
第四十一条（节选）　当事人对人民政府作出的林权争议处理决定不服的，可以依法申请行政复议或者提起诉讼。
条件许可行为
-/
def check_bad1e7055965_41 : Rule := ⟨.may, some "当事人对人民政府作出的林权争议处理决定不服的", none, "依法申请行政复议或者提起诉讼"⟩
theorem rule_bad1e7055965_41 (x : Request) :
    basis check_bad1e7055965_41 x = .allowed ↔ established check_bad1e7055965_41 x :=
  basis_iff check_bad1e7055965_41 x
example : tests check_bad1e7055965_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文节选
第八条（节选）　特殊情况的，可以略低于百分之三十。
条件许可行为
-/
def check_0c2e78fc951c_8 : Rule := ⟨.may, some "特殊情况的", none, "略低于百分之三十"⟩
theorem rule_0c2e78fc951c_8 (x : Request) :
    basis check_0c2e78fc951c_8 x = .allowed ↔ established check_0c2e78fc951c_8 x :=
  basis_iff check_0c2e78fc951c_8 x
example : tests check_0c2e78fc951c_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第八条（节选）　所有人、经营人不能及时打捞清除的，海事管理机构可以决定立即实施代履行。
条件许可行为
-/
def check_43af8a84b3e8_8 : Rule := ⟨.may, some "所有人、经营人不能及时打捞清除的", some "海事管理机构", "决定立即实施代履行"⟩
theorem rule_43af8a84b3e8_8 (x : Request) :
    basis check_43af8a84b3e8_8 x = .allowed ↔ established check_43af8a84b3e8_8 x :=
  basis_iff check_43af8a84b3e8_8 x
example : tests check_43af8a84b3e8_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文节选
第二十三条（节选）　法律援助机构可以根据不同申请事项确定提供法律咨询、代拟法律文书、代理、刑事辩护、值班律师法律帮助等形式的法律援助。
主体许可行为
-/
def check_fedb2f4f837a_23 : Rule := ⟨.may, none, some "法律援助机构", "根据不同申请事项确定提供法律咨询、代拟法律文书、代理、刑事辩护、值班律师法律帮助等形式的法律援助"⟩
theorem rule_fedb2f4f837a_23 (x : Request) :
    basis check_fedb2f4f837a_23 x = .allowed ↔ established check_fedb2f4f837a_23 x :=
  basis_iff check_fedb2f4f837a_23 x
example : tests check_fedb2f4f837a_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文节选
第五条（节选）　为满足地方自然条件等特殊技术要求的，可以制定测绘地理信息地方标准。
条件许可行为
-/
def check_90df118e1e40_5 : Rule := ⟨.may, some "为满足地方自然条件等特殊技术要求的", none, "制定测绘地理信息地方标准"⟩
theorem rule_90df118e1e40_5 (x : Request) :
    basis check_90df118e1e40_5 x = .allowed ↔ established check_90df118e1e40_5 x :=
  basis_iff check_90df118e1e40_5 x
example : tests check_90df118e1e40_5 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第八条（节选）　消费者在自主选择商品或者服务时，有权进行比较、鉴别和挑选。
条件权利行使
-/
def check_eb3019d1c5c5_8 : Rule := ⟨.right, some "消费者在自主选择商品或者服务时", none, "进行比较、鉴别和挑选"⟩
theorem rule_eb3019d1c5c5_8 (x : Request) :
    basis check_eb3019d1c5c5_8 x = .entitled ↔ established check_eb3019d1c5c5_8 x :=
  basis_iff check_eb3019d1c5c5_8 x
example : tests check_eb3019d1c5c5_8 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第十条（节选）　导致财产受到损害的，有权要求经营者依法对其造成的损失予以赔偿。
条件权利行使
-/
def check_eb3019d1c5c5_10 : Rule := ⟨.right, some "导致财产受到损害的", none, "要求经营者依法对其造成的损失予以赔偿"⟩
theorem rule_eb3019d1c5c5_10 (x : Request) :
    basis check_eb3019d1c5c5_10 x = .entitled ↔ established check_eb3019d1c5c5_10 x :=
  basis_iff check_eb3019d1c5c5_10 x
example : tests check_eb3019d1c5c5_10 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第四十六条（节选）　消费者权益保护委员会可以根据工作需要设立若干专家委员会。
主体许可行为
-/
def check_eb3019d1c5c5_46 : Rule := ⟨.may, none, some "消费者权益保护委员会", "根据工作需要设立若干专家委员会"⟩
theorem rule_eb3019d1c5c5_46 (x : Request) :
    basis check_eb3019d1c5c5_46 x = .allowed ↔ established check_eb3019d1c5c5_46 x :=
  basis_iff check_eb3019d1c5c5_46 x
example : tests check_eb3019d1c5c5_46 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第四十七条（节选）　消费者权益保护委员会发现经营行为侵害消费者合法权益的，可以约谈经营者。
条件许可行为
-/
def check_eb3019d1c5c5_47 : Rule := ⟨.may, some "消费者权益保护委员会发现经营行为侵害消费者合法权益的", none, "约谈经营者"⟩
theorem rule_eb3019d1c5c5_47 (x : Request) :
    basis check_eb3019d1c5c5_47 x = .allowed ↔ established check_eb3019d1c5c5_47 x :=
  basis_iff check_eb3019d1c5c5_47 x
example : tests check_eb3019d1c5c5_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第五十一条（节选）　市、县（区）消费者权益保护委员会可以向省消费者权益保护委员会提出提起诉讼的建议。
主体许可行为
-/
def check_eb3019d1c5c5_51 : Rule := ⟨.may, none, some "市、县（区）消费者权益保护委员会", "向省消费者权益保护委员会提出提起诉讼的建议"⟩
theorem rule_eb3019d1c5c5_51 (x : Request) :
    basis check_eb3019d1c5c5_51 x = .allowed ↔ established check_eb3019d1c5c5_51 x :=
  basis_iff check_eb3019d1c5c5_51 x
example : tests check_eb3019d1c5c5_51 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第五十八条（节选）　因商品或者服务质量发生争议需要进行检测、鉴定的，消费者与经营者可以约定检测、鉴定机构；
条件许可行为
-/
def check_eb3019d1c5c5_58 : Rule := ⟨.may, some "因商品或者服务质量发生争议需要进行检测、鉴定的", some "消费者与经营者", "约定检测、鉴定机构"⟩
theorem rule_eb3019d1c5c5_58 (x : Request) :
    basis check_eb3019d1c5c5_58 x = .allowed ↔ established check_eb3019d1c5c5_58 x :=
  basis_iff check_eb3019d1c5c5_58 x
example : tests check_eb3019d1c5c5_58 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第六十一条（节选）　火灾扑灭后，消防救援机构可以委托依法设立的价格鉴证机构、资产评估机构对火灾直接财产损失进行鉴定或者评估。
条件许可行为
-/
def check_797aea3f5e44_61 : Rule := ⟨.may, some "火灾扑灭后", some "消防救援机构", "委托依法设立的价格鉴证机构、资产评估机构对火灾直接财产损失进行鉴定或者评估"⟩
theorem rule_797aea3f5e44_61 (x : Request) :
    basis check_797aea3f5e44_61 x = .allowed ↔ established check_797aea3f5e44_61 x :=
  basis_iff check_797aea3f5e44_61 x
example : tests check_797aea3f5e44_61 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第二十一条（节选）　业主可以委托代理人参加业主大会会议。
主体许可行为
-/
def check_4e5abe519af4_21 : Rule := ⟨.may, none, some "业主", "委托代理人参加业主大会会议"⟩
theorem rule_4e5abe519af4_21 (x : Request) :
    basis check_4e5abe519af4_21 x = .allowed ↔ established check_4e5abe519af4_21 x :=
  basis_iff check_4e5abe519af4_21 x
example : tests check_4e5abe519af4_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第三十五条（节选）　业主大会、业主委员会作出的决定侵害业主合法权益的，受侵害的业主可以依法请求人民法院予以撤销。
条件许可行为
-/
def check_4e5abe519af4_35 : Rule := ⟨.may, some "业主大会、业主委员会作出的决定侵害业主合法权益的", some "受侵害的业主", "依法请求人民法院予以撤销"⟩
theorem rule_4e5abe519af4_35 (x : Request) :
    basis check_4e5abe519af4_35 x = .allowed ↔ established check_4e5abe519af4_35 x :=
  basis_iff check_4e5abe519af4_35 x
example : tests check_4e5abe519af4_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第七十三条（节选）　业主违反约定逾期不支付物业费的，物业服务企业可以催告其在合理期限内支付；
条件许可行为
-/
def check_4e5abe519af4_73 : Rule := ⟨.may, some "业主违反约定逾期不支付物业费的", some "物业服务企业", "催告其在合理期限内支付"⟩
theorem rule_4e5abe519af4_73 (x : Request) :
    basis check_4e5abe519af4_73 x = .allowed ↔ established check_4e5abe519af4_73 x :=
  basis_iff check_4e5abe519af4_73 x
example : tests check_4e5abe519af4_73 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第九十八条（节选）　省、设区的市住房城乡建设部门可以制定加装电梯指导性意见。
主体许可行为
-/
def check_4e5abe519af4_98 : Rule := ⟨.may, none, some "省、设区的市住房城乡建设部门", "制定加装电梯指导性意见"⟩
theorem rule_4e5abe519af4_98 (x : Request) :
    basis check_4e5abe519af4_98 x = .allowed ↔ established check_4e5abe519af4_98 x :=
  basis_iff check_4e5abe519af4_98 x
example : tests check_4e5abe519af4_98 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第二十六条（节选）　分类收集、运输、处理单位发现交付的生活垃圾不符合分类标准的，可以要求改正。
条件许可行为
-/
def check_10eb88f5813f_26 : Rule := ⟨.may, some "分类收集、运输、处理单位发现交付的生活垃圾不符合分类标准的", none, "要求改正"⟩
theorem rule_10eb88f5813f_26 (x : Request) :
    basis check_10eb88f5813f_26 x = .allowed ↔ established check_10eb88f5813f_26 x :=
  basis_iff check_10eb88f5813f_26 x
example : tests check_10eb88f5813f_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第二十六条（节选）　对不听劝阻的，可以向消防救援机构、公安派出所等举报。
条件许可行为
-/
def check_8b0b2a698710_26 : Rule := ⟨.may, some "对不听劝阻的", none, "向消防救援机构、公安派出所等举报"⟩
theorem rule_8b0b2a698710_26 (x : Request) :
    basis check_8b0b2a698710_26 x = .allowed ↔ established check_8b0b2a698710_26 x :=
  basis_iff check_8b0b2a698710_26 x
example : tests check_8b0b2a698710_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第二十九条（节选）　采矿许可证颁发机关有权注销其采矿许可证。
主体权利行使
-/
def check_a5e857bb1b65_29 : Rule := ⟨.right, none, some "采矿许可证颁发机关", "注销其采矿许可证"⟩
theorem rule_a5e857bb1b65_29 (x : Request) :
    basis check_a5e857bb1b65_29 x = .entitled ↔ established check_a5e857bb1b65_29 x :=
  basis_iff check_a5e857bb1b65_29 x
example : tests check_a5e857bb1b65_29 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第十八条（节选）　科普组织和科普工作者在科普活动中创造显著社会效益的，可以依照国家和省有关规定申报科学技术奖。
条件许可行为
-/
def check_253f3f6f4997_18 : Rule := ⟨.may, some "科普组织和科普工作者在科普活动中创造显著社会效益的", none, "依照国家和省有关规定申报科学技术奖"⟩
theorem rule_253f3f6f4997_18 (x : Request) :
    basis check_253f3f6f4997_18 x = .allowed ↔ established check_253f3f6f4997_18 x :=
  basis_iff check_253f3f6f4997_18 x
example : tests check_253f3f6f4997_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文节选
第八条（节选）　设区的市人民政府可以规定执行更高的绿色建筑标准等级。
主体许可行为
-/
def check_f0a440e9a47d_8 : Rule := ⟨.may, none, some "设区的市人民政府", "规定执行更高的绿色建筑标准等级"⟩
theorem rule_f0a440e9a47d_8 (x : Request) :
    basis check_f0a440e9a47d_8 x = .allowed ↔ established check_f0a440e9a47d_8 x :=
  basis_iff check_f0a440e9a47d_8 x
example : tests check_f0a440e9a47d_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安徽省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1f51a9621991
原文节选
第九条（节选）　国家机关、社会团体、企业事业组织、公民认为省以下人民政府或者其部门制定的规范性文件违法或者不适当的，可以向文件制定机关的上级人民政府或者本级人民政府书面提出审查的建议。
条件许可行为
-/
def check_8caffbd33df9_9 : Rule := ⟨.may, some "国家机关、社会团体、企业事业组织、公民认为省以下人民政府或者其部门制定的规范性文件违法或者不适当的", none, "向文件制定机关的上级人民政府或者本级人民政府书面提出审查的建议"⟩
theorem rule_8caffbd33df9_9 (x : Request) :
    basis check_8caffbd33df9_9 x = .allowed ↔ established check_8caffbd33df9_9 x :=
  basis_iff check_8caffbd33df9_9 x
example : tests check_8caffbd33df9_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
