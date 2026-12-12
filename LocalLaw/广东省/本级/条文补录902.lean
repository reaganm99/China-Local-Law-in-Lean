import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第三十四条（节选）　法律援助机构可以根据不同申请事项确定提供法律援助的形式。
主体许可行为
-/
def check_722b769ff7dd_34 : Rule := ⟨.may, none, some "法律援助机构", "根据不同申请事项确定提供法律援助的形式"⟩
theorem rule_722b769ff7dd_34 (x : Request) :
    basis check_722b769ff7dd_34 x = .allowed ↔ established check_722b769ff7dd_34 x :=
  basis_iff check_722b769ff7dd_34 x
example : tests check_722b769ff7dd_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第四十三条（节选）　受援人在接受法律援助过程中，有权向法律援助机构和法律援助人员了解法律援助事项办理情况。
条件权利行使
-/
def check_722b769ff7dd_43 : Rule := ⟨.right, some "受援人在接受法律援助过程中", none, "向法律援助机构和法律援助人员了解法律援助事项办理情况"⟩
theorem rule_722b769ff7dd_43 (x : Request) :
    basis check_722b769ff7dd_43 x = .entitled ↔ established check_722b769ff7dd_43 x :=
  basis_iff check_722b769ff7dd_43 x
example : tests check_722b769ff7dd_43 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第四十九条（节选）　法律援助人员办理法律援助事项需要翻译、专家服务的，可以申请法律援助机构协助解决。
条件许可行为
-/
def check_722b769ff7dd_49 : Rule := ⟨.may, some "法律援助人员办理法律援助事项需要翻译、专家服务的", none, "申请法律援助机构协助解决"⟩
theorem rule_722b769ff7dd_49 (x : Request) :
    basis check_722b769ff7dd_49 x = .allowed ↔ established check_722b769ff7dd_49 x :=
  basis_iff check_722b769ff7dd_49 x
example : tests check_722b769ff7dd_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第八条（节选）　县级以上人民政府可以根据需要决定聘用流动人口协管人员。
主体许可行为
-/
def check_a6d1dc385501_8 : Rule := ⟨.may, none, some "县级以上人民政府", "根据需要决定聘用流动人口协管人员"⟩
theorem rule_a6d1dc385501_8 (x : Request) :
    basis check_a6d1dc385501_8 x = .allowed ↔ established check_a6d1dc385501_8 x :=
  basis_iff check_a6d1dc385501_8 x
example : tests check_a6d1dc385501_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第二十五条（节选）　居住地人民政府可以根据实际制定居住凭证持有人享受便利的具体办法。
主体许可行为
-/
def check_a6d1dc385501_25 : Rule := ⟨.may, none, some "居住地人民政府", "根据实际制定居住凭证持有人享受便利的具体办法"⟩
theorem rule_a6d1dc385501_25 (x : Request) :
    basis check_a6d1dc385501_25 x = .allowed ↔ established check_a6d1dc385501_25 x :=
  basis_iff check_a6d1dc385501_25 x
example : tests check_a6d1dc385501_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第十八条（节选）　有关单位可以依照法律法规的规定使用城市管线测绘成果及相关的地下管线资料。
主体许可行为
-/
def check_ba3a17fc959b_18 : Rule := ⟨.may, none, some "有关单位", "依照法律法规的规定使用城市管线测绘成果及相关的地下管线资料"⟩
theorem rule_ba3a17fc959b_18 (x : Request) :
    basis check_ba3a17fc959b_18 x = .allowed ↔ established check_ba3a17fc959b_18 x :=
  basis_iff check_ba3a17fc959b_18 x
example : tests check_ba3a17fc959b_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第十四条（节选）　地级以上市人民政府可以根据实际情况,将一般湿地划为市重要湿地。
主体许可行为
-/
def check_282842e0aa2d_14 : Rule := ⟨.may, none, some "地级以上市人民政府", "根据实际情况,将一般湿地划为市重要湿地"⟩
theorem rule_282842e0aa2d_14 (x : Request) :
    basis check_282842e0aa2d_14 x = .allowed ↔ established check_282842e0aa2d_14 x :=
  basis_iff check_282842e0aa2d_14 x
