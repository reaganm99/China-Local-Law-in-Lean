import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《云南省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1e7971176
原文节选
第十四条（节选）　有条件的地区、单位可以按国家有关规定设立继续教育基金。
主体许可行为
-/
def check_8d91c83b2b61_14 : Rule := ⟨.may, none, some "有条件的地区、单位", "按国家有关规定设立继续教育基金"⟩
theorem rule_8d91c83b2b61_14 (x : Request) :
    basis check_8d91c83b2b61_14 x = .allowed ↔ established check_8d91c83b2b61_14 x :=
  basis_iff check_8d91c83b2b61_14 x
example : tests check_8d91c83b2b61_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第十条（节选）　个体工商户和私营企业有权决定自己的生产经营策略、生产计划、利润分配、产品销售、内部管理制度。
主体权利行使
-/
def check_0ba4a75d5e8c_10 : Rule := ⟨.right, none, some "个体工商户和私营企业", "决定自己的生产经营策略、生产计划、利润分配、产品销售、内部管理制度"⟩
theorem rule_0ba4a75d5e8c_10 (x : Request) :
    basis check_0ba4a75d5e8c_10 x = .entitled ↔ established check_0ba4a75d5e8c_10 x :=
  basis_iff check_0ba4a75d5e8c_10 x
example : tests check_0ba4a75d5e8c_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文节选
第二十六条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者向人民法院起诉。
条件许可行为
-/
def check_a038fca6cae9_26 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者向人民法院起诉"⟩
theorem rule_a038fca6cae9_26 (x : Request) :
    basis check_a038fca6cae9_26 x = .allowed ↔ established check_a038fca6cae9_26 x :=
  basis_iff check_a038fca6cae9_26 x
example : tests check_a038fca6cae9_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省人才市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b13b78ad3bae
原文节选
第二十五条（节选）　当事人对行政处罚不服的，可以依法申请复议或者提起诉讼。
条件许可行为
-/
def check_0f5246af47fb_25 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请复议或者提起诉讼"⟩
theorem rule_0f5246af47fb_25 (x : Request) :
    basis check_0f5246af47fb_25 x = .allowed ↔ established check_0f5246af47fb_25 x :=
  basis_iff check_0f5246af47fb_25 x
example : tests check_0f5246af47fb_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省人才资源开发促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cba59d0bf6
原文节选
第二十九条（节选）　不服仲裁裁决的，可以依法向有管辖权的人民法院提起诉讼。
条件许可行为
-/
def check_f96a3e24ac96_29 : Rule := ⟨.may, some "不服仲裁裁决的", none, "依法向有管辖权的人民法院提起诉讼"⟩
theorem rule_f96a3e24ac96_29 (x : Request) :
    basis check_f96a3e24ac96_29 x = .allowed ↔ established check_f96a3e24ac96_29 x :=
  basis_iff check_f96a3e24ac96_29 x
example : tests check_f96a3e24ac96_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第十五条（节选）　公民、法人或者其他组织可以向常务委员会提出立法建议。
主体许可行为
-/
def check_97c3cc85b930_15 : Rule := ⟨.may, none, some "公民、法人或者其他组织", "向常务委员会提出立法建议"⟩
theorem rule_97c3cc85b930_15 (x : Request) :
    basis check_97c3cc85b930_15 x = .allowed ↔ established check_97c3cc85b930_15 x :=
  basis_iff check_97c3cc85b930_15 x
example : tests check_97c3cc85b930_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第五十条（节选）　有关委员会可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_97c3cc85b930_50 : Rule := ⟨.may, none, some "有关委员会", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_97c3cc85b930_50 (x : Request) :
    basis check_97c3cc85b930_50 x = .allowed ↔ established check_97c3cc85b930_50 x :=
  basis_iff check_97c3cc85b930_50 x
example : tests check_97c3cc85b930_50 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第十一条（节选）　省人大常委会承担任免工作的机构在初审过程中，可以要求有关部门对拟任免人员的情况提供补充材料。
条件许可行为
-/
def check_07c036b9f43e_11 : Rule := ⟨.may, some "省人大常委会承担任免工作的机构在初审过程中", none, "要求有关部门对拟任免人员的情况提供补充材料"⟩
theorem rule_07c036b9f43e_11 (x : Request) :
    basis check_07c036b9f43e_11 x = .allowed ↔ established check_07c036b9f43e_11 x :=
  basis_iff check_07c036b9f43e_11 x
example : tests check_07c036b9f43e_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第二十七条（节选）　省人大常委会可以撤销由省人大常委会任命的地方国家机关工作人员的职务。
主体许可行为
-/
def check_07c036b9f43e_27 : Rule := ⟨.may, none, some "省人大常委会", "撤销由省人大常委会任命的地方国家机关工作人员的职务"⟩
theorem rule_07c036b9f43e_27 (x : Request) :
    basis check_07c036b9f43e_27 x = .allowed ↔ established check_07c036b9f43e_27 x :=
  basis_iff check_07c036b9f43e_27 x
example : tests check_07c036b9f43e_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ed7cb7e51
原文节选
第十三条（节选）　省人大代表可以持代表证就地进行视察。
主体许可行为
-/
def check_801d57c97d13_13 : Rule := ⟨.may, none, some "省人大代表", "持代表证就地进行视察"⟩
theorem rule_801d57c97d13_13 (x : Request) :
    basis check_801d57c97d13_13 x = .allowed ↔ established check_801d57c97d13_13 x :=
  basis_iff check_801d57c97d13_13 x
example : tests check_801d57c97d13_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284451d203c1
原文节选
第八条（节选）　经省人大常委会主任会议同意后，可以适当延期。
条件许可行为
-/
def check_0669701bbd59_8 : Rule := ⟨.may, some "经省人大常委会主任会议同意后", none, "适当延期"⟩
theorem rule_0669701bbd59_8 (x : Request) :
    basis check_0669701bbd59_8 x = .allowed ↔ established check_0669701bbd59_8 x :=
  basis_iff check_0669701bbd59_8 x
example : tests check_0669701bbd59_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第六条（节选）　有特殊需要时，可以临时召集会议。
条件许可行为
-/
def check_3160e2171dd0_6 : Rule := ⟨.may, some "有特殊需要时", none, "临时召集会议"⟩
theorem rule_3160e2171dd0_6 (x : Request) :
    basis check_3160e2171dd0_6 x = .allowed ↔ established check_3160e2171dd0_6 x :=
  basis_iff check_3160e2171dd0_6 x
example : tests check_3160e2171dd0_6 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第三十六条（节选）　省人民代表大会有关的专门委员会审议议案、常务委员会有关的工作委员会研究议案时，可以邀请提案人列席会议。
条件许可行为
-/
def check_b8a7c30951b7_36 : Rule := ⟨.may, some "省人民代表大会有关的专门委员会审议议案、常务委员会有关的工作委员会研究议案时", none, "邀请提案人列席会议"⟩
theorem rule_b8a7c30951b7_36 (x : Request) :
    basis check_b8a7c30951b7_36 x = .allowed ↔ established check_b8a7c30951b7_36 x :=
  basis_iff check_b8a7c30951b7_36 x
example : tests check_b8a7c30951b7_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第六十七条（节选）　调查委员会可以聘请有关专家参加调查工作。
主体许可行为
-/
def check_b8a7c30951b7_67 : Rule := ⟨.may, none, some "调查委员会", "聘请有关专家参加调查工作"⟩
theorem rule_b8a7c30951b7_67 (x : Request) :
    basis check_b8a7c30951b7_67 x = .allowed ↔ established check_b8a7c30951b7_67 x :=
  basis_iff check_b8a7c30951b7_67 x
example : tests check_b8a7c30951b7_67 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第五条（节选）　企业工会在履行维权职责遇到困难时，可以请上级工会代行企业工会维权职责。
条件许可行为
-/
def check_7f8c9d6542a0_5 : Rule := ⟨.may, some "企业工会在履行维权职责遇到困难时", none, "请上级工会代行企业工会维权职责"⟩
theorem rule_7f8c9d6542a0_5 (x : Request) :
    basis check_7f8c9d6542a0_5 x = .allowed ↔ established check_7f8c9d6542a0_5 x :=
  basis_iff check_7f8c9d6542a0_5 x
example : tests check_7f8c9d6542a0_5 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第十条（节选）　法定代表人因故不能担任的，可以书面委托其他协商代表担任。
条件许可行为
-/
def check_0cffaca70271_10 : Rule := ⟨.may, some "法定代表人因故不能担任的", none, "书面委托其他协商代表担任"⟩
theorem rule_0cffaca70271_10 (x : Request) :
    basis check_0cffaca70271_10 x = .allowed ↔ established check_0cffaca70271_10 x :=
  basis_iff check_0cffaca70271_10 x