example : tests check_282842e0aa2d_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第四十条（节选）　乡镇人民政府可以根据国家和省的规定在本行政区域内对破坏湿地的行为实施行政处罚。
主体许可行为
-/
def check_282842e0aa2d_40 : Rule := ⟨.may, none, some "乡镇人民政府", "根据国家和省的规定在本行政区域内对破坏湿地的行为实施行政处罚"⟩
theorem rule_282842e0aa2d_40 (x : Request) :
    basis check_282842e0aa2d_40 x = .allowed ↔ established check_282842e0aa2d_40 x :=
  basis_iff check_282842e0aa2d_40 x
example : tests check_282842e0aa2d_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第二十一条（节选）　业主可以委托他人参加业主大会会议。
主体许可行为
-/
def check_ed8512bba398_21 : Rule := ⟨.may, none, some "业主", "委托他人参加业主大会会议"⟩
theorem rule_ed8512bba398_21 (x : Request) :
    basis check_ed8512bba398_21 x = .allowed ↔ established check_ed8512bba398_21 x :=
  basis_iff check_ed8512bba398_21 x
example : tests check_ed8512bba398_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第二十四条（节选）　负责知识产权保护的主管部门在处理知识产权纠纷案件时，可以依法先行调解。
条件许可行为
-/
def check_8e1f04055e97_24 : Rule := ⟨.may, some "负责知识产权保护的主管部门在处理知识产权纠纷案件时", none, "依法先行调解"⟩
theorem rule_8e1f04055e97_24 (x : Request) :
    basis check_8e1f04055e97_24 x = .allowed ↔ established check_8e1f04055e97_24 x :=
  basis_iff check_8e1f04055e97_24 x
example : tests check_8e1f04055e97_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第三十三条（节选）　提前通知可能影响监督检查效果的，可以持监督检查通知书直接实施现场监督检查。
条件许可行为
-/
def check_1f31acfacfe0_33 : Rule := ⟨.may, some "提前通知可能影响监督检查效果的", none, "持监督检查通知书直接实施现场监督检查"⟩
theorem rule_1f31acfacfe0_33 (x : Request) :
    basis check_1f31acfacfe0_33 x = .allowed ↔ established check_1f31acfacfe0_33 x :=
  basis_iff check_1f31acfacfe0_33 x
example : tests check_1f31acfacfe0_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第五十条（节选）　任何组织和个人有权对违反社会保险基金相关法律、法规的行为进行举报、投诉。
主体权利行使
-/
def check_1f31acfacfe0_50 : Rule := ⟨.right, none, some "任何组织和个人", "对违反社会保险基金相关法律、法规的行为进行举报、投诉"⟩
theorem rule_1f31acfacfe0_50 (x : Request) :
    basis check_1f31acfacfe0_50 x = .entitled ↔ established check_1f31acfacfe0_50 x :=
  basis_iff check_1f31acfacfe0_50 x
example : tests check_1f31acfacfe0_50 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299c95acd5069
原文节选
第十二条（节选）　地级以上市人民政府人力资源社会保障部门可以委托合作金融机构开展社会保障卡相关业务经办及应用推广等工作。
主体许可行为
-/
def check_c0f52610da60_12 : Rule := ⟨.may, none, some "地级以上市人民政府人力资源社会保障部门", "委托合作金融机构开展社会保障卡相关业务经办及应用推广等工作"⟩
theorem rule_c0f52610da60_12 (x : Request) :
    basis check_c0f52610da60_12 x = .allowed ↔ established check_c0f52610da60_12 x :=
  basis_iff check_c0f52610da60_12 x
example : tests check_c0f52610da60_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第四十九条（节选）　信用主体认为公共信用信息的归集、公开、共享、查询、应用等相关活动中的行政行为侵犯其合法权益的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_f33edbcd2fa9_49 : Rule := ⟨.may, some "信用主体认为公共信用信息的归集、公开、共享、查询、应用等相关活动中的行政行为侵犯其合法权益的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_f33edbcd2fa9_49 (x : Request) :
    basis check_f33edbcd2fa9_49 x = .allowed ↔ established check_f33edbcd2fa9_49 x :=
  basis_iff check_f33edbcd2fa9_49 x
example : tests check_f33edbcd2fa9_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第三十条（节选）　社会保险部门有权对单位和被保险人参加社会养老保险、缴费及基本养老金发放等有关情况进行稽查。
主体权利行使
-/
def check_dbc68c29efae_30 : Rule := ⟨.right, none, some "社会保险部门", "对单位和被保险人参加社会养老保险、缴费及基本养老金发放等有关情况进行稽查"⟩
theorem rule_dbc68c29efae_30 (x : Request) :
    basis check_dbc68c29efae_30 x = .entitled ↔ established check_dbc68c29efae_30 x :=
  basis_iff check_dbc68c29efae_30 x
example : tests check_dbc68c29efae_30 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第三十六条（节选）　用人单位或者个人认为社会保险费征收机构的行为侵害自己合法权益的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_dbc68c29efae_36 : Rule := ⟨.may, some "用人单位或者个人认为社会保险费征收机构的行为侵害自己合法权益的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_dbc68c29efae_36 (x : Request) :
    basis check_dbc68c29efae_36 x = .allowed ↔ established check_dbc68c29efae_36 x :=
  basis_iff check_dbc68c29efae_36 x
example : tests check_dbc68c29efae_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第十四条（节选）　家庭成员申请有困难的，可以委托家庭任一成员的户籍所在地村民委员会、居民委员会代为提出申请。
条件许可行为
-/
def check_8df9b92c80c1_14 : Rule := ⟨.may, some "家庭成员申请有困难的", none, "委托家庭任一成员的户籍所在地村民委员会、居民委员会代为提出申请"⟩
theorem rule_8df9b92c80c1_14 (x : Request) :
    basis check_8df9b92c80c1_14 x = .allowed ↔ established check_8df9b92c80c1_14 x :=
  basis_iff check_8df9b92c80c1_14 x
example : tests check_8df9b92c80c1_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第十五条（节选）　共同生活的家庭成员分属不同户籍地的，可以向任一成员的户籍所在地乡镇人民政府、街道办事处提出申请。
条件许可行为
-/
def check_8df9b92c80c1_15 : Rule := ⟨.may, some "共同生活的家庭成员分属不同户籍地的", none, "向任一成员的户籍所在地乡镇人民政府、街道办事处提出申请"⟩
theorem rule_8df9b92c80c1_15 (x : Request) :
    basis check_8df9b92c80c1_15 x = .allowed ↔ established check_8df9b92c80c1_15 x :=
  basis_iff check_8df9b92c80c1_15 x
example : tests check_8df9b92c80c1_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第三十三条（节选）　各级人民政府可以采取政府购买、项目补贴或者奖励等方式鼓励和支持社会力量开展社会科学普及活动。
主体许可行为
-/
def check_c2e25f8bfe74_33 : Rule := ⟨.may, none, some "各级人民政府", "采取政府购买、项目补贴或者奖励等方式鼓励和支持社会力量开展社会科学普及活动"⟩
theorem rule_c2e25f8bfe74_33 (x : Request) :
    basis check_c2e25f8bfe74_33 x = .allowed ↔ established check_c2e25f8bfe74_33 x :=
  basis_iff check_c2e25f8bfe74_33 x
example : tests check_c2e25f8bfe74_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第五十六条（节选）　高等学校、科研机构以及其他科技组织可以根据发展需要聘用外籍科技人才。
主体许可行为
-/
def check_85cd4dd0c58e_56 : Rule := ⟨.may, none, some "高等学校、科研机构以及其他科技组织", "根据发展需要聘用外籍科技人才"⟩
theorem rule_85cd4dd0c58e_56 (x : Request) :
    basis check_85cd4dd0c58e_56 x = .allowed ↔ established check_85cd4dd0c58e_56 x :=
  basis_iff check_85cd4dd0c58e_56 x