example : tests check_0cffaca70271_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第二十四条（节选）　相关管理事项尚未制定法律、行政法规的，可以依法就该事项设定行政许可。
条件许可行为
-/
def check_dbcf27b4b922_24 : Rule := ⟨.may, some "相关管理事项尚未制定法律、行政法规的", none, "依法就该事项设定行政许可"⟩
theorem rule_dbcf27b4b922_24 (x : Request) :
    basis check_dbcf27b4b922_24 x = .allowed ↔ established check_dbcf27b4b922_24 x :=
  basis_iff check_dbcf27b4b922_24 x
example : tests check_dbcf27b4b922_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第二十条（节选）　有条件的县乡企业可以建立或者同其他单位联合建立技术开发机构。
主体许可行为
-/
def check_7a5747c9611a_20 : Rule := ⟨.may, none, some "有条件的县乡企业", "建立或者同其他单位联合建立技术开发机构"⟩
theorem rule_7a5747c9611a_20 (x : Request) :
    basis check_7a5747c9611a_20 x = .allowed ↔ established check_7a5747c9611a_20 x :=
  basis_iff check_7a5747c9611a_20 x
example : tests check_7a5747c9611a_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第十九条（节选）　非职务科技成果用于公益事业的，可以采取政府采购等方式进行推广。
条件许可行为
-/
def check_063ba18f75c9_19 : Rule := ⟨.may, some "非职务科技成果用于公益事业的", none, "采取政府采购等方式进行推广"⟩
theorem rule_063ba18f75c9_19 (x : Request) :
    basis check_063ba18f75c9_19 x = .allowed ↔ established check_063ba18f75c9_19 x :=
  basis_iff check_063ba18f75c9_19 x
example : tests check_063ba18f75c9_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第三十五条（节选）　研发机构、高等院校以股份或者出资比例等股权形式给予个人科技成果转化收益奖励的，可以依法进行股权确认。
条件许可行为
-/
def check_063ba18f75c9_35 : Rule := ⟨.may, some "研发机构、高等院校以股份或者出资比例等股权形式给予个人科技成果转化收益奖励的", none, "依法进行股权确认"⟩
theorem rule_063ba18f75c9_35 (x : Request) :
    basis check_063ba18f75c9_35 x = .allowed ↔ established check_063ba18f75c9_35 x :=
  basis_iff check_063ba18f75c9_35 x
example : tests check_063ba18f75c9_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第十六条（节选）　公共图书馆专业技术人员可以按照国家和省有关规定评定专业技术职称。
主体许可行为
-/
def check_3da02191aee0_16 : Rule := ⟨.may, none, some "公共图书馆专业技术人员", "按照国家和省有关规定评定专业技术职称"⟩
theorem rule_3da02191aee0_16 (x : Request) :
    basis check_3da02191aee0_16 x = .allowed ↔ established check_3da02191aee0_16 x :=
  basis_iff check_3da02191aee0_16 x
example : tests check_3da02191aee0_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文节选
第二十六条（节选）　公路路政管理机构可以采取固定站点检测、流动检测、动态检测技术监控等方式对货运车辆进行超限检测。
主体许可行为
-/
def check_cf49fd4f3a54_26 : Rule := ⟨.may, none, some "公路路政管理机构", "采取固定站点检测、流动检测、动态检测技术监控等方式对货运车辆进行超限检测"⟩
theorem rule_cf49fd4f3a54_26 (x : Request) :
    basis check_cf49fd4f3a54_26 x = .allowed ↔ established check_cf49fd4f3a54_26 x :=
  basis_iff check_cf49fd4f3a54_26 x
example : tests check_cf49fd4f3a54_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93c341820
原文节选
第二十五条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。
条件许可行为
-/
def check_e58606bd90ad_25 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_e58606bd90ad_25 (x : Request) :
    basis check_e58606bd90ad_25 x = .allowed ↔ established check_e58606bd90ad_25 x :=
  basis_iff check_e58606bd90ad_25 x
example : tests check_e58606bd90ad_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第三十一条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_98bcad48424e_31 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_98bcad48424e_31 (x : Request) :
    basis check_98bcad48424e_31 x = .allowed ↔ established check_98bcad48424e_31 x :=
  basis_iff check_98bcad48424e_31 x
example : tests check_98bcad48424e_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddd6471c98
原文节选
第六条（节选）　农业行政主管部门可以依法委托其所属的农业环境保护监测机构实施行政处罚。
主体许可行为
-/
def check_5daa6db1bd0f_6 : Rule := ⟨.may, none, some "农业行政主管部门", "依法委托其所属的农业环境保护监测机构实施行政处罚"⟩
theorem rule_5daa6db1bd0f_6 (x : Request) :
    basis check_5daa6db1bd0f_6 x = .allowed ↔ established check_5daa6db1bd0f_6 x :=
  basis_iff check_5daa6db1bd0f_6 x
example : tests check_5daa6db1bd0f_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddd6471c98
原文节选
第二十二条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者提起行政诉讼。
条件许可行为
-/
def check_5daa6db1bd0f_22 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者提起行政诉讼"⟩
theorem rule_5daa6db1bd0f_22 (x : Request) :
    basis check_5daa6db1bd0f_22 x = .allowed ↔ established check_5daa6db1bd0f_22 x :=
  basis_iff check_5daa6db1bd0f_22 x
example : tests check_5daa6db1bd0f_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文节选
第十二条（节选）　上级人力资源社会保障行政部门可以把自己管辖的监察事项委托下一级人力资源社会保障部门办理；
主体许可行为
-/
def check_3721f41a2614_12 : Rule := ⟨.may, none, some "上级人力资源社会保障行政部门", "把自己管辖的监察事项委托下一级人力资源社会保障部门办理"⟩
theorem rule_3721f41a2614_12 (x : Request) :
    basis check_3721f41a2614_12 x = .allowed ↔ established check_3721f41a2614_12 x :=
  basis_iff check_3721f41a2614_12 x
example : tests check_3721f41a2614_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第六十条（节选）　县乡人大代表可以分别向本级人大常委会和乡级人民代表大会书面提出辞职。
主体许可行为
-/
def check_dbd3652ddcc7_60 : Rule := ⟨.may, none, some "县乡人大代表", "分别向本级人大常委会和乡级人民代表大会书面提出辞职"⟩
theorem rule_dbd3652ddcc7_60 (x : Request) :
    basis check_dbd3652ddcc7_60 x = .allowed ↔ established check_dbd3652ddcc7_60 x :=
  basis_iff check_dbd3652ddcc7_60 x
example : tests check_dbd3652ddcc7_60 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019added802934f8
原文节选
第七条（节选）　人大街道工委主任因故不能召集会议的，可以委托副主任召集。
条件许可行为
-/
def check_e59ace26e153_7 : Rule := ⟨.may, some "人大街道工委主任因故不能召集会议的", none, "委托副主任召集"⟩
theorem rule_e59ace26e153_7 (x : Request) :
    basis check_e59ace26e153_7 x = .allowed ↔ established check_e59ace26e153_7 x :=
  basis_iff check_e59ace26e153_7 x
example : tests check_e59ace26e153_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第二十二条（节选）　代表可以通过代表工作机构或者直接向承办单位了解所提建议、批评和意见的办理情况。
主体许可行为
-/
def check_e934690c6559_22 : Rule := ⟨.may, none, some "代表", "通过代表工作机构或者直接向承办单位了解所提建议、批评和意见的办理情况"⟩
theorem rule_e934690c6559_22 (x : Request) :
    basis check_e934690c6559_22 x = .allowed ↔ established check_e934690c6559_22 x :=
  basis_iff check_e934690c6559_22 x
example : tests check_e934690c6559_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第三十二条（节选）　家庭暴力受害人因遭受家庭暴力导致人身安全受到威胁、处于无处居住等暂时生活困境的，可以向民政部门、乡镇人民政府、街道办事处或者临时庇护场所提出临时庇护请求。
条件许可行为
-/
def check_169c35ea7c19_32 : Rule := ⟨.may, some "家庭暴力受害人因遭受家庭暴力导致人身安全受到威胁、处于无处居住等暂时生活困境的", none, "向民政部门、乡镇人民政府、街道办事处或者临时庇护场所提出临时庇护请求"⟩
theorem rule_169c35ea7c19_32 (x : Request) :
    basis check_169c35ea7c19_32 x = .allowed ↔ established check_169c35ea7c19_32 x :=
  basis_iff check_169c35ea7c19_32 x
example : tests check_169c35ea7c19_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第十三条（节选）　发展规划编制机关可以自行编制或者委托具有相应资质的机构承担发展规划草案编制的具体工作。
主体许可行为
-/
def check_d41f376829e3_13 : Rule := ⟨.may, none, some "发展规划编制机关", "自行编制或者委托具有相应资质的机构承担发展规划草案编制的具体工作"⟩
theorem rule_d41f376829e3_13 (x : Request) :
    basis check_d41f376829e3_13 x = .allowed ↔ established check_d41f376829e3_13 x :=
  basis_iff check_d41f376829e3_13 x