example : tests check_85cd4dd0c58e_56 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第六十三条（节选）　符合条件的省、市新型研发机构可以按照国家规定享受企业研究开发费用税前加计扣除、高新技术企业所得税减免、科技创新进口税收减免等税收优惠政策。
主体许可行为
-/
def check_85cd4dd0c58e_63 : Rule := ⟨.may, none, some "符合条件的省、市新型研发机构", "按照国家规定享受企业研究开发费用税前加计扣除、高新技术企业所得税减免、科技创新进口税收减免等税收优惠政策"⟩
theorem rule_85cd4dd0c58e_63 (x : Request) :
    basis check_85cd4dd0c58e_63 x = .allowed ↔ established check_85cd4dd0c58e_63 x :=
  basis_iff check_85cd4dd0c58e_63 x
example : tests check_85cd4dd0c58e_63 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第六十九条（节选）　外商投资设立的企业、科研机构可以牵头或者参与本省的科技计划项目、申报科技奖。
主体许可行为
-/
def check_85cd4dd0c58e_69 : Rule := ⟨.may, none, some "外商投资设立的企业、科研机构", "牵头或者参与本省的科技计划项目、申报科技奖"⟩
theorem rule_85cd4dd0c58e_69 (x : Request) :
    basis check_85cd4dd0c58e_69 x = .allowed ↔ established check_85cd4dd0c58e_69 x :=
  basis_iff check_85cd4dd0c58e_69 x
example : tests check_85cd4dd0c58e_69 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第三十条（节选）　只有一家供应商的，可以直接确定其为供应商。
条件许可行为
-/
def check_200647ffa78f_30 : Rule := ⟨.may, some "只有一家供应商的", none, "直接确定其为供应商"⟩
theorem rule_200647ffa78f_30 (x : Request) :
    basis check_200647ffa78f_30 x = .allowed ↔ established check_200647ffa78f_30 x :=
  basis_iff check_200647ffa78f_30 x
example : tests check_200647ffa78f_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48ec3178034d
原文节选
第四十一条（节选）　县级以上人民政府粮食和储备主管部门可以在其法定权限内书面委托符合法定条件的组织实施监督检查、行政处罚。
主体许可行为
-/
def check_456221371312_41 : Rule := ⟨.may, none, some "县级以上人民政府粮食和储备主管部门", "在其法定权限内书面委托符合法定条件的组织实施监督检查、行政处罚"⟩
theorem rule_456221371312_41 (x : Request) :
    basis check_456221371312_41 x = .allowed ↔ established check_456221371312_41 x :=
  basis_iff check_456221371312_41 x
example : tests check_456221371312_41 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第二十三条（节选）　完成本科层次职业教育的，可以通过考试进入专业学位研究生学历教育。
条件许可行为
-/
def check_dcad5e46f835_23 : Rule := ⟨.may, some "完成本科层次职业教育的", none, "通过考试进入专业学位研究生学历教育"⟩
theorem rule_dcad5e46f835_23 (x : Request) :
    basis check_dcad5e46f835_23 x = .allowed ↔ established check_dcad5e46f835_23 x :=
  basis_iff check_dcad5e46f835_23 x
example : tests check_dcad5e46f835_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第二十六条（节选）　职业学校可以制定学分认定的具体实施办法。
主体许可行为
-/
def check_dcad5e46f835_26 : Rule := ⟨.may, none, some "职业学校", "制定学分认定的具体实施办法"⟩
theorem rule_dcad5e46f835_26 (x : Request) :
    basis check_dcad5e46f835_26 x = .allowed ↔ established check_dcad5e46f835_26 x :=
  basis_iff check_dcad5e46f835_26 x
example : tests check_dcad5e46f835_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第二十八条（节选）　经具有资质的职业资格考核机构、职业培训考核机构考核合格的，可以获得相应的职业资格证书、职业技能等级证书。
条件许可行为
-/
def check_dcad5e46f835_28 : Rule := ⟨.may, some "经具有资质的职业资格考核机构、职业培训考核机构考核合格的", none, "获得相应的职业资格证书、职业技能等级证书"⟩
theorem rule_dcad5e46f835_28 (x : Request) :
    basis check_dcad5e46f835_28 x = .allowed ↔ established check_dcad5e46f835_28 x :=
  basis_iff check_dcad5e46f835_28 x