example : tests check_d41f376829e3_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcebc4cf19ee
原文节选
第十九条（节选）　协商不一致的，可以报请口岸所在地县级人民政府或者上一级口岸主管部门协调处理。
条件许可行为
-/
def check_0d599cdc0152_19 : Rule := ⟨.may, some "协商不一致的", none, "报请口岸所在地县级人民政府或者上一级口岸主管部门协调处理"⟩
theorem rule_0d599cdc0152_19 (x : Request) :
    basis check_0d599cdc0152_19 x = .allowed ↔ established check_0d599cdc0152_19 x :=
  basis_iff check_0d599cdc0152_19 x
example : tests check_0d599cdc0152_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018561040eb27303
原文节选
第八条（节选）　公民、法人和其他组织有权对侵占或者危害古茶树及其生长环境的行为进行举报。
主体权利行使
-/
def check_7728ff36266a_8 : Rule := ⟨.right, none, some "公民、法人和其他组织", "对侵占或者危害古茶树及其生长环境的行为进行举报"⟩
theorem rule_7728ff36266a_8 (x : Request) :
    basis check_7728ff36266a_8 x = .entitled ↔ established check_7728ff36266a_8 x :=
  basis_iff check_7728ff36266a_8 x
example : tests check_7728ff36266a_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018561040eb27303
原文节选
第十六条（节选）　省级林业草原、农业农村主管部门可以根据需要建立种质资源库、种质资源保护区、种质资源保护地。
主体许可行为
-/
def check_7728ff36266a_16 : Rule := ⟨.may, none, some "省级林业草原、农业农村主管部门", "根据需要建立种质资源库、种质资源保护区、种质资源保护地"⟩
theorem rule_7728ff36266a_16 (x : Request) :
    basis check_7728ff36266a_16 x = .allowed ↔ established check_7728ff36266a_16 x :=
  basis_iff check_7728ff36266a_16 x
example : tests check_7728ff36266a_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第四十二条（节选）　县级以上人民代表大会常务委员会对规范性文件的主动审查工作结束后，备案审查工作机构可以通过备案审查信息平台向制定机关反馈审查结果。
条件许可行为
-/
def check_82e591382a37_42 : Rule := ⟨.may, some "县级以上人民代表大会常务委员会对规范性文件的主动审查工作结束后", some "备案审查工作机构", "通过备案审查信息平台向制定机关反馈审查结果"⟩
theorem rule_82e591382a37_42 (x : Request) :
    basis check_82e591382a37_42 x = .allowed ↔ established check_82e591382a37_42 x :=
  basis_iff check_82e591382a37_42 x
example : tests check_82e591382a37_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第五十八条（节选）　有关人民政府可以根据需要责令停止导致或者可能导致环境污染事故的作业。
主体许可行为
-/
def check_88f520676101_58 : Rule := ⟨.may, none, some "有关人民政府", "根据需要责令停止导致或者可能导致环境污染事故的作业"⟩
theorem rule_88f520676101_58 (x : Request) :
    basis check_88f520676101_58 x = .allowed ↔ established check_88f520676101_58 x :=
  basis_iff check_88f520676101_58 x
example : tests check_88f520676101_58 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第五十八条（节选）　污染土壤损害国家利益、社会公共利益的，有关机关和组织可以依法提起诉讼。
条件许可行为
-/
def check_ab2f3d2a2ddd_58 : Rule := ⟨.may, some "污染土壤损害国家利益、社会公共利益的", some "有关机关和组织", "依法提起诉讼"⟩
theorem rule_ab2f3d2a2ddd_58 (x : Request) :
    basis check_ab2f3d2a2ddd_58 x = .allowed ↔ established check_ab2f3d2a2ddd_58 x :=
  basis_iff check_ab2f3d2a2ddd_58 x
example : tests check_ab2f3d2a2ddd_58 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a91207a0b
原文节选
第二十三条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者提起诉讼。
条件许可行为
-/
def check_edc736bcaab6_23 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者提起诉讼"⟩
theorem rule_edc736bcaab6_23 (x : Request) :
    basis check_edc736bcaab6_23 x = .allowed ↔ established check_edc736bcaab6_23 x :=
  basis_iff check_edc736bcaab6_23 x
example : tests check_edc736bcaab6_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f684b9308f
原文节选
第十六条（节选）　任何单位和个人有权举报、控告破坏地质环境的违法行为。
主体权利行使
-/
def check_e38c14fe24de_16 : Rule := ⟨.right, none, some "任何单位和个人", "举报、控告破坏地质环境的违法行为"⟩
theorem rule_e38c14fe24de_16 (x : Request) :
    basis check_e38c14fe24de_16 x = .entitled ↔ established check_e38c14fe24de_16 x :=
  basis_iff check_e38c14fe24de_16 x
example : tests check_e38c14fe24de_16 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd1f261be4
原文节选
第四条（节选）　城市少数民族公民的合法权益受到侵犯时，有权向国家机关控告和申诉；
条件权利行使
-/
def check_68a1d5296313_4 : Rule := ⟨.right, some "城市少数民族公民的合法权益受到侵犯时", none, "向国家机关控告和申诉"⟩
theorem rule_68a1d5296313_4 (x : Request) :
    basis check_68a1d5296313_4 x = .entitled ↔ established check_68a1d5296313_4 x :=
  basis_iff check_68a1d5296313_4 x
example : tests check_68a1d5296313_4 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第四十条（节选）　外来投资企业有权决定参加、接受或者拒绝各类评比、表彰、捐赠、赞助等活动。
主体权利行使
-/
def check_29ddc9b31494_40 : Rule := ⟨.right, none, some "外来投资企业", "决定参加、接受或者拒绝各类评比、表彰、捐赠、赞助等活动"⟩
theorem rule_29ddc9b31494_40 (x : Request) :
    basis check_29ddc9b31494_40 x = .entitled ↔ established check_29ddc9b31494_40 x :=
  basis_iff check_29ddc9b31494_40 x
example : tests check_29ddc9b31494_40 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第四十二条（节选）　外来投资企业认为行政机关制定的规范性文件侵害其合法权益的，可以向制定机关的上级行政机关或者本级人民代表大会常务委员会反映。
条件许可行为
-/
def check_29ddc9b31494_42 : Rule := ⟨.may, some "外来投资企业认为行政机关制定的规范性文件侵害其合法权益的", none, "向制定机关的上级行政机关或者本级人民代表大会常务委员会反映"⟩
theorem rule_29ddc9b31494_42 (x : Request) :
    basis check_29ddc9b31494_42 x = .allowed ↔ established check_29ddc9b31494_42 x :=
  basis_iff check_29ddc9b31494_42 x
example : tests check_29ddc9b31494_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第八条（节选）　任何单位和个人发现危害学生、教职员工人身财产安全以及其他危害学校安全行为的，有权向公安机关、教育行政部门等投诉、举报。
条件权利行使
-/
def check_97b28c9ae061_8 : Rule := ⟨.right, some "任何单位和个人发现危害学生、教职员工人身财产安全以及其他危害学校安全行为的", none, "向公安机关、教育行政部门等投诉、举报"⟩
theorem rule_97b28c9ae061_8 (x : Request) :
    basis check_97b28c9ae061_8 x = .entitled ↔ established check_97b28c9ae061_8 x :=
  basis_iff check_97b28c9ae061_8 x
example : tests check_97b28c9ae061_8 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第三十条（节选）　确有需要的，可以兼任一个宗教活动场所的主要教职。
条件许可行为
-/
def check_e4e4c62831a2_30 : Rule := ⟨.may, some "确有需要的", none, "兼任一个宗教活动场所的主要教职"⟩
theorem rule_e4e4c62831a2_30 (x : Request) :
    basis check_e4e4c62831a2_30 x = .allowed ↔ established check_e4e4c62831a2_30 x :=
  basis_iff check_e4e4c62831a2_30 x
example : tests check_e4e4c62831a2_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285292031240
原文节选
第二十六条（节选）　当事人对处罚决定不服的，可以依法申请复议或者提起诉讼。
条件许可行为
-/
def check_18edefbcb7cf_26 : Rule := ⟨.may, some "当事人对处罚决定不服的", none, "依法申请复议或者提起诉讼"⟩
theorem rule_18edefbcb7cf_26 (x : Request) :
    basis check_18edefbcb7cf_26 x = .allowed ↔ established check_18edefbcb7cf_26 x :=
  basis_iff check_18edefbcb7cf_26 x
example : tests check_18edefbcb7cf_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第十四条（节选）　代表在审议议案和报告时，可以向本级有关国家机关提出询问。
条件许可行为
-/
def check_45c62a798ac7_14 : Rule := ⟨.may, some "代表在审议议案和报告时", none, "向本级有关国家机关提出询问"⟩
theorem rule_45c62a798ac7_14 (x : Request) :
    basis check_45c62a798ac7_14 x = .allowed ↔ established check_45c62a798ac7_14 x :=
  basis_iff check_45c62a798ac7_14 x
example : tests check_45c62a798ac7_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第十五条（节选）　代表有权依照法律规定的程序向本级人民代表大会提出属于本级人民代表大会职权范围内的议案。
主体权利行使
-/
def check_45c62a798ac7_15 : Rule := ⟨.right, none, some "代表", "依照法律规定的程序向本级人民代表大会提出属于本级人民代表大会职权范围内的议案"⟩
theorem rule_45c62a798ac7_15 (x : Request) :
    basis check_45c62a798ac7_15 x = .entitled ↔ established check_45c62a798ac7_15 x :=
  basis_iff check_45c62a798ac7_15 x
example : tests check_45c62a798ac7_15 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第十六条（节选）　代表有权依照法律规定的程序提出人选；
主体权利行使
-/
def check_45c62a798ac7_16 : Rule := ⟨.right, none, some "代表", "依照法律规定的程序提出人选"⟩
theorem rule_45c62a798ac7_16 (x : Request) :
    basis check_45c62a798ac7_16 x = .entitled ↔ established check_45c62a798ac7_16 x :=
  basis_iff check_45c62a798ac7_16 x
example : tests check_45c62a798ac7_16 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第十七条（节选）　县级以上的各级人民代表大会代表有权依照法律规定的程序提出对本级人民政府及其所属各部门、监察委员会、人民法院、人民检察院的质询案。
主体权利行使
-/
def check_45c62a798ac7_17 : Rule := ⟨.right, none, some "县级以上的各级人民代表大会代表", "依照法律规定的程序提出对本级人民政府及其所属各部门、监察委员会、人民法院、人民检察院的质询案"⟩
theorem rule_45c62a798ac7_17 (x : Request) :
    basis check_45c62a798ac7_17 x = .entitled ↔ established check_45c62a798ac7_17 x :=
  basis_iff check_45c62a798ac7_17 x
example : tests check_45c62a798ac7_17 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第十八条（节选）　乡、民族乡、镇的人民代表大会代表有权依照法律规定的程序提出对本级人民代表大会主席、副主席和人民政府领导人员的罢免案。
主体权利行使
-/
def check_45c62a798ac7_18 : Rule := ⟨.right, none, some "乡、民族乡、镇的人民代表大会代表", "依照法律规定的程序提出对本级人民代表大会主席、副主席和人民政府领导人员的罢免案"⟩
theorem rule_45c62a798ac7_18 (x : Request) :
    basis check_45c62a798ac7_18 x = .entitled ↔ established check_45c62a798ac7_18 x :=
  basis_iff check_45c62a798ac7_18 x
example : tests check_45c62a798ac7_18 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第二十条（节选）　代表有权向本级人民代表大会提出对各方面工作的建议、批评和意见。
主体权利行使
-/
def check_45c62a798ac7_20 : Rule := ⟨.right, none, some "代表", "向本级人民代表大会提出对各方面工作的建议、批评和意见"⟩
theorem rule_45c62a798ac7_20 (x : Request) :
    basis check_45c62a798ac7_20 x = .entitled ↔ established check_45c62a798ac7_20 x :=
  basis_iff check_45c62a798ac7_20 x
example : tests check_45c62a798ac7_20 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第二十八条（节选）　县、自治县、不设区的市、市辖区的人民代表大会代表可以列席原选区所在的乡、民族乡、镇的人民代表大会会议或者原选区所在的县、自治县、不设区的市、市辖区的人民代表大会常务委员会街道工作委员会有关会议。
主体许可行为
-/
def check_45c62a798ac7_28 : Rule := ⟨.may, none, some "县、自治县、不设区的市、市辖区的人民代表大会代表", "列席原选区所在的乡、民族乡、镇的人民代表大会会议或者原选区所在的县、自治县、不设区的市、市辖区的人民代表大会常务委员会街道工作委员会有关会议"⟩
theorem rule_45c62a798ac7_28 (x : Request) :
    basis check_45c62a798ac7_28 x = .allowed ↔ established check_45c62a798ac7_28 x :=
  basis_iff check_45c62a798ac7_28 x
example : tests check_45c62a798ac7_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第三十条（节选）　代表有权向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见。
主体权利行使
-/
def check_45c62a798ac7_30 : Rule := ⟨.right, none, some "代表", "向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见"⟩
theorem rule_45c62a798ac7_30 (x : Request) :
    basis check_45c62a798ac7_30 x = .entitled ↔ established check_45c62a798ac7_30 x :=
  basis_iff check_45c62a798ac7_30 x
example : tests check_45c62a798ac7_30 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第四十七条（节选）　选民或者选举单位有权依法罢免自己选出的代表。
主体权利行使
-/
def check_45c62a798ac7_47 : Rule := ⟨.right, none, some "选民或者选举单位", "依法罢免自己选出的代表"⟩
theorem rule_45c62a798ac7_47 (x : Request) :
    basis check_45c62a798ac7_47 x = .entitled ↔ established check_45c62a798ac7_47 x :=
  basis_iff check_45c62a798ac7_47 x
example : tests check_45c62a798ac7_47 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fb45a030d0
原文节选
第九条（节选）　农民技术人员经考核符合条件的，可以按照有关规定授予相应的技术职称。
条件许可行为
-/
def check_793b1d32662b_9 : Rule := ⟨.may, some "农民技术人员经考核符合条件的", none, "按照有关规定授予相应的技术职称"⟩
theorem rule_793b1d32662b_9 (x : Request) :
    basis check_793b1d32662b_9 x = .allowed ↔ established check_793b1d32662b_9 x :=
  basis_iff check_793b1d32662b_9 x
example : tests check_793b1d32662b_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fb45a030d0
原文节选
第十四条（节选）　农业技术推广机构、企业、事业单位、社会团体和个人可以以技术入股、技术转让、技术承包等方式参与农业开发经营；
主体许可行为
-/
def check_793b1d32662b_14 : Rule := ⟨.may, none, some "农业技术推广机构、企业、事业单位、社会团体和个人", "以技术入股、技术转让、技术承包等方式参与农业开发经营"⟩
theorem rule_793b1d32662b_14 (x : Request) :
    basis check_793b1d32662b_14 x = .allowed ↔ established check_793b1d32662b_14 x :=
  basis_iff check_793b1d32662b_14 x
example : tests check_793b1d32662b_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第十六条（节选）　常务委员会审议专项工作报告时，可以对专项工作情况组织评议。
条件许可行为
-/
def check_3bc990566fe4_16 : Rule := ⟨.may, some "常务委员会审议专项工作报告时", none, "对专项工作情况组织评议"⟩
theorem rule_3bc990566fe4_16 (x : Request) :
    basis check_3bc990566fe4_16 x = .allowed ↔ established check_3bc990566fe4_16 x :=
  basis_iff check_3bc990566fe4_16 x
example : tests check_3bc990566fe4_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第三十二条（节选）　有关委员会可以采取听取汇报、调查、抽查等形式对国民经济和社会发展计划的编制与执行情况、本级财政预算和部门预算的编制、执行与决算情况、国有资产管理和政府债务管理情况开展监督。
主体许可行为
-/
def check_3bc990566fe4_32 : Rule := ⟨.may, none, some "有关委员会", "采取听取汇报、调查、抽查等形式对国民经济和社会发展计划的编制与执行情况、本级财政预算和部门预算的编制、执行与决算情况、国有资产管理和政府债务管理情况开展监督"⟩
theorem rule_3bc990566fe4_32 (x : Request) :
    basis check_3bc990566fe4_32 x = .allowed ↔ established check_3bc990566fe4_32 x :=
  basis_iff check_3bc990566fe4_32 x
example : tests check_3bc990566fe4_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第三十四条（节选）　有关委员会可以对重点问题开展专题调查研究。
主体许可行为
-/
def check_3bc990566fe4_34 : Rule := ⟨.may, none, some "有关委员会", "对重点问题开展专题调查研究"⟩
theorem rule_3bc990566fe4_34 (x : Request) :
    basis check_3bc990566fe4_34 x = .allowed ↔ established check_3bc990566fe4_34 x :=
  basis_iff check_3bc990566fe4_34 x
example : tests check_3bc990566fe4_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第四十一条（节选）　省人民代表大会常务委员会可以委托州（市）人民代表大会常务委员会对有关法律、法规或者相关法律制度在本行政区域内的实施情况进行检查；
主体许可行为
-/
def check_3bc990566fe4_41 : Rule := ⟨.may, none, some "省人民代表大会常务委员会", "委托州（市）人民代表大会常务委员会对有关法律、法规或者相关法律制度在本行政区域内的实施情况进行检查"⟩
theorem rule_3bc990566fe4_41 (x : Request) :
    basis check_3bc990566fe4_41 x = .allowed ↔ established check_3bc990566fe4_41 x :=
  basis_iff check_3bc990566fe4_41 x