example : tests check_dcad5e46f835_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第四十四条（节选）　县级以上人民政府可以依法通过政府购买服务等方式对社会力量举办的职业学校给予支持。
主体许可行为
-/
def check_dcad5e46f835_44 : Rule := ⟨.may, none, some "县级以上人民政府", "依法通过政府购买服务等方式对社会力量举办的职业学校给予支持"⟩
theorem rule_dcad5e46f835_44 (x : Request) :
    basis check_dcad5e46f835_44 x = .allowed ↔ established check_dcad5e46f835_44 x :=
  basis_iff check_dcad5e46f835_44 x
example : tests check_dcad5e46f835_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第二十七条（节选）　不设立董事会和监事会的，可以设执行董事和一至二名监事。
条件许可行为
-/
def check_6cddcc966663_27 : Rule := ⟨.may, some "不设立董事会和监事会的", none, "设执行董事和一至二名监事"⟩
theorem rule_6cddcc966663_27 (x : Request) :
    basis check_6cddcc966663_27 x = .allowed ↔ established check_6cddcc966663_27 x :=
  basis_iff check_6cddcc966663_27 x
example : tests check_6cddcc966663_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第三十八条（节选）　行业协会会员对行业协会实施行业规则或者其他决定有异议的，可以提请行业协会进行复核或者提请登记管理机关审查。
条件许可行为
-/
def check_1ed78d4841c5_38 : Rule := ⟨.may, some "行业协会会员对行业协会实施行业规则或者其他决定有异议的", none, "提请行业协会进行复核或者提请登记管理机关审查"⟩
theorem rule_1ed78d4841c5_38 (x : Request) :
    basis check_1ed78d4841c5_38 x = .allowed ↔ established check_1ed78d4841c5_38 x :=
  basis_iff check_1ed78d4841c5_38 x
example : tests check_1ed78d4841c5_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文节选
第三十五条（节选）　政府法制机构发现行政执法主体的执法行为违法或者不当等情况较严重的，可以对该行政执法主体的负责人进行约谈。
条件许可行为
-/
def check_c63a87e21e80_35 : Rule := ⟨.may, some "政府法制机构发现行政执法主体的执法行为违法或者不当等情况较严重的", none, "对该行政执法主体的负责人进行约谈"⟩
theorem rule_c63a87e21e80_35 (x : Request) :
    basis check_c63a87e21e80_35 x = .allowed ↔ established check_c63a87e21e80_35 x :=
  basis_iff check_c63a87e21e80_35 x
example : tests check_c63a87e21e80_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第五条（节选）　公民、法人和其他组织有权向监察机关、机构编制管理机关和其他行政机关举报和投诉行政许可违法行为。
主体权利行使
-/
def check_dcb392ab084b_5 : Rule := ⟨.right, none, some "公民、法人和其他组织", "向监察机关、机构编制管理机关和其他行政机关举报和投诉行政许可违法行为"⟩
theorem rule_dcb392ab084b_5 (x : Request) :
    basis check_dcb392ab084b_5 x = .entitled ↔ established check_dcb392ab084b_5 x :=
  basis_iff check_dcb392ab084b_5 x
example : tests check_dcb392ab084b_5 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第二十六条（节选）　行政许可的设定机关、实施机关和机构编制管理机关组织行政许可评价时，可以根据需要委托高等院校、科研机构、社会团体等第三方机构进行。
条件许可行为
-/
def check_dcb392ab084b_26 : Rule := ⟨.may, some "行政许可的设定机关、实施机关和机构编制管理机关组织行政许可评价时", none, "根据需要委托高等院校、科研机构、社会团体等第三方机构进行"⟩
theorem rule_dcb392ab084b_26 (x : Request) :
    basis check_dcb392ab084b_26 x = .allowed ↔ established check_dcb392ab084b_26 x :=
  basis_iff check_dcb392ab084b_26 x
example : tests check_dcb392ab084b_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第四十二条（节选）　其合法权益因行政机关违法实施行政许可受到损害的，有权依法要求赔偿。
条件权利行使
-/
def check_dcb392ab084b_42 : Rule := ⟨.right, some "其合法权益因行政机关违法实施行政许可受到损害的", none, "依法要求赔偿"⟩
theorem rule_dcb392ab084b_42 (x : Request) :
    basis check_dcb392ab084b_42 x = .entitled ↔ established check_dcb392ab084b_42 x :=
  basis_iff check_dcb392ab084b_42 x