example : tests check_3bc990566fe4_41 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第五十七条（节选）　有关委员会可以对质询整改情况进行跟踪监督。
主体许可行为
-/
def check_3bc990566fe4_57 : Rule := ⟨.may, none, some "有关委员会", "对质询整改情况进行跟踪监督"⟩
theorem rule_3bc990566fe4_57 (x : Request) :
    basis check_3bc990566fe4_57 x = .allowed ↔ established check_3bc990566fe4_57 x :=
  basis_iff check_3bc990566fe4_57 x
example : tests check_3bc990566fe4_57 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第六十三条（节选）　常务委员会在本级人民代表大会闭会期间，可以决定撤销本级人民政府个别副省长、副州（市）长、副县（市、区）长的职务；
条件许可行为
-/
def check_3bc990566fe4_63 : Rule := ⟨.may, some "常务委员会在本级人民代表大会闭会期间", none, "决定撤销本级人民政府个别副省长、副州（市）长、副县（市、区）长的职务"⟩
theorem rule_3bc990566fe4_63 (x : Request) :
    basis check_3bc990566fe4_63 x = .allowed ↔ established check_3bc990566fe4_63 x :=
  basis_iff check_3bc990566fe4_63 x
example : tests check_3bc990566fe4_63 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第七十一条（节选）　常务委员会可以通过常务委员会公报、代表履职服务平台等方式向本级人大代表通报有关行使监督职权的情况；
主体许可行为
-/
def check_3bc990566fe4_71 : Rule := ⟨.may, none, some "常务委员会", "通过常务委员会公报、代表履职服务平台等方式向本级人大代表通报有关行使监督职权的情况"⟩
theorem rule_3bc990566fe4_71 (x : Request) :
    basis check_3bc990566fe4_71 x = .allowed ↔ established check_3bc990566fe4_71 x :=
  basis_iff check_3bc990566fe4_71 x
example : tests check_3bc990566fe4_71 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b2d285094159
原文节选
第十七条（节选）　居民委员会成员因正常原因离职时，可以按其实际工作年限享受一次性补助；
条件许可行为
-/
def check_ec663dc1983d_17 : Rule := ⟨.may, some "居民委员会成员因正常原因离职时", none, "按其实际工作年限享受一次性补助"⟩
theorem rule_ec663dc1983d_17 (x : Request) :
    basis check_ec663dc1983d_17 x = .allowed ↔ established check_ec663dc1983d_17 x :=
  basis_iff check_ec663dc1983d_17 x
example : tests check_ec663dc1983d_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第九条（节选）　职工不足250人的，可以配备专职或者兼职工会工作人员。
条件许可行为
-/
def check_422f3b11db0d_9 : Rule := ⟨.may, some "职工不足250人的", none, "配备专职或者兼职工会工作人员"⟩
theorem rule_422f3b11db0d_9 (x : Request) :
    basis check_422f3b11db0d_9 x = .allowed ↔ established check_422f3b11db0d_9 x :=
  basis_iff check_422f3b11db0d_9 x
example : tests check_422f3b11db0d_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国教师法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fa1717f1e
原文节选
第二十三条（节选）　各级人民政府可以建立教师奖励基金。
主体许可行为
-/
def check_de55a09ceed6_23 : Rule := ⟨.may, none, some "各级人民政府", "建立教师奖励基金"⟩
theorem rule_de55a09ceed6_23 (x : Request) :
    basis check_de55a09ceed6_23 x = .allowed ↔ established check_de55a09ceed6_23 x :=
  basis_iff check_de55a09ceed6_23 x
example : tests check_de55a09ceed6_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第二十四条（节选）　村民小组五分之一以上有选举权的村民认为小组长、副组长不称职的，可以提出撤换要求。
条件许可行为
-/
def check_338b9f9fd12f_24 : Rule := ⟨.may, some "村民小组五分之一以上有选举权的村民认为小组长、副组长不称职的", none, "提出撤换要求"⟩
theorem rule_338b9f9fd12f_24 (x : Request) :
    basis check_338b9f9fd12f_24 x = .allowed ↔ established check_338b9f9fd12f_24 x :=
  basis_iff check_338b9f9fd12f_24 x
example : tests check_338b9f9fd12f_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第二十五条（节选）　自然人、法人和非法人组织可以依法设立非营利性家庭教育服务机构。
主体许可行为
-/
def check_d0a85bb772f3_25 : Rule := ⟨.may, none, some "自然人、法人和非法人组织", "依法设立非营利性家庭教育服务机构"⟩
theorem rule_d0a85bb772f3_25 (x : Request) :
    basis check_d0a85bb772f3_25 x = .allowed ↔ established check_d0a85bb772f3_25 x :=
  basis_iff check_d0a85bb772f3_25 x
example : tests check_d0a85bb772f3_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省少数民族教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedc712eab
原文节选
第十七条（节选）　民族地区的国家机关、事业单位、人民团体、国有企业等在招考、招聘人员时，可以采取定向、定岗的方式录用、聘用本地区兼通双语的大中专毕业生。
条件许可行为
-/
def check_e0f5dbee46f3_17 : Rule := ⟨.may, some "民族地区的国家机关、事业单位、人民团体、国有企业等在招考、招聘人员时", none, "采取定向、定岗的方式录用、聘用本地区兼通双语的大中专毕业生"⟩
theorem rule_e0f5dbee46f3_17 (x : Request) :
    basis check_e0f5dbee46f3_17 x = .allowed ↔ established check_e0f5dbee46f3_17 x :=
  basis_iff check_e0f5dbee46f3_17 x
example : tests check_e0f5dbee46f3_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第八条（节选）　工会劳动法律监督委员会可以聘请劳动法律监督员承担具体监督工作。
主体许可行为
-/
def check_b1b055269ebd_8 : Rule := ⟨.may, none, some "工会劳动法律监督委员会", "聘请劳动法律监督员承担具体监督工作"⟩
theorem rule_b1b055269ebd_8 (x : Request) :
    basis check_b1b055269ebd_8 x = .allowed ↔ established check_b1b055269ebd_8 x :=
  basis_iff check_b1b055269ebd_8 x
example : tests check_b1b055269ebd_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第二十九条（节选）　当事人不愿通过协商、调解解决或者协商、调解不成的，可以向仲裁机构申请仲裁或者向人民法院起诉。
条件许可行为
-/
def check_5ef6de54a6c4_29 : Rule := ⟨.may, some "当事人不愿通过协商、调解解决或者协商、调解不成的", none, "向仲裁机构申请仲裁或者向人民法院起诉"⟩
theorem rule_5ef6de54a6c4_29 (x : Request) :
    basis check_5ef6de54a6c4_29 x = .allowed ↔ established check_5ef6de54a6c4_29 x :=
  basis_iff check_5ef6de54a6c4_29 x
example : tests check_5ef6de54a6c4_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第三十八条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者提起诉讼。
条件许可行为
-/
def check_5ef6de54a6c4_38 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者提起诉讼"⟩
theorem rule_5ef6de54a6c4_38 (x : Request) :
    basis check_5ef6de54a6c4_38 x = .allowed ↔ established check_5ef6de54a6c4_38 x :=
  basis_iff check_5ef6de54a6c4_38 x
example : tests check_5ef6de54a6c4_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第二十二条（节选）　属于小型建设工程范围的，可以适当合并；
条件许可行为
-/
def check_15849bb47fa9_22 : Rule := ⟨.may, some "属于小型建设工程范围的", none, "适当合并"⟩
theorem rule_15849bb47fa9_22 (x : Request) :
    basis check_15849bb47fa9_22 x = .allowed ↔ established check_15849bb47fa9_22 x :=
  basis_iff check_15849bb47fa9_22 x
example : tests check_15849bb47fa9_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第二十五条（节选）　甲、乙级建设工程勘察、设计单位有权编制标准设计。
主体权利行使
-/
def check_15849bb47fa9_25 : Rule := ⟨.right, none, some "甲、乙级建设工程勘察、设计单位", "编制标准设计"⟩
theorem rule_15849bb47fa9_25 (x : Request) :
    basis check_15849bb47fa9_25 x = .entitled ↔ established check_15849bb47fa9_25 x :=
  basis_iff check_15849bb47fa9_25 x
example : tests check_15849bb47fa9_25 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b884453973bd
原文节选
第二十一条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者提起诉讼。
条件许可行为
-/
def check_573adf6dec53_21 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者提起诉讼"⟩
theorem rule_573adf6dec53_21 (x : Request) :
    basis check_573adf6dec53_21 x = .allowed ↔ established check_573adf6dec53_21 x :=
  basis_iff check_573adf6dec53_21 x
example : tests check_573adf6dec53_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第十二条（节选）　建设工程质量监督机构可以委托具有相应资质的检测单位对建设工程质量进行检测。
主体许可行为
-/
def check_4b13c7f8c6f2_12 : Rule := ⟨.may, none, some "建设工程质量监督机构", "委托具有相应资质的检测单位对建设工程质量进行检测"⟩
theorem rule_4b13c7f8c6f2_12 (x : Request) :
    basis check_4b13c7f8c6f2_12 x = .allowed ↔ established check_4b13c7f8c6f2_12 x :=
  basis_iff check_4b13c7f8c6f2_12 x