example : tests check_dcb392ab084b_42 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第十二条（节选）　确有特殊原因逾期申请、举荐的，可以延期至三年。
条件许可行为
-/
def check_7bee37c14c0c_12 : Rule := ⟨.may, some "确有特殊原因逾期申请、举荐的", none, "延期至三年"⟩
theorem rule_7bee37c14c0c_12 (x : Request) :
    basis check_7bee37c14c0c_12 x = .allowed ↔ established check_7bee37c14c0c_12 x :=
  basis_iff check_7bee37c14c0c_12 x
example : tests check_7bee37c14c0c_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第八条（节选）　机动车所有人或者驾驶人可以自行选择购买、安装符合国家和省有关标准的卫星定位汽车行驶记录仪。
主体许可行为
-/
def check_9798e26ad56c_8 : Rule := ⟨.may, none, some "机动车所有人或者驾驶人", "自行选择购买、安装符合国家和省有关标准的卫星定位汽车行驶记录仪"⟩
theorem rule_9798e26ad56c_8 (x : Request) :
    basis check_9798e26ad56c_8 x = .allowed ↔ established check_9798e26ad56c_8 x :=
  basis_iff check_9798e26ad56c_8 x
example : tests check_9798e26ad56c_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第七十二条（节选）　地级以上市人民政府可以决定限制使用摩托车、残疾人机动轮椅车经营旅客运输。
主体许可行为
-/
def check_853061e5b1f4_72 : Rule := ⟨.may, none, some "地级以上市人民政府", "决定限制使用摩托车、残疾人机动轮椅车经营旅客运输"⟩
theorem rule_853061e5b1f4_72 (x : Request) :
    basis check_853061e5b1f4_72 x = .allowed ↔ established check_853061e5b1f4_72 x :=
  basis_iff check_853061e5b1f4_72 x
example : tests check_853061e5b1f4_72 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第三十五条（节选）　各级人民政府及其有关部门可以建立地震灾害救援志愿者队伍。
主体许可行为
-/
def check_eb38f7e91d65_35 : Rule := ⟨.may, none, some "各级人民政府及其有关部门", "建立地震灾害救援志愿者队伍"⟩
theorem rule_eb38f7e91d65_35 (x : Request) :
    basis check_eb38f7e91d65_35 x = .allowed ↔ established check_eb38f7e91d65_35 x :=
  basis_iff check_eb38f7e91d65_35 x
example : tests check_eb38f7e91d65_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第十四条（节选）　县级以上人民政府可以从本级非物质文化遗产代表性项目名录中向上一级文化主管部门推荐列入上一级非物质文化遗产代表性项目名录的项目。
主体许可行为
-/
def check_f545c813c3d9_14 : Rule := ⟨.may, none, some "县级以上人民政府", "从本级非物质文化遗产代表性项目名录中向上一级文化主管部门推荐列入上一级非物质文化遗产代表性项目名录的项目"⟩
theorem rule_f545c813c3d9_14 (x : Request) :
    basis check_f545c813c3d9_14 x = .allowed ↔ established check_f545c813c3d9_14 x :=
  basis_iff check_f545c813c3d9_14 x
example : tests check_f545c813c3d9_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第十七条（节选）　文化主管部门可以建立由具有较高学术水平和良好职业道德的专家组成的非物质文化遗产专家库。
主体许可行为
-/
def check_f545c813c3d9_17 : Rule := ⟨.may, none, some "文化主管部门", "建立由具有较高学术水平和良好职业道德的专家组成的非物质文化遗产专家库"⟩
theorem rule_f545c813c3d9_17 (x : Request) :
    basis check_f545c813c3d9_17 x = .allowed ↔ established check_f545c813c3d9_17 x :=
  basis_iff check_f545c813c3d9_17 x
example : tests check_f545c813c3d9_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省预算执行审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e49360239a
原文节选
第十条（节选）　审计机关有权对被审计单位管理财政收支、财务收支有关的计算机信息系统进行检查。
主体权利行使
-/
def check_25e18ebc5137_10 : Rule := ⟨.right, none, some "审计机关", "对被审计单位管理财政收支、财务收支有关的计算机信息系统进行检查"⟩
theorem rule_25e18ebc5137_10 (x : Request) :
    basis check_25e18ebc5137_10 x = .entitled ↔ established check_25e18ebc5137_10 x :=
  basis_iff check_25e18ebc5137_10 x