example : tests check_4b13c7f8c6f2_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第三十二条（节选）　当事人对行政处罚不服的，可以依照《中华人民共和国行政诉讼法》和《行政复议条例》的规定申请复议或者提起诉讼。
条件许可行为
-/
def check_082ac1a05497_32 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依照《中华人民共和国行政诉讼法》和《行政复议条例》的规定申请复议或者提起诉讼"⟩
theorem rule_082ac1a05497_32 (x : Request) :
    basis check_082ac1a05497_32 x = .allowed ↔ established check_082ac1a05497_32 x :=
  basis_iff check_082ac1a05497_32 x
example : tests check_082ac1a05497_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第三十条（节选）　附有招标人不能接受的条件的，评标委员会可以否决该投标。
条件许可行为
-/
def check_9f542fa7761f_30 : Rule := ⟨.may, some "附有招标人不能接受的条件的", some "评标委员会", "否决该投标"⟩
theorem rule_9f542fa7761f_30 (x : Request) :
    basis check_9f542fa7761f_30 x = .allowed ↔ established check_9f542fa7761f_30 x :=
  basis_iff check_9f542fa7761f_30 x
example : tests check_9f542fa7761f_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f9fe8430b7
原文节选
第十五条（节选）　生产企业当年的研究开发费用符合国家有关规定的，可以在计算应纳税所得额时按规定扣除。
条件许可行为
-/
def check_8d5c6e2b6953_15 : Rule := ⟨.may, some "生产企业当年的研究开发费用符合国家有关规定的", none, "在计算应纳税所得额时按规定扣除"⟩
theorem rule_8d5c6e2b6953_15 (x : Request) :
    basis check_8d5c6e2b6953_15 x = .allowed ↔ established check_8d5c6e2b6953_15 x :=
  basis_iff check_8d5c6e2b6953_15 x
example : tests check_8d5c6e2b6953_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第四十九条（节选）　旅行社拒不赔偿或者无力赔偿的，旅游行政主管部门可以从该旅行社所缴存的旅游服务质量保证金中先行垫付。
条件许可行为
-/
def check_2b4b74dd4243_49 : Rule := ⟨.may, some "旅行社拒不赔偿或者无力赔偿的", some "旅游行政主管部门", "从该旅行社所缴存的旅游服务质量保证金中先行垫付"⟩
theorem rule_2b4b74dd4243_49 (x : Request) :
    basis check_2b4b74dd4243_49 x = .allowed ↔ established check_2b4b74dd4243_49 x :=
  basis_iff check_2b4b74dd4243_49 x
example : tests check_2b4b74dd4243_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第五十九条（节选）　当事人对城市管理行政执法部门的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_9374027db797_59 : Rule := ⟨.may, some "当事人对城市管理行政执法部门的具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_9374027db797_59 (x : Request) :
    basis check_9374027db797_59 x = .allowed ↔ established check_9374027db797_59 x :=
  basis_iff check_9374027db797_59 x
example : tests check_9374027db797_59 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第二十三条（节选）　本人不能填写的，可以委托公共代笔人或者正式候选人以外的选民代为填写。
条件许可行为
-/
def check_b17795a7fa49_23 : Rule := ⟨.may, some "本人不能填写的", none, "委托公共代笔人或者正式候选人以外的选民代为填写"⟩
theorem rule_b17795a7fa49_23 (x : Request) :
    basis check_b17795a7fa49_23 x = .allowed ↔ established check_b17795a7fa49_23 x :=
  basis_iff check_b17795a7fa49_23 x
example : tests check_b17795a7fa49_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文节选
第七条（节选）　州（市）、县（市、区）人民政府林业主管部门可以根据需要建立林木种质资源保护区或者林木种质资源保护地。
主体许可行为
-/
def check_b940776861cd_7 : Rule := ⟨.may, none, some "州（市）、县（市、区）人民政府林业主管部门", "根据需要建立林木种质资源保护区或者林木种质资源保护地"⟩
theorem rule_b940776861cd_7 (x : Request) :
    basis check_b940776861cd_7 x = .allowed ↔ established check_b940776861cd_7 x :=
  basis_iff check_b940776861cd_7 x
example : tests check_b940776861cd_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文节选
第二十四条（节选）　林木良种不能满足造林需要时，可以使用经省人民政府林业主管部门确定的优良采种林分或者优良单株生产的种子。
条件许可行为
-/
def check_b940776861cd_24 : Rule := ⟨.may, some "林木良种不能满足造林需要时", none, "使用经省人民政府林业主管部门确定的优良采种林分或者优良单株生产的种子"⟩
theorem rule_b940776861cd_24 (x : Request) :
    basis check_b940776861cd_24 x = .allowed ↔ established check_b940776861cd_24 x :=
  basis_iff check_b940776861cd_24 x
example : tests check_b940776861cd_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第十一条（节选）　单位和个人可以承包经营森林、林木、林地。
主体许可行为
-/
def check_92400f06f3dc_11 : Rule := ⟨.may, none, some "单位和个人", "承包经营森林、林木、林地"⟩
theorem rule_92400f06f3dc_11 (x : Request) :
    basis check_92400f06f3dc_11 x = .allowed ↔ established check_92400f06f3dc_11 x :=
  basis_iff check_92400f06f3dc_11 x
example : tests check_92400f06f3dc_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第三十五条（节选）　审批机关可以组织或者委托教育中介机构对民办学校的办学水平、教育质量进行评估认证。
主体许可行为
-/
def check_3235798723b2_35 : Rule := ⟨.may, none, some "审批机关", "组织或者委托教育中介机构对民办学校的办学水平、教育质量进行评估认证"⟩
theorem rule_3235798723b2_35 (x : Request) :
    basis check_3235798723b2_35 x = .allowed ↔ established check_3235798723b2_35 x :=
  basis_iff check_3235798723b2_35 x
example : tests check_3235798723b2_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第四十一条（节选）　有立法权的国家机关可以在法定权限内制定与民族工作相关的法规和规章。
主体许可行为
-/
def check_2591f34581ed_41 : Rule := ⟨.may, none, some "有立法权的国家机关", "在法定权限内制定与民族工作相关的法规和规章"⟩
theorem rule_2591f34581ed_41 (x : Request) :
    basis check_2591f34581ed_41 x = .allowed ↔ established check_2591f34581ed_41 x :=
  basis_iff check_2591f34581ed_41 x
example : tests check_2591f34581ed_41 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第八条（节选）　任何单位和个人有权对危害机场安全、妨碍机场保护的行为予以劝阻、举报。
主体权利行使
-/
def check_bbc689f75d0d_8 : Rule := ⟨.right, none, some "任何单位和个人", "对危害机场安全、妨碍机场保护的行为予以劝阻、举报"⟩
theorem rule_bbc689f75d0d_8 (x : Request) :
    basis check_bbc689f75d0d_8 x = .entitled ↔ established check_bbc689f75d0d_8 x :=
  basis_iff check_bbc689f75d0d_8 x
example : tests check_bbc689f75d0d_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第四十二条（节选）　对违反建设施工管理规定、影响飞行安全的，机场管理机构有权予以制止。
条件权利行使
-/
def check_bbc689f75d0d_42 : Rule := ⟨.right, some "对违反建设施工管理规定、影响飞行安全的", some "机场管理机构", "予以制止"⟩
theorem rule_bbc689f75d0d_42 (x : Request) :
    basis check_bbc689f75d0d_42 x = .entitled ↔ established check_bbc689f75d0d_42 x :=
  basis_iff check_bbc689f75d0d_42 x
example : tests check_bbc689f75d0d_42 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文节选
第三十三条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_c062fce615cc_33 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_c062fce615cc_33 (x : Request) :
    basis check_c062fce615cc_33 x = .allowed ↔ established check_c062fce615cc_33 x :=
  basis_iff check_c062fce615cc_33 x
example : tests check_c062fce615cc_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文节选
第十六条（节选）　水行政主管部门审查水土保持方案时，可以组织专家进行技术评审。
条件许可行为
-/
def check_abd02babb14d_16 : Rule := ⟨.may, some "水行政主管部门审查水土保持方案时", none, "组织专家进行技术评审"⟩
theorem rule_abd02babb14d_16 (x : Request) :
    basis check_abd02babb14d_16 x = .allowed ↔ established check_abd02babb14d_16 x :=
  basis_iff check_abd02babb14d_16 x
example : tests check_abd02babb14d_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文节选
第十七条（节选）　信访事项符合条件的，可以申请法律援助。
条件许可行为
-/
def check_88ed7bdd31cf_17 : Rule := ⟨.may, some "信访事项符合条件的", none, "申请法律援助"⟩
theorem rule_88ed7bdd31cf_17 (x : Request) :
    basis check_88ed7bdd31cf_17 x = .allowed ↔ established check_88ed7bdd31cf_17 x :=
  basis_iff check_88ed7bdd31cf_17 x