example : tests check_25e18ebc5137_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第六十三条（节选）　监护人尽到监护职责的，可以减轻其侵权责任。
条件许可行为
-/
def check_f20e1015ece9_63 : Rule := ⟨.may, some "监护人尽到监护职责的", none, "减轻其侵权责任"⟩
theorem rule_f20e1015ece9_63 (x : Request) :
    basis check_f20e1015ece9_63 x = .allowed ↔ established check_f20e1015ece9_63 x :=
  basis_iff check_f20e1015ece9_63 x
example : tests check_f20e1015ece9_63 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第四十一条（节选）　食品生产经营者可以采用电子台账方式建立食品安全追溯体系。
主体许可行为
-/
def check_963e732d8d37_41 : Rule := ⟨.may, none, some "食品生产经营者", "采用电子台账方式建立食品安全追溯体系"⟩
theorem rule_963e732d8d37_41 (x : Request) :
    basis check_963e732d8d37_41 x = .allowed ↔ established check_963e732d8d37_41 x :=
  basis_iff check_963e732d8d37_41 x
example : tests check_963e732d8d37_41 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第五十一条（节选）　省、地级以上市人民政府食品安全监督管理部门和其他有关部门可以组织下级监督管理部门在本行政区域内开展跨地区监督检查。
主体许可行为
-/
def check_963e732d8d37_51 : Rule := ⟨.may, none, some "省、地级以上市人民政府食品安全监督管理部门和其他有关部门", "组织下级监督管理部门在本行政区域内开展跨地区监督检查"⟩
theorem rule_963e732d8d37_51 (x : Request) :
    basis check_963e732d8d37_51 x = .allowed ↔ established check_963e732d8d37_51 x :=
  basis_iff check_963e732d8d37_51 x
example : tests check_963e732d8d37_51 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第五十六条（节选）　食品生产经营者因涉嫌食品安全违法行为被立案调查尚未结案的，食品安全监督管理部门可以暂停办理其与食品安全违法行为相关的行政许可申请事项。
条件许可行为
-/
def check_963e732d8d37_56 : Rule := ⟨.may, some "食品生产经营者因涉嫌食品安全违法行为被立案调查尚未结案的", some "食品安全监督管理部门", "暂停办理其与食品安全违法行为相关的行政许可申请事项"⟩
theorem rule_963e732d8d37_56 (x : Request) :
    basis check_963e732d8d37_56 x = .allowed ↔ established check_963e732d8d37_56 x :=
  basis_iff check_963e732d8d37_56 x
example : tests check_963e732d8d37_56 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第三十三条（节选）　本省常住户口的毕业生在毕业后一年内未能就业的，可以自愿参加其常住户口所在地的市、县人民政府或者人民团体组织的见习。
条件许可行为
-/
def check_ba9d2c273243_33 : Rule := ⟨.may, some "本省常住户口的毕业生在毕业后一年内未能就业的", none, "自愿参加其常住户口所在地的市、县人民政府或者人民团体组织的见习"⟩
theorem rule_ba9d2c273243_33 (x : Request) :
    basis check_ba9d2c273243_33 x = .allowed ↔ established check_ba9d2c273243_33 x :=
  basis_iff check_ba9d2c273243_33 x
example : tests check_ba9d2c273243_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第六十一条（节选）　实习学生、见习人员在实习、见习期间严重违反单位规章制度的，实习、见习单位可以终止其在本单位的实习、见习。
条件许可行为
-/
def check_ba9d2c273243_61 : Rule := ⟨.may, some "实习学生、见习人员在实习、见习期间严重违反单位规章制度的", some "实习、见习单位", "终止其在本单位的实习、见习"⟩
theorem rule_ba9d2c273243_61 (x : Request) :
    basis check_ba9d2c273243_61 x = .allowed ↔ established check_ba9d2c273243_61 x :=
  basis_iff check_ba9d2c273243_61 x
example : tests check_ba9d2c273243_61 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