example : tests check_88ed7bdd31cf_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文节选
第二十五条（节选）　因法律援助事项案情重大或者跨行政区域的，法律援助机构可以请求上级司法行政部门的法律援助机构指定办理或者直接办理。
条件许可行为
-/
def check_88ed7bdd31cf_25 : Rule := ⟨.may, some "因法律援助事项案情重大或者跨行政区域的", some "法律援助机构", "请求上级司法行政部门的法律援助机构指定办理或者直接办理"⟩
theorem rule_88ed7bdd31cf_25 (x : Request) :
    basis check_88ed7bdd31cf_25 x = .allowed ↔ established check_88ed7bdd31cf_25 x :=
  basis_iff check_88ed7bdd31cf_25 x
example : tests check_88ed7bdd31cf_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第五十五条（节选）　县、镇人民政府可以通过购买公共服务、设置环保公益岗位等形式加强泸沽湖保护工作。
主体许可行为
-/
def check_73344a18beca_55 : Rule := ⟨.may, none, some "县、镇人民政府", "通过购买公共服务、设置环保公益岗位等形式加强泸沽湖保护工作"⟩
theorem rule_73344a18beca_55 (x : Request) :
    basis check_73344a18beca_55 x = .allowed ↔ established check_73344a18beca_55 x :=
  basis_iff check_73344a18beca_55 x
example : tests check_73344a18beca_55 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
原文节选
第八条（节选）　公安机关可以委托流动人口服务机构为流动人口办理居住登记和发放居住证。
主体许可行为
-/
def check_9b5ad3b45515_8 : Rule := ⟨.may, none, some "公安机关", "委托流动人口服务机构为流动人口办理居住登记和发放居住证"⟩
theorem rule_9b5ad3b45515_8 (x : Request) :
    basis check_9b5ad3b45515_8 x = .allowed ↔ established check_9b5ad3b45515_8 x :=
  basis_iff check_9b5ad3b45515_8 x
example : tests check_9b5ad3b45515_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第十条（节选）　消费者协会发现商品或者服务存在严重缺陷的，可以向有关行政部门提出相应的建议。
条件许可行为
-/
def check_213c6e873c81_10 : Rule := ⟨.may, some "消费者协会发现商品或者服务存在严重缺陷的", none, "向有关行政部门提出相应的建议"⟩
theorem rule_213c6e873c81_10 (x : Request) :
    basis check_213c6e873c81_10 x = .allowed ↔ established check_213c6e873c81_10 x :=
  basis_iff check_213c6e873c81_10 x
example : tests check_213c6e873c81_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第三十一条（节选）　业主委员会有权选择物业管理经营者。
主体权利行使
-/
def check_213c6e873c81_31 : Rule := ⟨.right, none, some "业主委员会", "选择物业管理经营者"⟩
theorem rule_213c6e873c81_31 (x : Request) :
    basis check_213c6e873c81_31 x = .entitled ↔ established check_213c6e873c81_31 x :=
  basis_iff check_213c6e873c81_31 x
example : tests check_213c6e873c81_31 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文节选
第二十五条（节选）　受赠单位可以对捐赠者给予奖励。
主体许可行为
-/
def check_f3783eef4937_25 : Rule := ⟨.may, none, some "受赠单位", "对捐赠者给予奖励"⟩
theorem rule_f3783eef4937_25 (x : Request) :
    basis check_f3783eef4937_25 x = .allowed ↔ established check_f3783eef4937_25 x :=
  basis_iff check_f3783eef4937_25 x
example : tests check_f3783eef4937_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第四十四条（节选）　任何单位和个人有权对城市管理综合行政执法部门、相关部门及其执法人员不严格执法以及违法违纪行为进行投诉和举报。
主体权利行使
-/
def check_b9e686adc1df_44 : Rule := ⟨.right, none, some "任何单位和个人", "对城市管理综合行政执法部门、相关部门及其执法人员不严格执法以及违法违纪行为进行投诉和举报"⟩
theorem rule_b9e686adc1df_44 (x : Request) :
    basis check_b9e686adc1df_44 x = .entitled ↔ established check_b9e686adc1df_44 x :=
  basis_iff check_b9e686adc1df_44 x
example : tests check_b9e686adc1df_44 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第四十条（节选）　排放污染物的企业事业单位和其他生产经营者可以委托具有相应能力的第三方机构运营其污染治理设施或者实施污染治理。
主体许可行为
-/
def check_7c44ac69deaa_40 : Rule := ⟨.may, none, some "排放污染物的企业事业单位和其他生产经营者", "委托具有相应能力的第三方机构运营其污染治理设施或者实施污染治理"⟩
theorem rule_7c44ac69deaa_40 (x : Request) :
    basis check_7c44ac69deaa_40 x = .allowed ↔ established check_7c44ac69deaa_40 x :=
  basis_iff check_7c44ac69deaa_40 x
example : tests check_7c44ac69deaa_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第六十七条（节选）　公民、法人和其他组织有权举报污染环境和破坏生态的行为。
主体权利行使
-/
def check_7c44ac69deaa_67 : Rule := ⟨.right, none, some "公民、法人和其他组织", "举报污染环境和破坏生态的行为"⟩
theorem rule_7c44ac69deaa_67 (x : Request) :
    basis check_7c44ac69deaa_67 x = .entitled ↔ established check_7c44ac69deaa_67 x :=
  basis_iff check_7c44ac69deaa_67 x
example : tests check_7c44ac69deaa_67 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第三十一条（节选）　拒不整改的，可以报请相关部门处理。
条件许可行为
-/
def check_b5cedd6ce132_31 : Rule := ⟨.may, some "拒不整改的", none, "报请相关部门处理"⟩
theorem rule_b5cedd6ce132_31 (x : Request) :
    basis check_b5cedd6ce132_31 x = .allowed ↔ established check_b5cedd6ce132_31 x :=
  basis_iff check_b5cedd6ce132_31 x
example : tests check_b5cedd6ce132_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第六十条（节选）　永胜县、有关乡（镇）人民政府可以通过购买公共服务、设置环保公益岗位等形式加强程海生态环境保护工作。
主体许可行为
-/
def check_aa0082819e1f_60 : Rule := ⟨.may, none, some "永胜县、有关乡（镇）人民政府", "通过购买公共服务、设置环保公益岗位等形式加强程海生态环境保护工作"⟩
theorem rule_aa0082819e1f_60 (x : Request) :
    basis check_aa0082819e1f_60 x = .allowed ↔ established check_aa0082819e1f_60 x :=
  basis_iff check_aa0082819e1f_60 x
example : tests check_aa0082819e1f_60 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第二十条（节选）　农村集体经济组织可以安排一定比例的集体经济收入用于老龄事业；
主体许可行为
-/
def check_7f478852bd49_20 : Rule := ⟨.may, none, some "农村集体经济组织", "安排一定比例的集体经济收入用于老龄事业"⟩
theorem rule_7f478852bd49_20 (x : Request) :
    basis check_7f478852bd49_20 x = .allowed ↔ established check_7f478852bd49_20 x :=
  basis_iff check_7f478852bd49_20 x
example : tests check_7f478852bd49_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e40a542314
原文节选
第七条（节选）　其他劳动者可以自愿申请参加职业技能鉴定。
主体许可行为
-/
def check_e4a7f96d9fec_7 : Rule := ⟨.may, none, some "其他劳动者", "自愿申请参加职业技能鉴定"⟩
theorem rule_e4a7f96d9fec_7 (x : Request) :
    basis check_e4a7f96d9fec_7 x = .allowed ↔ established check_e4a7f96d9fec_7 x :=
  basis_iff check_e4a7f96d9fec_7 x
example : tests check_e4a7f96d9fec_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e40a542314
原文节选
第十四条（节选）　甲类职业技能鉴定机构可以鉴定初级、中级、高级职业资格和技师、高级技师；
主体许可行为
-/
def check_e4a7f96d9fec_14 : Rule := ⟨.may, none, some "甲类职业技能鉴定机构", "鉴定初级、中级、高级职业资格和技师、高级技师"⟩
theorem rule_e4a7f96d9fec_14 (x : Request) :
    basis check_e4a7f96d9fec_14 x = .allowed ↔ established check_e4a7f96d9fec_14 x :=
  basis_iff check_e4a7f96d9fec_14 x
example : tests check_e4a7f96d9fec_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e9dfe7e18
原文节选
第十七条（节选）　有条件的学校可以开办民族职业班。
主体许可行为
-/
def check_89cfef37425b_17 : Rule := ⟨.may, none, some "有条件的学校", "开办民族职业班"⟩
theorem rule_89cfef37425b_17 (x : Request) :
    basis check_89cfef37425b_17 x = .allowed ↔ established check_89cfef37425b_17 x :=
  basis_iff check_89cfef37425b_17 x
example : tests check_89cfef37425b_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第二十二条（节选）　职工有权对本单位安全生产工作中存在的问题提出批评、检举、控告；
主体权利行使
-/
def check_64f566872831_22 : Rule := ⟨.right, none, some "职工", "对本单位安全生产工作中存在的问题提出批评、检举、控告"⟩
theorem rule_64f566872831_22 (x : Request) :
    basis check_64f566872831_22 x = .entitled ↔ established check_64f566872831_22 x :=
  basis_iff check_64f566872831_22 x
example : tests check_64f566872831_22 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第三十八条（节选）　职工认为人民政府及其所属部门的具体行政行为侵犯其劳动权益的，可以依法申请行政复议或者向人民法院提起行政诉讼。
条件许可行为
-/
def check_64f566872831_38 : Rule := ⟨.may, some "职工认为人民政府及其所属部门的具体行政行为侵犯其劳动权益的", none, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_64f566872831_38 (x : Request) :
    basis check_64f566872831_38 x = .allowed ↔ established check_64f566872831_38 x :=
  basis_iff check_64f566872831_38 x
example : tests check_64f566872831_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第三十七条（节选）　未达成协议或者不履行协议的，当事人可以通过法律途径解决。
条件许可行为
-/
def check_a9c82b6ba4c4_37 : Rule := ⟨.may, some "未达成协议或者不履行协议的", some "当事人", "通过法律途径解决"⟩
theorem rule_a9c82b6ba4c4_37 (x : Request) :
    basis check_a9c82b6ba4c4_37 x = .allowed ↔ established check_a9c82b6ba4c4_37 x :=
  basis_iff check_a9c82b6ba4c4_37 x
example : tests check_a9c82b6ba4c4_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文节选
第八条（节选）　任何单位和个人有权举报违法建筑和违法建设行为。
主体权利行使
-/
def check_4ed51133e6c5_8 : Rule := ⟨.right, none, some "任何单位和个人", "举报违法建筑和违法建设行为"⟩
theorem rule_4ed51133e6c5_8 (x : Request) :
    basis check_4ed51133e6c5_8 x = .entitled ↔ established check_4ed51133e6c5_8 x :=
  basis_iff check_4ed51133e6c5_8 x
example : tests check_4ed51133e6c5_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文节选
第二十条（节选）　当事人不自行拆除或者申请拆除违法建筑的行为符合法定代履行条件的，违法建筑处置部门或者乡（镇）人民政府可以依法实施代履行。
条件许可行为
-/
def check_4ed51133e6c5_20 : Rule := ⟨.may, some "当事人不自行拆除或者申请拆除违法建筑的行为符合法定代履行条件的", some "违法建筑处置部门或者乡（镇）人民政府", "依法实施代履行"⟩
theorem rule_4ed51133e6c5_20 (x : Request) :
    basis check_4ed51133e6c5_20 x = .allowed ↔ established check_4ed51133e6c5_20 x :=
  basis_iff check_4ed51133e6c5_20 x
example : tests check_4ed51133e6c5_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第五十六条（节选）　交通事故事实清楚、受伤人员为轻微伤的，可以适用简易程序处理。
条件许可行为
-/
def check_3448b42a8954_56 : Rule := ⟨.may, some "交通事故事实清楚、受伤人员为轻微伤的", none, "适用简易程序处理"⟩
theorem rule_3448b42a8954_56 (x : Request) :
    basis check_3448b42a8954_56 x = .allowed ↔ established check_3448b42a8954_56 x :=
  basis_iff check_3448b42a8954_56 x
example : tests check_3448b42a8954_56 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第九十八条（节选）　县级以上人民政府公安机关交通管理部门可以发布城区道路临时限制车辆行驶区域、路段的通告。
主体许可行为
-/
def check_3448b42a8954_98 : Rule := ⟨.may, none, some "县级以上人民政府公安机关交通管理部门", "发布城区道路临时限制车辆行驶区域、路段的通告"⟩
theorem rule_3448b42a8954_98 (x : Request) :
    basis check_3448b42a8954_98 x = .allowed ↔ established check_3448b42a8954_98 x :=
  basis_iff check_3448b42a8954_98 x
example : tests check_3448b42a8954_98 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第十四条（节选）　同一行政区域内有3个以上申请人申请从事非定线旅游客运经营的，可以通过招投标的方式作出许可决定。
条件许可行为
-/
def check_6110da471c08_14 : Rule := ⟨.may, some "同一行政区域内有3个以上申请人申请从事非定线旅游客运经营的", none, "通过招投标的方式作出许可决定"⟩
theorem rule_6110da471c08_14 (x : Request) :
    basis check_6110da471c08_14 x = .allowed ↔ established check_6110da471c08_14 x :=
  basis_iff check_6110da471c08_14 x
example : tests check_6110da471c08_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第二十八条（节选）　拒不接受查验的，铁路运输企业有权拒绝其进站、乘车。
条件权利行使
-/
def check_89d26a5e34bd_28 : Rule := ⟨.right, some "拒不接受查验的", some "铁路运输企业", "拒绝其进站、乘车"⟩
theorem rule_89d26a5e34bd_28 (x : Request) :
    basis check_89d26a5e34bd_28 x = .entitled ↔ established check_89d26a5e34bd_28 x :=
  basis_iff check_89d26a5e34bd_28 x
example : tests check_89d26a5e34bd_28 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9582061e2d62
原文节选
第十一条（节选）　对不具备划定自然保护地条件的，县级以上人民政府可以采取划定禁猎区、规定禁猎期等措施予以保护。
条件许可行为
-/
def check_70c04c95a4c5_11 : Rule := ⟨.may, some "对不具备划定自然保护地条件的", some "县级以上人民政府", "采取划定禁猎区、规定禁猎期等措施予以保护"⟩
theorem rule_70c04c95a4c5_11 (x : Request) :
    basis check_70c04c95a4c5_11 x = .allowed ↔ established check_70c04c95a4c5_11 x :=
  basis_iff check_70c04c95a4c5_11 x
example : tests check_70c04c95a4c5_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9bce318a3
原文节选
第二十七条（节选）　企业对行政处罚决定不服的，可以依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_400fe869816a_27 : Rule := ⟨.may, some "企业对行政处罚决定不服的", none, "依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》申请行政复议或者提起行政诉讼"⟩
theorem rule_400fe869816a_27 (x : Request) :
    basis check_400fe869816a_27 x = .allowed ↔ established check_400fe869816a_27 x :=
  basis_iff check_400fe869816a_27 x
example : tests check_400fe869816a_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第二十三条（节选）　有条件的，可以对社会开放。
条件许可行为
-/
def check_f5ea3bef7e3b_23 : Rule := ⟨.may, some "有条件的", none, "对社会开放"⟩
theorem rule_f5ea3bef7e3b_23 (x : Request) :
    basis check_f5ea3bef7e3b_23 x = .allowed ↔ established check_f5ea3bef7e3b_23 x :=
  basis_iff check_f5ea3bef7e3b_23 x
example : tests check_f5ea3bef7e3b_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文节选
第三十四条（节选）　单位和个人有权举报非税收入征收、使用和管理中的违法违纪行为。
主体权利行使
-/
def check_177328e32259_34 : Rule := ⟨.right, none, some "单位和个人", "举报非税收入征收、使用和管理中的违法违纪行为"⟩
theorem rule_177328e32259_34 (x : Request) :
    basis check_177328e32259_34 x = .entitled ↔ established check_177328e32259_34 x :=
  basis_iff check_177328e32259_34 x
example : tests check_177328e32259_34 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第四十四条（节选）　人大常委会审查和批准本级决算草案时，可以对本级人民政府提交的审计工作报告作出决议。
条件许可行为
-/
def check_e7cdf2e70fbc_44 : Rule := ⟨.may, some "人大常委会审查和批准本级决算草案时", none, "对本级人民政府提交的审计工作报告作出决议"⟩
theorem rule_e7cdf2e70fbc_44 (x : Request) :
    basis check_e7cdf2e70fbc_44 x = .allowed ↔ established check_e7cdf2e70fbc_44 x :=
  basis_iff check_e7cdf2e70fbc_44 x
example : tests check_e7cdf2e70fbc_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第十八条（节选）　学校可以组织未成年学生、父母或者其他监护人参加模拟法庭、参观青少年法治教育基地等活动。
主体许可行为
-/
def check_ad2cf94bfbcd_18 : Rule := ⟨.may, none, some "学校", "组织未成年学生、父母或者其他监护人参加模拟法庭、参观青少年法治教育基地等活动"⟩
theorem rule_ad2cf94bfbcd_18 (x : Request) :
    basis check_ad2cf94bfbcd_18 x = .allowed ↔ established check_ad2cf94bfbcd_18 x :=
  basis_iff check_ad2cf94bfbcd_18 x
example : tests check_ad2cf94bfbcd_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
