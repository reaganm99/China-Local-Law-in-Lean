import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文节选
第三十条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。
条件许可行为
-/
def check_da67c7d32c61_30 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_da67c7d32c61_30 (x : Request) :
    basis check_da67c7d32c61_30 x = .allowed ↔ established check_da67c7d32c61_30 x :=
  basis_iff check_da67c7d32c61_30 x
example : tests check_da67c7d32c61_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第十五条（节选）　创业投资机构将其总投资的百分之七十以上投向有专利权的高新技术产业发展项目的，可以适当提高提取风险补偿金比例。
条件许可行为
-/
def check_f7f5119d8a14_15 : Rule := ⟨.may, some "创业投资机构将其总投资的百分之七十以上投向有专利权的高新技术产业发展项目的", none, "适当提高提取风险补偿金比例"⟩
theorem rule_f7f5119d8a14_15 (x : Request) :
    basis check_f7f5119d8a14_15 x = .allowed ↔ established check_f7f5119d8a14_15 x :=
  basis_iff check_f7f5119d8a14_15 x
example : tests check_f7f5119d8a14_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第二十条（节选）　任何单位或者个人有权向管理专利工作的部门、负责专利执法的部门举报专利违法行为。
主体权利行使
-/
def check_f7f5119d8a14_20 : Rule := ⟨.right, none, some "任何单位或者个人", "向管理专利工作的部门、负责专利执法的部门举报专利违法行为"⟩
theorem rule_f7f5119d8a14_20 (x : Request) :
    basis check_f7f5119d8a14_20 x = .entitled ↔ established check_f7f5119d8a14_20 x :=
  basis_iff check_f7f5119d8a14_20 x
example : tests check_f7f5119d8a14_20 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第二十一条（节选）　调解达不成协议的，当事人可以向人民法院提起诉讼。
条件许可行为
-/
def check_f7f5119d8a14_21 : Rule := ⟨.may, some "调解达不成协议的", some "当事人", "向人民法院提起诉讼"⟩
theorem rule_f7f5119d8a14_21 (x : Request) :
    basis check_f7f5119d8a14_21 x = .allowed ↔ established check_f7f5119d8a14_21 x :=
  basis_iff check_f7f5119d8a14_21 x
example : tests check_f7f5119d8a14_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第二十五条（节选）　管理专利工作的部门在处理专利侵权纠纷时，可以聘请专利有关方面专家对专利侵权的技术问题进行鉴定。
条件许可行为
-/
def check_f7f5119d8a14_25 : Rule := ⟨.may, some "管理专利工作的部门在处理专利侵权纠纷时", none, "聘请专利有关方面专家对专利侵权的技术问题进行鉴定"⟩
theorem rule_f7f5119d8a14_25 (x : Request) :
    basis check_f7f5119d8a14_25 x = .allowed ↔ established check_f7f5119d8a14_25 x :=
  basis_iff check_f7f5119d8a14_25 x
example : tests check_f7f5119d8a14_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第九条（节选）　私营企业职工有权依法参加和组织工会。
主体权利行使
-/
def check_2b3f3302ce0d_9 : Rule := ⟨.right, none, some "私营企业职工", "依法参加和组织工会"⟩
theorem rule_2b3f3302ce0d_9 (x : Request) :
    basis check_2b3f3302ce0d_9 x = .entitled ↔ established check_2b3f3302ce0d_9 x :=
  basis_iff check_2b3f3302ce0d_9 x
example : tests check_2b3f3302ce0d_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第五十五条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_8cf4d2f42fa4_55 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_8cf4d2f42fa4_55 (x : Request) :
    basis check_8cf4d2f42fa4_55 x = .allowed ↔ established check_8cf4d2f42fa4_55 x :=
  basis_iff check_8cf4d2f42fa4_55 x
example : tests check_8cf4d2f42fa4_55 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第三十六条（节选）　乡镇人民代表大会闭会期间，可以按照便于组织和开展活动的原则组成代表小组。
条件许可行为
-/
def check_3a51a5bc3d4f_36 : Rule := ⟨.may, some "乡镇人民代表大会闭会期间", none, "按照便于组织和开展活动的原则组成代表小组"⟩
theorem rule_3a51a5bc3d4f_36 (x : Request) :
    basis check_3a51a5bc3d4f_36 x = .allowed ↔ established check_3a51a5bc3d4f_36 x :=
  basis_iff check_3a51a5bc3d4f_36 x
example : tests check_3a51a5bc3d4f_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文节选
第八条（节选）　各级市场监督管理部门和各行业主管部门有权对产品质量进行监督检查。
主体权利行使
-/
def check_e3da6f85d14c_8 : Rule := ⟨.right, none, some "各级市场监督管理部门和各行业主管部门", "对产品质量进行监督检查"⟩
theorem rule_e3da6f85d14c_8 (x : Request) :
    basis check_e3da6f85d14c_8 x = .entitled ↔ established check_e3da6f85d14c_8 x :=
  basis_iff check_e3da6f85d14c_8 x
example : tests check_e3da6f85d14c_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文节选
第三十三条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或向人民法院起诉。
条件许可行为
-/
def check_e3da6f85d14c_33 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或向人民法院起诉"⟩
theorem rule_e3da6f85d14c_33 (x : Request) :
    basis check_e3da6f85d14c_33 x = .allowed ↔ established check_e3da6f85d14c_33 x :=
  basis_iff check_e3da6f85d14c_33 x
example : tests check_e3da6f85d14c_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第二十六条（节选）　经营性人力资源服务机构提供免费职业介绍、就业见习等公益性人力资源服务的，可以按照规定申请相关财政补贴。
条件许可行为
-/
def check_0d5e7ec4a0ea_26 : Rule := ⟨.may, some "经营性人力资源服务机构提供免费职业介绍、就业见习等公益性人力资源服务的", none, "按照规定申请相关财政补贴"⟩
theorem rule_0d5e7ec4a0ea_26 (x : Request) :
    basis check_0d5e7ec4a0ea_26 x = .allowed ↔ established check_0d5e7ec4a0ea_26 x :=
  basis_iff check_0d5e7ec4a0ea_26 x
example : tests check_0d5e7ec4a0ea_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第四十一条（节选）　人力资源社会保障行政部门可以依法公示或者引导经营性人力资源服务机构依法公示年度报告的有关内容。
主体许可行为
-/
def check_0d5e7ec4a0ea_41 : Rule := ⟨.may, none, some "人力资源社会保障行政部门", "依法公示或者引导经营性人力资源服务机构依法公示年度报告的有关内容"⟩
theorem rule_0d5e7ec4a0ea_41 (x : Request) :
    basis check_0d5e7ec4a0ea_41 x = .allowed ↔ established check_0d5e7ec4a0ea_41 x :=
  basis_iff check_0d5e7ec4a0ea_41 x
example : tests check_0d5e7ec4a0ea_41 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第十八条（节选）　常务委员会召开全体会议时，可以组织公民旁听。
条件许可行为
-/
def check_52d9ef2a5f71_18 : Rule := ⟨.may, some "常务委员会召开全体会议时", none, "组织公民旁听"⟩
theorem rule_52d9ef2a5f71_18 (x : Request) :
    basis check_52d9ef2a5f71_18 x = .allowed ↔ established check_52d9ef2a5f71_18 x :=
  basis_iff check_52d9ef2a5f71_18 x
example : tests check_52d9ef2a5f71_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第十八条（节选）　本省选举的全国人民代表大会代表可以列席省人民代表大会会议；
主体许可行为
-/
def check_39dd36ea59f5_18 : Rule := ⟨.may, none, some "本省选举的全国人民代表大会代表", "列席省人民代表大会会议"⟩
theorem rule_39dd36ea59f5_18 (x : Request) :
    basis check_39dd36ea59f5_18 x = .allowed ↔ established check_39dd36ea59f5_18 x :=
  basis_iff check_39dd36ea59f5_18 x
example : tests check_39dd36ea59f5_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第四十九条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_39dd36ea59f5_49 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_39dd36ea59f5_49 (x : Request) :
    basis check_39dd36ea59f5_49 x = .allowed ↔ established check_39dd36ea59f5_49 x :=
  basis_iff check_39dd36ea59f5_49 x
example : tests check_39dd36ea59f5_49 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第十条（节选）　村民委员会、居民委员会和企业事业单位的人民调解委员会可以在村民小组、住宅小区、车间等设立调解小组或者调解员。
主体许可行为
-/
def check_5f75d21c9deb_10 : Rule := ⟨.may, none, some "村民委员会、居民委员会和企业事业单位的人民调解委员会", "在村民小组、住宅小区、车间等设立调解小组或者调解员"⟩
theorem rule_5f75d21c9deb_10 (x : Request) :
    basis check_5f75d21c9deb_10 x = .allowed ↔ established check_5f75d21c9deb_10 x :=
  basis_iff check_5f75d21c9deb_10 x
example : tests check_5f75d21c9deb_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第二十一条（节选）　当事人可以书面或者口头申请调解纠纷。
主体许可行为
-/
def check_5f75d21c9deb_21 : Rule := ⟨.may, none, some "当事人", "书面或者口头申请调解纠纷"⟩
theorem rule_5f75d21c9deb_21 (x : Request) :
    basis check_5f75d21c9deb_21 x = .allowed ↔ established check_5f75d21c9deb_21 x :=
  basis_iff check_5f75d21c9deb_21 x
example : tests check_5f75d21c9deb_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第四十六条（节选）　单位和个人有权投诉、举报价格违法行为。
主体权利行使
-/
def check_1a4f310e09fc_46 : Rule := ⟨.right, none, some "单位和个人", "投诉、举报价格违法行为"⟩
theorem rule_1a4f310e09fc_46 (x : Request) :
    basis check_1a4f310e09fc_46 x = .entitled ↔ established check_1a4f310e09fc_46 x :=
  basis_iff check_1a4f310e09fc_46 x
example : tests check_1a4f310e09fc_46 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第六条（节选）　任何组织和个人有权举报和反映工资支付的违法行为。
主体权利行使
-/
def check_0abbfd823baa_6 : Rule := ⟨.right, none, some "任何组织和个人", "举报和反映工资支付的违法行为"⟩
theorem rule_0abbfd823baa_6 (x : Request) :
    basis check_0abbfd823baa_6 x = .entitled ↔ established check_0abbfd823baa_6 x :=
  basis_iff check_0abbfd823baa_6 x
example : tests check_0abbfd823baa_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第九条（节选）　用人单位可以按照小时、日、周、月为周期支付工资。
主体许可行为
-/
def check_0abbfd823baa_9 : Rule := ⟨.may, none, some "用人单位", "按照小时、日、周、月为周期支付工资"⟩
theorem rule_0abbfd823baa_9 (x : Request) :
    basis check_0abbfd823baa_9 x = .allowed ↔ established check_0abbfd823baa_9 x :=
  basis_iff check_0abbfd823baa_9 x
example : tests check_0abbfd823baa_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第十一条（节选）　劳动者有权向用人单位索取或者查询个人工资收入清单。
主体权利行使
-/
def check_0abbfd823baa_11 : Rule := ⟨.right, none, some "劳动者", "向用人单位索取或者查询个人工资收入清单"⟩
theorem rule_0abbfd823baa_11 (x : Request) :
    basis check_0abbfd823baa_11 x = .entitled ↔ established check_0abbfd823baa_11 x :=
  basis_iff check_0abbfd823baa_11 x
example : tests check_0abbfd823baa_11 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第二十条（节选）　企业经济效益增长的，可以通过工资集体协商加大职工工资调整幅度。
条件许可行为
-/
def check_99a20e2e8c05_20 : Rule := ⟨.may, some "企业经济效益增长的", none, "通过工资集体协商加大职工工资调整幅度"⟩
theorem rule_99a20e2e8c05_20 (x : Request) :
    basis check_99a20e2e8c05_20 x = .allowed ↔ established check_99a20e2e8c05_20 x :=
  basis_iff check_99a20e2e8c05_20 x
example : tests check_99a20e2e8c05_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第十八条（节选）　选举职工代表可以根据企业情况划分选区。
主体许可行为
-/
def check_e69b71c6de7d_18 : Rule := ⟨.may, none, some "选举职工代表", "根据企业情况划分选区"⟩
theorem rule_e69b71c6de7d_18 (x : Request) :
    basis check_e69b71c6de7d_18 x = .allowed ↔ established check_e69b71c6de7d_18 x :=
  basis_iff check_e69b71c6de7d_18 x
example : tests check_e69b71c6de7d_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省体育场馆管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128435b1e02d3
原文节选
第十条（节选）　城镇学校密集地区学校体育场馆达不到规定标准的，可以建立共用体育场馆。
条件许可行为
-/
def check_cbecf423e4da_10 : Rule := ⟨.may, some "城镇学校密集地区学校体育场馆达不到规定标准的", none, "建立共用体育场馆"⟩
theorem rule_cbecf423e4da_10 (x : Request) :
    basis check_cbecf423e4da_10 x = .allowed ↔ established check_cbecf423e4da_10 x :=
  basis_iff check_cbecf423e4da_10 x
example : tests check_cbecf423e4da_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c569ba0640
原文节选
第十五条（节选）　举报人对处理结果不服的，可以在被告知处理结果次日起十五日内向做出处理的机构申请复议。
条件许可行为
-/
def check_b7a54b5d0b4a_15 : Rule := ⟨.may, some "举报人对处理结果不服的", none, "在被告知处理结果次日起十五日内向做出处理的机构申请复议"⟩
theorem rule_b7a54b5d0b4a_15 (x : Request) :
    basis check_b7a54b5d0b4a_15 x = .allowed ↔ established check_b7a54b5d0b4a_15 x :=
  basis_iff check_b7a54b5d0b4a_15 x
example : tests check_b7a54b5d0b4a_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第十六条（节选）　有条件的，可以定期举办职工运动会或者形式多样的健身赛事活动。
条件许可行为
-/
def check_754ec10b081f_16 : Rule := ⟨.may, some "有条件的", none, "定期举办职工运动会或者形式多样的健身赛事活动"⟩
theorem rule_754ec10b081f_16 (x : Request) :
    basis check_754ec10b081f_16 x = .allowed ↔ established check_754ec10b081f_16 x :=
  basis_iff check_754ec10b081f_16 x
example : tests check_754ec10b081f_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第十二条（节选）　对处理决定不服的，可以依法申请行政复议或者依法向人民法院起诉。
条件许可行为
-/
def check_ac112346eb59_12 : Rule := ⟨.may, some "对处理决定不服的", none, "依法申请行政复议或者依法向人民法院起诉"⟩
theorem rule_ac112346eb59_12 (x : Request) :
    basis check_ac112346eb59_12 x = .allowed ↔ established check_ac112346eb59_12 x :=
  basis_iff check_ac112346eb59_12 x
example : tests check_ac112346eb59_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第七十一条（节选）　养老机构购买机构综合责任保险的，县级以上人民政府可以给予补贴。
条件许可行为
-/
def check_a2b3d4085241_71 : Rule := ⟨.may, some "养老机构购买机构综合责任保险的", some "县级以上人民政府", "给予补贴"⟩
theorem rule_a2b3d4085241_71 (x : Request) :
    basis check_a2b3d4085241_71 x = .allowed ↔ established check_a2b3d4085241_71 x :=
  basis_iff check_a2b3d4085241_71 x
example : tests check_a2b3d4085241_71 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第十条（节选）　出租汽车经营者及其从业人员可以依法自愿成立行业协会。
主体许可行为
-/
def check_10a1aa0ae19d_10 : Rule := ⟨.may, none, some "出租汽车经营者及其从业人员", "依法自愿成立行业协会"⟩
theorem rule_10a1aa0ae19d_10 (x : Request) :
    basis check_10a1aa0ae19d_10 x = .allowed ↔ established check_10a1aa0ae19d_10 x :=
  basis_iff check_10a1aa0ae19d_10 x
example : tests check_10a1aa0ae19d_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第五十六条（节选）　经整顿仍达不到要求的，可以吊销出租汽车经营许可证件和车辆营运证件。
条件许可行为
-/
def check_10a1aa0ae19d_56 : Rule := ⟨.may, some "经整顿仍达不到要求的", none, "吊销出租汽车经营许可证件和车辆营运证件"⟩
theorem rule_10a1aa0ae19d_56 (x : Request) :
    basis check_10a1aa0ae19d_56 x = .allowed ↔ established check_10a1aa0ae19d_56 x :=
  basis_iff check_10a1aa0ae19d_56 x
example : tests check_10a1aa0ae19d_56 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第十七条（节选）　劳动保障行政部门可以将其劳动监察管辖的用人单位书面委托下级劳动保障行政部门进行劳动监察。
主体许可行为
-/
def check_f5b1dab6d0c9_17 : Rule := ⟨.may, none, some "劳动保障行政部门", "将其劳动监察管辖的用人单位书面委托下级劳动保障行政部门进行劳动监察"⟩
theorem rule_f5b1dab6d0c9_17 (x : Request) :
    basis check_f5b1dab6d0c9_17 x = .allowed ↔ established check_f5b1dab6d0c9_17 x :=
  basis_iff check_f5b1dab6d0c9_17 x
example : tests check_f5b1dab6d0c9_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第二十条（节选）　劳动保障行政部门在实施劳动监察时，可以直接派劳动监察员到用人单位检查；
条件许可行为
-/
def check_f5b1dab6d0c9_20 : Rule := ⟨.may, some "劳动保障行政部门在实施劳动监察时", none, "直接派劳动监察员到用人单位检查"⟩
theorem rule_f5b1dab6d0c9_20 (x : Request) :
    basis check_f5b1dab6d0c9_20 x = .allowed ↔ established check_f5b1dab6d0c9_20 x :=
  basis_iff check_f5b1dab6d0c9_20 x
example : tests check_f5b1dab6d0c9_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第二十四条（节选）　劳动保障行政部门没有法律、法规依据或者超越管辖权限对用人单位进行检查的，用人单位有权拒绝检查。
条件权利行使
-/
def check_f5b1dab6d0c9_24 : Rule := ⟨.right, some "劳动保障行政部门没有法律、法规依据或者超越管辖权限对用人单位进行检查的", some "用人单位", "拒绝检查"⟩
theorem rule_f5b1dab6d0c9_24 (x : Request) :
    basis check_f5b1dab6d0c9_24 x = .entitled ↔ established check_f5b1dab6d0c9_24 x :=
  basis_iff check_f5b1dab6d0c9_24 x
example : tests check_f5b1dab6d0c9_24 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第三十一条（节选）　劳动保障行政部门在做出行政处理决定或者行政处罚决定前，可以听取用人单位工会或者职工代表的意见。
条件许可行为
-/
def check_f5b1dab6d0c9_31 : Rule := ⟨.may, some "劳动保障行政部门在做出行政处理决定或者行政处罚决定前", none, "听取用人单位工会或者职工代表的意见"⟩
theorem rule_f5b1dab6d0c9_31 (x : Request) :
    basis check_f5b1dab6d0c9_31 x = .allowed ↔ established check_f5b1dab6d0c9_31 x :=
  basis_iff check_f5b1dab6d0c9_31 x
example : tests check_f5b1dab6d0c9_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第三十七条（节选）　当事人对行政处理决定或者行政处罚决定不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。
条件许可行为
-/
def check_f5b1dab6d0c9_37 : Rule := ⟨.may, some "当事人对行政处理决定或者行政处罚决定不服的", none, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_f5b1dab6d0c9_37 (x : Request) :
    basis check_f5b1dab6d0c9_37 x = .allowed ↔ established check_f5b1dab6d0c9_37 x :=
  basis_iff check_f5b1dab6d0c9_37 x
example : tests check_f5b1dab6d0c9_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f9feecae406b
原文节选
第七条（节选）　人大街道工委主任因故不能召集会议的，可以委托副主任召集。
条件许可行为
-/
def check_87fbb739f86f_7 : Rule := ⟨.may, some "人大街道工委主任因故不能召集会议的", none, "委托副主任召集"⟩
theorem rule_87fbb739f86f_7 (x : Request) :
    basis check_87fbb739f86f_7 x = .allowed ↔ established check_87fbb739f86f_7 x :=
  basis_iff check_87fbb739f86f_7 x
example : tests check_87fbb739f86f_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第十三条（节选）　在普查、补充调查以及古树名木认定等工作中，县级以上古树名木主管部门可以组织开展古树名木鉴定。
条件许可行为
-/
def check_b81869629ec6_13 : Rule := ⟨.may, some "在普查、补充调查以及古树名木认定等工作中", some "县级以上古树名木主管部门", "组织开展古树名木鉴定"⟩
theorem rule_b81869629ec6_13 (x : Request) :
    basis check_b81869629ec6_13 x = .allowed ↔ established check_b81869629ec6_13 x :=
  basis_iff check_b81869629ec6_13 x
example : tests check_b81869629ec6_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第三十六条（节选）　古树名木属于传统经济树种的，相关权利人可以依法开展必要的生产经营活动。
条件许可行为
-/
def check_b81869629ec6_36 : Rule := ⟨.may, some "古树名木属于传统经济树种的", some "相关权利人", "依法开展必要的生产经营活动"⟩
theorem rule_b81869629ec6_36 (x : Request) :
    basis check_b81869629ec6_36 x = .allowed ↔ established check_b81869629ec6_36 x :=
  basis_iff check_b81869629ec6_36 x
example : tests check_b81869629ec6_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第三十二条（节选）　司法鉴定机构可以接受办案机关委托进行重新鉴定。
主体许可行为
-/
def check_081fce7e2528_32 : Rule := ⟨.may, none, some "司法鉴定机构", "接受办案机关委托进行重新鉴定"⟩
theorem rule_081fce7e2528_32 (x : Request) :
    basis check_081fce7e2528_32 x = .allowed ↔ established check_081fce7e2528_32 x :=
  basis_iff check_081fce7e2528_32 x
example : tests check_081fce7e2528_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第三十七条（节选）　县级以上人民代表大会常务委员会可以对应询部门回答询问情况进行满意度测评。
主体许可行为
-/
def check_b507347d699a_37 : Rule := ⟨.may, none, some "县级以上人民代表大会常务委员会", "对应询部门回答询问情况进行满意度测评"⟩
theorem rule_b507347d699a_37 (x : Request) :
    basis check_b507347d699a_37 x = .allowed ↔ established check_b507347d699a_37 x :=
  basis_iff check_b507347d699a_37 x
example : tests check_b507347d699a_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文节选
第十三条（节选）　县级以上人民政府、监察委员会、人民法院、人民检察院认为属于本级人大常委会备案范围的规范性文件有本规定第十八条、第十九条、第二十条情形的，可以向本级人大常委会提出书面审查要求。
条件许可行为
-/
def check_94ecc577ad9b_13 : Rule := ⟨.may, some "县级以上人民政府、监察委员会、人民法院、人民检察院认为属于本级人大常委会备案范围的规范性文件有本规定第十八条、第十九条、第二十条情形的", none, "向本级人大常委会提出书面审查要求"⟩
theorem rule_94ecc577ad9b_13 (x : Request) :
    basis check_94ecc577ad9b_13 x = .allowed ↔ established check_94ecc577ad9b_13 x :=
  basis_iff check_94ecc577ad9b_13 x
example : tests check_94ecc577ad9b_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文节选
第十五条（节选）　移送时，可以提出研究处理的意见和建议。
条件许可行为
-/
def check_94ecc577ad9b_15 : Rule := ⟨.may, some "移送时", none, "提出研究处理的意见和建议"⟩
theorem rule_94ecc577ad9b_15 (x : Request) :
    basis check_94ecc577ad9b_15 x = .allowed ↔ established check_94ecc577ad9b_15 x :=
  basis_iff check_94ecc577ad9b_15 x
example : tests check_94ecc577ad9b_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第三十八条（节选）　有关人民政府可以根据实际需要责令停止导致或者可能导致环境污染事故的作业。
主体许可行为
-/
def check_6f3bf14badb0_38 : Rule := ⟨.may, none, some "有关人民政府", "根据实际需要责令停止导致或者可能导致环境污染事故的作业"⟩
theorem rule_6f3bf14badb0_38 (x : Request) :
    basis check_6f3bf14badb0_38 x = .allowed ↔ established check_6f3bf14badb0_38 x :=
  basis_iff check_6f3bf14badb0_38 x
example : tests check_6f3bf14badb0_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第三十五条（节选）　国家建设项目的项目法人或者建设单位对审计机关作出的有关财务收支的审计决定不服的，可以依法申请行政复议或者行政诉讼；
条件许可行为
-/
def check_17f1625481ff_35 : Rule := ⟨.may, some "国家建设项目的项目法人或者建设单位对审计机关作出的有关财务收支的审计决定不服的", none, "依法申请行政复议或者行政诉讼"⟩
theorem rule_17f1625481ff_35 (x : Request) :
    basis check_17f1625481ff_35 x = .allowed ↔ established check_17f1625481ff_35 x :=
  basis_iff check_17f1625481ff_35 x
example : tests check_17f1625481ff_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第十八条（节选）　受让方超过出让合同约定的动工开发日期满一年未动工开发的，县级以上土地管理部门可以征收相当于土地使用权出让金总额20％以下的土地闲置费；
条件许可行为
-/
def check_550fe6edd2e0_18 : Rule := ⟨.may, some "受让方超过出让合同约定的动工开发日期满一年未动工开发的", some "县级以上土地管理部门", "征收相当于土地使用权出让金总额20％以下的土地闲置费"⟩
theorem rule_550fe6edd2e0_18 (x : Request) :
    basis check_550fe6edd2e0_18 x = .allowed ↔ established check_550fe6edd2e0_18 x :=
  basis_iff check_550fe6edd2e0_18 x
example : tests check_550fe6edd2e0_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第八十八条（节选）　省人民代表大会及其常务委员会有权撤销省人民政府制定的不适当的规章。
主体权利行使
-/
def check_83bf6fcfef56_88 : Rule := ⟨.right, none, some "省人民代表大会及其常务委员会", "撤销省人民政府制定的不适当的规章"⟩
theorem rule_83bf6fcfef56_88 (x : Request) :
    basis check_83bf6fcfef56_88 x = .entitled ↔ established check_83bf6fcfef56_88 x :=
  basis_iff check_83bf6fcfef56_88 x
example : tests check_83bf6fcfef56_88 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第九十三条（节选）　省人民代表大会专门委员会、常务委员会工作委员会在审查中认为地方政府规章的内容同宪法、法律、行政法规或者省地方性法规相抵触或者存在合法性问题的，可以向制定机关提出书面审查意见；
条件许可行为
-/
def check_83bf6fcfef56_93 : Rule := ⟨.may, some "省人民代表大会专门委员会、常务委员会工作委员会在审查中认为地方政府规章的内容同宪法、法律、行政法规或者省地方性法规相抵触或者存在合法性问题的", none, "向制定机关提出书面审查意见"⟩
theorem rule_83bf6fcfef56_93 (x : Request) :
    basis check_83bf6fcfef56_93 x = .allowed ↔ established check_83bf6fcfef56_93 x :=
  basis_iff check_83bf6fcfef56_93 x
example : tests check_83bf6fcfef56_93 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第六十三条（节选）　单位和个人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_2e08932e9c88_63 : Rule := ⟨.may, some "单位和个人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_2e08932e9c88_63 (x : Request) :
    basis check_2e08932e9c88_63 x = .allowed ↔ established check_2e08932e9c88_63 x :=
  basis_iff check_2e08932e9c88_63 x
example : tests check_2e08932e9c88_63 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第十三条（节选）　房地产权利人可以通过买卖、赠与或者其他合法方式将其房地产转让给他人。
主体许可行为
-/
def check_08a127f5685d_13 : Rule := ⟨.may, none, some "房地产权利人", "通过买卖、赠与或者其他合法方式将其房地产转让给他人"⟩
theorem rule_08a127f5685d_13 (x : Request) :
    basis check_08a127f5685d_13 x = .allowed ↔ established check_08a127f5685d_13 x :=
  basis_iff check_08a127f5685d_13 x
example : tests check_08a127f5685d_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第二十四条（节选）　房地产权利人可以依法将其房地产抵押。
主体许可行为
-/
def check_08a127f5685d_24 : Rule := ⟨.may, none, some "房地产权利人", "依法将其房地产抵押"⟩
theorem rule_08a127f5685d_24 (x : Request) :
    basis check_08a127f5685d_24 x = .allowed ↔ established check_08a127f5685d_24 x :=
  basis_iff check_08a127f5685d_24 x
example : tests check_08a127f5685d_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第五十二条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_08a127f5685d_52 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_08a127f5685d_52 (x : Request) :
    basis check_08a127f5685d_52 x = .allowed ↔ established check_08a127f5685d_52 x :=
  basis_iff check_08a127f5685d_52 x
example : tests check_08a127f5685d_52 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第三十条（节选）　设区的市城市管理综合执法主管部门可以向市辖区、开发区、城市新区和街道派驻执法机构；
主体许可行为
-/
def check_472d861e4bd9_30 : Rule := ⟨.may, none, some "设区的市城市管理综合执法主管部门", "向市辖区、开发区、城市新区和街道派驻执法机构"⟩
theorem rule_472d861e4bd9_30 (x : Request) :
    basis check_472d861e4bd9_30 x = .allowed ↔ established check_472d861e4bd9_30 x :=
  basis_iff check_472d861e4bd9_30 x
example : tests check_472d861e4bd9_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第四十一条（节选）　劳动行政部门及社会保险经办机构有权对企业的职工人数、工资总额、企业和职工缴纳基本养老保险费情况以及有关经营情况进行监督和核查。
主体权利行使
-/
def check_2445d4f8a228_41 : Rule := ⟨.right, none, some "劳动行政部门及社会保险经办机构", "对企业的职工人数、工资总额、企业和职工缴纳基本养老保险费情况以及有关经营情况进行监督和核查"⟩
theorem rule_2445d4f8a228_41 (x : Request) :
    basis check_2445d4f8a228_41 x = .entitled ↔ established check_2445d4f8a228_41 x :=
  basis_iff check_2445d4f8a228_41 x
example : tests check_2445d4f8a228_41 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第二十条（节选）　生态环境主管部门和其他主管部门有权依法对污染环境、破坏生态等的企业事业单位和其他生产经营者以及生态环境技术服务机构等进行现场检查。
主体权利行使
-/
def check_580eaeaf8397_20 : Rule := ⟨.right, none, some "生态环境主管部门和其他主管部门", "依法对污染环境、破坏生态等的企业事业单位和其他生产经营者以及生态环境技术服务机构等进行现场检查"⟩
theorem rule_580eaeaf8397_20 (x : Request) :
    basis check_580eaeaf8397_20 x = .entitled ↔ established check_580eaeaf8397_20 x :=
  basis_iff check_580eaeaf8397_20 x
example : tests check_580eaeaf8397_20 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第四十六条（节选）　县级以上生态环境主管部门可以在机动车集中停放地、维修地和重型汽车使用地对在用机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测。
主体许可行为
-/
def check_580eaeaf8397_46 : Rule := ⟨.may, none, some "县级以上生态环境主管部门", "在机动车集中停放地、维修地和重型汽车使用地对在用机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测"⟩
theorem rule_580eaeaf8397_46 (x : Request) :
    basis check_580eaeaf8397_46 x = .allowed ↔ established check_580eaeaf8397_46 x :=
  basis_iff check_580eaeaf8397_46 x
example : tests check_580eaeaf8397_46 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第四十九条（节选）　公民、法人和其他组织有权投诉或者举报破坏天然林资源的违法行为。
主体权利行使
-/
def check_06f6b2a2872b_49 : Rule := ⟨.right, none, some "公民、法人和其他组织", "投诉或者举报破坏天然林资源的违法行为"⟩
theorem rule_06f6b2a2872b_49 (x : Request) :
    basis check_06f6b2a2872b_49 x = .entitled ↔ established check_06f6b2a2872b_49 x :=
  basis_iff check_06f6b2a2872b_49 x
example : tests check_06f6b2a2872b_49 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第五十八条（节选）　上级人民政府可以提级调查由下级人民政府负责调查的事故。
主体许可行为
-/
def check_a97f9804cb12_58 : Rule := ⟨.may, none, some "上级人民政府", "提级调查由下级人民政府负责调查的事故"⟩
theorem rule_a97f9804cb12_58 (x : Request) :
    basis check_a97f9804cb12_58 x = .allowed ↔ established check_a97f9804cb12_58 x :=
  basis_iff check_a97f9804cb12_58 x
example : tests check_a97f9804cb12_58 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第三十四条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_62363bf19671_34 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_62363bf19671_34 (x : Request) :
    basis check_62363bf19671_34 x = .allowed ↔ established check_62363bf19671_34 x :=
  basis_iff check_62363bf19671_34 x
example : tests check_62363bf19671_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54a8366a3c09
原文节选
第十九条（节选）　承包方征得户内享有土地承包经营权的家庭成员同意后，可以采取出租（转包）、入股或者其他符合有关法律和国家政策规定的方式流转土地经营权。
条件许可行为
-/
def check_f9e96bf302b1_19 : Rule := ⟨.may, some "承包方征得户内享有土地承包经营权的家庭成员同意后", none, "采取出租（转包）、入股或者其他符合有关法律和国家政策规定的方式流转土地经营权"⟩
theorem rule_f9e96bf302b1_19 (x : Request) :
    basis check_f9e96bf302b1_19 x = .allowed ↔ established check_f9e96bf302b1_19 x :=
  basis_iff check_f9e96bf302b1_19 x
example : tests check_f9e96bf302b1_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第十四条（节选）　成员总数二十人以下的，可以有一个企业、事业单位或者社会组织成员；
条件许可行为
-/
def check_b9076149f48b_14 : Rule := ⟨.may, some "成员总数二十人以下的", none, "有一个企业、事业单位或者社会组织成员"⟩
theorem rule_b9076149f48b_14 (x : Request) :
    basis check_b9076149f48b_14 x = .allowed ↔ established check_b9076149f48b_14 x :=
  basis_iff check_b9076149f48b_14 x
example : tests check_b9076149f48b_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第十九条（节选）　农民专业合作社成员超过一百五十人的，可以按照章程规定设立成员代表大会。
条件许可行为
-/
def check_b9076149f48b_19 : Rule := ⟨.may, some "农民专业合作社成员超过一百五十人的", none, "按照章程规定设立成员代表大会"⟩
theorem rule_b9076149f48b_19 (x : Request) :
    basis check_b9076149f48b_19 x = .allowed ↔ established check_b9076149f48b_19 x :=
  basis_iff check_b9076149f48b_19 x
example : tests check_b9076149f48b_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第二十一条（节选）　成员因故不能亲自参加投票时，可以依法委托他人代为投票。
条件许可行为
-/
def check_b9076149f48b_21 : Rule := ⟨.may, some "成员因故不能亲自参加投票时", none, "依法委托他人代为投票"⟩
theorem rule_b9076149f48b_21 (x : Request) :
    basis check_b9076149f48b_21 x = .allowed ↔ established check_b9076149f48b_21 x :=
  basis_iff check_b9076149f48b_21 x
example : tests check_b9076149f48b_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第三十三条（节选）　农民专业合作社联合社不设成员代表大会的，可以根据需要设立理事会、监事会或者执行监事。
条件许可行为
-/
def check_b9076149f48b_33 : Rule := ⟨.may, some "农民专业合作社联合社不设成员代表大会的", none, "根据需要设立理事会、监事会或者执行监事"⟩
theorem rule_b9076149f48b_33 (x : Request) :
    basis check_b9076149f48b_33 x = .allowed ↔ established check_b9076149f48b_33 x :=
  basis_iff check_b9076149f48b_33 x
example : tests check_b9076149f48b_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第三十条（节选）　当事人因遭受家庭暴力或者面临家庭暴力现实危险的，可以依法向人民法院申请人身安全保护令。
条件许可行为
-/
def check_9820746e7b81_30 : Rule := ⟨.may, some "当事人因遭受家庭暴力或者面临家庭暴力现实危险的", none, "依法向人民法院申请人身安全保护令"⟩
theorem rule_9820746e7b81_30 (x : Request) :
    basis check_9820746e7b81_30 x = .allowed ↔ established check_9820746e7b81_30 x :=
  basis_iff check_9820746e7b81_30 x
example : tests check_9820746e7b81_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第三十一条（节选）　被申请人拒不履行人身安全保护令的，申请人可以向人民法院申请执行或者向公安机关报案。
条件许可行为
-/
def check_9820746e7b81_31 : Rule := ⟨.may, some "被申请人拒不履行人身安全保护令的", some "申请人", "向人民法院申请执行或者向公安机关报案"⟩
theorem rule_9820746e7b81_31 (x : Request) :
    basis check_9820746e7b81_31 x = .allowed ↔ established check_9820746e7b81_31 x :=
  basis_iff check_9820746e7b81_31 x
example : tests check_9820746e7b81_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第九条（节选）　人民代表大会专门委员会、常务委员会工作机构可以组织开展专题调查研究。
主体许可行为
-/
def check_221747cf4789_9 : Rule := ⟨.may, none, some "人民代表大会专门委员会、常务委员会工作机构", "组织开展专题调查研究"⟩
theorem rule_221747cf4789_9 (x : Request) :
    basis check_221747cf4789_9 x = .allowed ↔ established check_221747cf4789_9 x :=
  basis_iff check_221747cf4789_9 x
example : tests check_221747cf4789_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第四十条（节选）　县级以上人民政府、监察委员会、人民法院、人民检察院可以依法向本级人民代表大会常务委员会提出审查要求；
主体许可行为
-/
def check_221747cf4789_40 : Rule := ⟨.may, none, some "县级以上人民政府、监察委员会、人民法院、人民检察院", "依法向本级人民代表大会常务委员会提出审查要求"⟩
theorem rule_221747cf4789_40 (x : Request) :
    basis check_221747cf4789_40 x = .allowed ↔ established check_221747cf4789_40 x :=
  basis_iff check_221747cf4789_40 x
example : tests check_221747cf4789_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第四十一条（节选）　法制工作委员会和有关专门委员会、常务委员会工作机构可以要求制定机关和有关单位说明情况和提供材料。
主体许可行为
-/
def check_221747cf4789_41 : Rule := ⟨.may, none, some "法制工作委员会和有关专门委员会、常务委员会工作机构", "要求制定机关和有关单位说明情况和提供材料"⟩
theorem rule_221747cf4789_41 (x : Request) :
    basis check_221747cf4789_41 x = .allowed ↔ established check_221747cf4789_41 x :=
  basis_iff check_221747cf4789_41 x
example : tests check_221747cf4789_41 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434c08bba0020
原文节选
第十七条（节选）　居民委员会可以设人民调解、治安保卫、公共卫生、社会福利、计划生育等下属委员会。
主体许可行为
-/
def check_2d59d7ef1b29_17 : Rule := ⟨.may, none, some "居民委员会", "设人民调解、治安保卫、公共卫生、社会福利、计划生育等下属委员会"⟩
theorem rule_2d59d7ef1b29_17 (x : Request) :
    basis check_2d59d7ef1b29_17 x = .allowed ↔ established check_2d59d7ef1b29_17 x :=
  basis_iff check_2d59d7ef1b29_17 x
example : tests check_2d59d7ef1b29_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第十七条（节选）　县级以上人民政府可以通过多种途径和方式确定家庭教育指导机构。
主体许可行为
-/
def check_46d9e6c60d7d_17 : Rule := ⟨.may, none, some "县级以上人民政府", "通过多种途径和方式确定家庭教育指导机构"⟩
theorem rule_46d9e6c60d7d_17 (x : Request) :
    basis check_46d9e6c60d7d_17 x = .allowed ↔ established check_46d9e6c60d7d_17 x :=
  basis_iff check_46d9e6c60d7d_17 x
example : tests check_46d9e6c60d7d_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第十四条（节选）　被派遣劳动者有权依法加入劳务派遣单位或者用工单位的工会。
主体权利行使
-/
def check_1e5dcf0eaa52_14 : Rule := ⟨.right, none, some "被派遣劳动者", "依法加入劳务派遣单位或者用工单位的工会"⟩
theorem rule_1e5dcf0eaa52_14 (x : Request) :
    basis check_1e5dcf0eaa52_14 x = .entitled ↔ established check_1e5dcf0eaa52_14 x :=
  basis_iff check_1e5dcf0eaa52_14 x
example : tests check_1e5dcf0eaa52_14 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第十五条（节选）　企业工会专职工作人员可以按不低于职工总数的千分之三配备。
主体许可行为
-/
def check_1e5dcf0eaa52_15 : Rule := ⟨.may, none, some "企业工会专职工作人员", "按不低于职工总数的千分之三配备"⟩
theorem rule_1e5dcf0eaa52_15 (x : Request) :
    basis check_1e5dcf0eaa52_15 x = .allowed ↔ established check_1e5dcf0eaa52_15 x :=
  basis_iff check_1e5dcf0eaa52_15 x
example : tests check_1e5dcf0eaa52_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第三十一条（节选）　企业、实行企业化管理的事业单位、社会组织可以建立劳动争议调解委员会或者设立劳动争议调解员。
主体许可行为
-/
def check_1e5dcf0eaa52_31 : Rule := ⟨.may, none, some "企业、实行企业化管理的事业单位、社会组织", "建立劳动争议调解委员会或者设立劳动争议调解员"⟩
theorem rule_1e5dcf0eaa52_31 (x : Request) :
    basis check_1e5dcf0eaa52_31 x = .allowed ↔ established check_1e5dcf0eaa52_31 x :=
  basis_iff check_1e5dcf0eaa52_31 x
example : tests check_1e5dcf0eaa52_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第四十二条（节选）　逾期仍不缴纳的，可以依法向人民法院申请支付令；
条件许可行为
-/
def check_1e5dcf0eaa52_42 : Rule := ⟨.may, some "逾期仍不缴纳的", none, "依法向人民法院申请支付令"⟩
theorem rule_1e5dcf0eaa52_42 (x : Request) :
    basis check_1e5dcf0eaa52_42 x = .allowed ↔ established check_1e5dcf0eaa52_42 x :=
  basis_iff check_1e5dcf0eaa52_42 x
example : tests check_1e5dcf0eaa52_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第三十七条（节选）　慈善组织可以根据需要与受益人签订资助或者服务协议。
主体许可行为
-/
def check_ede803ddb212_37 : Rule := ⟨.may, none, some "慈善组织", "根据需要与受益人签订资助或者服务协议"⟩
theorem rule_ede803ddb212_37 (x : Request) :
    basis check_ede803ddb212_37 x = .allowed ↔ established check_ede803ddb212_37 x :=
  basis_iff check_ede803ddb212_37 x
example : tests check_ede803ddb212_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第四十三条（节选）　开展群众性互助互济活动的，可以依法委托慈善组织进行财产和项目管理或者依法设立慈善信托。
条件许可行为
-/
def check_ede803ddb212_43 : Rule := ⟨.may, some "开展群众性互助互济活动的", none, "依法委托慈善组织进行财产和项目管理或者依法设立慈善信托"⟩
theorem rule_ede803ddb212_43 (x : Request) :
    basis check_ede803ddb212_43 x = .allowed ↔ established check_ede803ddb212_43 x :=
  basis_iff check_ede803ddb212_43 x
example : tests check_ede803ddb212_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第七十四条（节选）　当事人对行政部门做出的行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_cea0dbc5abea_74 : Rule := ⟨.may, some "当事人对行政部门做出的行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_cea0dbc5abea_74 (x : Request) :
    basis check_cea0dbc5abea_74 x = .allowed ↔ established check_cea0dbc5abea_74 x :=
  basis_iff check_cea0dbc5abea_74 x
example : tests check_cea0dbc5abea_74 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文节选
第三十七条（节选）　当事人对行政处罚决定不服的，可以依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》申请复议或者提起诉讼。
条件许可行为
-/
def check_e0bc554e1d1d_37 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》申请复议或者提起诉讼"⟩
theorem rule_e0bc554e1d1d_37 (x : Request) :
    basis check_e0bc554e1d1d_37 x = .allowed ↔ established check_e0bc554e1d1d_37 x :=
  basis_iff check_e0bc554e1d1d_37 x
example : tests check_e0bc554e1d1d_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第十一条（节选）　未成年人遭受父母或者其他监护人遗弃、虐待的，可以向公安、民政、教育等有关部门以及所在学校、居民委员会、村民委员会、妇联、共青团或者其他人民团体、有关社会组织投诉、反映或者求助；
条件许可行为
-/
def check_22c5cd8c48b6_11 : Rule := ⟨.may, some "未成年人遭受父母或者其他监护人遗弃、虐待的", none, "向公安、民政、教育等有关部门以及所在学校、居民委员会、村民委员会、妇联、共青团或者其他人民团体、有关社会组织投诉、反映或者求助"⟩
theorem rule_22c5cd8c48b6_11 (x : Request) :
    basis check_22c5cd8c48b6_11 x = .allowed ↔ established check_22c5cd8c48b6_11 x :=
  basis_iff check_22c5cd8c48b6_11 x
example : tests check_22c5cd8c48b6_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第五十四条（节选）　未成年人的近亲属、公安机关、妇联、居民委员会、村民委员会、未成年人救助保护机构、儿童福利机构等有关单位发现未成年人遭受家庭暴力或者面临家庭暴力现实危险的，可以依法向人民法院代为申请人身安全保护令。
条件许可行为
-/
def check_22c5cd8c48b6_54 : Rule := ⟨.may, some "未成年人的近亲属、公安机关、妇联、居民委员会、村民委员会、未成年人救助保护机构、儿童福利机构等有关单位发现未成年人遭受家庭暴力或者面临家庭暴力现实危险的", none, "依法向人民法院代为申请人身安全保护令"⟩
theorem rule_22c5cd8c48b6_54 (x : Request) :
    basis check_22c5cd8c48b6_54 x = .allowed ↔ established check_22c5cd8c48b6_54 x :=
  basis_iff check_22c5cd8c48b6_54 x
example : tests check_22c5cd8c48b6_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第五十条（节选）　任何单位和个人有权举报侵害民营经济组织及其经营者合法权益的违法违规行为。
主体权利行使
-/
def check_5824505e4a11_50 : Rule := ⟨.right, none, some "任何单位和个人", "举报侵害民营经济组织及其经营者合法权益的违法违规行为"⟩
theorem rule_5824505e4a11_50 (x : Request) :
    basis check_5824505e4a11_50 x = .entitled ↔ established check_5824505e4a11_50 x :=
  basis_iff check_5824505e4a11_50 x
example : tests check_5824505e4a11_50 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第三十七条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_ab29e1352fde_37 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_ab29e1352fde_37 (x : Request) :
    basis check_ab29e1352fde_37 x = .allowed ↔ established check_ab29e1352fde_37 x :=
  basis_iff check_ab29e1352fde_37 x
example : tests check_ab29e1352fde_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第三十条（节选）　县级以上农业农村、林业行政主管部门可以委托种子质量检验机构对种子质量进行检验。
主体许可行为
-/
def check_ca61f025824a_30 : Rule := ⟨.may, none, some "县级以上农业农村、林业行政主管部门", "委托种子质量检验机构对种子质量进行检验"⟩
theorem rule_ca61f025824a_30 (x : Request) :
    basis check_ca61f025824a_30 x = .allowed ↔ established check_ca61f025824a_30 x :=
  basis_iff check_ca61f025824a_30 x
example : tests check_ca61f025824a_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第十四条（节选）　不能亲自照料的，可以按照老年人的意愿委托他人或者养老机构等照料。
条件许可行为
-/
def check_d8db80da7842_14 : Rule := ⟨.may, some "不能亲自照料的", none, "按照老年人的意愿委托他人或者养老机构等照料"⟩
theorem rule_d8db80da7842_14 (x : Request) :
    basis check_d8db80da7842_14 x = .allowed ↔ established check_d8db80da7842_14 x :=
  basis_iff check_d8db80da7842_14 x
example : tests check_d8db80da7842_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第二十二条（节选）　企业按照岗位总量的一定比例设立学徒岗位的，可以按照规定享受有关优惠政策。
条件许可行为
-/
def check_732fcf0854bd_22 : Rule := ⟨.may, some "企业按照岗位总量的一定比例设立学徒岗位的", none, "按照规定享受有关优惠政策"⟩
theorem rule_732fcf0854bd_22 (x : Request) :
    basis check_732fcf0854bd_22 x = .allowed ↔ established check_732fcf0854bd_22 x :=
  basis_iff check_732fcf0854bd_22 x
example : tests check_732fcf0854bd_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第二十一条（节选）　县级以上公安机关交通管理部门可以委托销售电动自行车、残疾人机动轮椅车的企业带牌证销售。
主体许可行为
-/
def check_d4eb0b0ee6bd_21 : Rule := ⟨.may, none, some "县级以上公安机关交通管理部门", "委托销售电动自行车、残疾人机动轮椅车的企业带牌证销售"⟩
theorem rule_d4eb0b0ee6bd_21 (x : Request) :
    basis check_d4eb0b0ee6bd_21 x = .allowed ↔ established check_d4eb0b0ee6bd_21 x :=
  basis_iff check_d4eb0b0ee6bd_21 x
example : tests check_d4eb0b0ee6bd_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第七十条（节选）　因同一起交通事故造成多人死亡的，可以按相同数额确定死亡赔偿金。
条件许可行为
-/
def check_d4eb0b0ee6bd_70 : Rule := ⟨.may, some "因同一起交通事故造成多人死亡的", none, "按相同数额确定死亡赔偿金"⟩
theorem rule_d4eb0b0ee6bd_70 (x : Request) :
    basis check_d4eb0b0ee6bd_70 x = .allowed ↔ established check_d4eb0b0ee6bd_70 x :=
  basis_iff check_d4eb0b0ee6bd_70 x
example : tests check_d4eb0b0ee6bd_70 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第七十八条（节选）　对公安机关交通管理部门及其交通警察执法方式有意见的，可以向其上级主管部门投诉。
条件许可行为
-/
def check_d4eb0b0ee6bd_78 : Rule := ⟨.may, some "对公安机关交通管理部门及其交通警察执法方式有意见的", none, "向其上级主管部门投诉"⟩
theorem rule_d4eb0b0ee6bd_78 (x : Request) :
    basis check_d4eb0b0ee6bd_78 x = .allowed ↔ established check_d4eb0b0ee6bd_78 x :=
  basis_iff check_d4eb0b0ee6bd_78 x
example : tests check_d4eb0b0ee6bd_78 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第一百零二条（节选）　当事人对公安机关交通管理部门或者其他行政主管部门作出的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_d4eb0b0ee6bd_102 : Rule := ⟨.may, some "当事人对公安机关交通管理部门或者其他行政主管部门作出的具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_d4eb0b0ee6bd_102 (x : Request) :
    basis check_d4eb0b0ee6bd_102 x = .allowed ↔ established check_d4eb0b0ee6bd_102 x :=
  basis_iff check_d4eb0b0ee6bd_102 x
example : tests check_d4eb0b0ee6bd_102 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第三十四条（节选）　行政执法中需要对野生动物及其制品种类、名称鉴定的，执法部门可以委托具备资质的第三方专业机构或者具有相应司法鉴定资质的鉴定机构承担。
条件许可行为
-/
def check_0c9f6a7a60d7_34 : Rule := ⟨.may, some "行政执法中需要对野生动物及其制品种类、名称鉴定的", some "执法部门", "委托具备资质的第三方专业机构或者具有相应司法鉴定资质的鉴定机构承担"⟩
theorem rule_0c9f6a7a60d7_34 (x : Request) :
    basis check_0c9f6a7a60d7_34 x = .allowed ↔ established check_0c9f6a7a60d7_34 x :=
  basis_iff check_0c9f6a7a60d7_34 x
example : tests check_0c9f6a7a60d7_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文节选
第三十六条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或者直接向人民法院提起行政诉讼。
条件许可行为
-/
def check_b330a62c6896_36 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或者直接向人民法院提起行政诉讼"⟩
theorem rule_b330a62c6896_36 (x : Request) :
    basis check_b330a62c6896_36 x = .allowed ↔ established check_b330a62c6896_36 x :=
  basis_iff check_b330a62c6896_36 x
example : tests check_b330a62c6896_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第四十二条（节选）　依据《防洪法》和本办法对单位处以六万元以上、对个人处以五千元以上罚款的，被处罚的单位或者个人有权要求听证。
条件权利行使
-/
def check_0fe6b905fee2_42 : Rule := ⟨.right, some "依据《防洪法》和本办法对单位处以六万元以上、对个人处以五千元以上罚款的", some "被处罚的单位或者个人", "要求听证"⟩
theorem rule_0fe6b905fee2_42 (x : Request) :
    basis check_0fe6b905fee2_42 x = .entitled ↔ established check_0fe6b905fee2_42 x :=
  basis_iff check_0fe6b905fee2_42 x
example : tests check_0fe6b905fee2_42 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省封山禁牧条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201743438e3467a63
原文节选
第二十二条（节选）　当事人对行政机关作出的行政处罚不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_75cde207c4a6_22 : Rule := ⟨.may, some "当事人对行政机关作出的行政处罚不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_75cde207c4a6_22 (x : Request) :
    basis check_75cde207c4a6_22 x = .allowed ↔ established check_75cde207c4a6_22 x :=
  basis_iff check_75cde207c4a6_22 x
example : tests check_75cde207c4a6_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第四十九条（节选）　企业和其他用人单位吸纳就业困难人员就业的，可以享受社会保险补贴。
条件许可行为
-/
def check_561be661a124_49 : Rule := ⟨.may, some "企业和其他用人单位吸纳就业困难人员就业的", none, "享受社会保险补贴"⟩
theorem rule_561be661a124_49 (x : Request) :
    basis check_561be661a124_49 x = .allowed ↔ established check_561be661a124_49 x :=
  basis_iff check_561be661a124_49 x
example : tests check_561be661a124_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第二十条（节选）　总承包的单位可以按照国家和本省的有关规定将总承包的工程分包给其他承包单位。
主体许可行为
-/
def check_7e62a9b07b49_20 : Rule := ⟨.may, none, some "总承包的单位", "按照国家和本省的有关规定将总承包的工程分包给其他承包单位"⟩
theorem rule_7e62a9b07b49_20 (x : Request) :
    basis check_7e62a9b07b49_20 x = .allowed ↔ established check_7e62a9b07b49_20 x :=
  basis_iff check_7e62a9b07b49_20 x
example : tests check_7e62a9b07b49_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第五十四条（节选）　律师协会处理会员违法违纪行为明显不当的，省、设区的市司法行政部门可以提出监督意见。
条件许可行为
-/
def check_90dd1051502b_54 : Rule := ⟨.may, some "律师协会处理会员违法违纪行为明显不当的", some "省、设区的市司法行政部门", "提出监督意见"⟩
theorem rule_90dd1051502b_54 (x : Request) :
    basis check_90dd1051502b_54 x = .allowed ↔ established check_90dd1051502b_54 x :=
  basis_iff check_90dd1051502b_54 x
example : tests check_90dd1051502b_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第五十七条（节选）　律师事务所赔偿后，可以向有故意或者重大过失行为的律师追偿。
条件许可行为
-/
def check_90dd1051502b_57 : Rule := ⟨.may, some "律师事务所赔偿后", none, "向有故意或者重大过失行为的律师追偿"⟩
theorem rule_90dd1051502b_57 (x : Request) :
    basis check_90dd1051502b_57 x = .allowed ↔ established check_90dd1051502b_57 x :=
  basis_iff check_90dd1051502b_57 x
example : tests check_90dd1051502b_57 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第二十七条（节选）　国家有关商品包装标准未公布之前，省市场监督管理部门可以先行制定本省零售商品包装标准。
条件许可行为
-/
def check_3d8e0b707c23_27 : Rule := ⟨.may, some "国家有关商品包装标准未公布之前", some "省市场监督管理部门", "先行制定本省零售商品包装标准"⟩
theorem rule_3d8e0b707c23_27 (x : Request) :
    basis check_3d8e0b707c23_27 x = .allowed ↔ established check_3d8e0b707c23_27 x :=
  basis_iff check_3d8e0b707c23_27 x
example : tests check_3d8e0b707c23_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第九条（节选）　区域性志愿者协会可以根据需要设立分支机构。
主体许可行为
-/
def check_9a8640773da2_9 : Rule := ⟨.may, none, some "区域性志愿者协会", "根据需要设立分支机构"⟩
theorem rule_9a8640773da2_9 (x : Request) :
    basis check_9a8640773da2_9 x = .allowed ↔ established check_9a8640773da2_9 x :=
  basis_iff check_9a8640773da2_9 x
example : tests check_9a8640773da2_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4fbdf49477b
原文节选
第十五条（节选）　经省墙体材料改革管理机构认定为新型墙体材料产品的，可以享受国家规定的税收优惠。
条件许可行为
-/
def check_0dc05f45e9b9_15 : Rule := ⟨.may, some "经省墙体材料改革管理机构认定为新型墙体材料产品的", none, "享受国家规定的税收优惠"⟩
theorem rule_0dc05f45e9b9_15 (x : Request) :
    basis check_0dc05f45e9b9_15 x = .allowed ↔ established check_0dc05f45e9b9_15 x :=
  basis_iff check_0dc05f45e9b9_15 x
example : tests check_0dc05f45e9b9_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第二十条（节选）　对利用荒地、荒坡、荒滩、垃圾场、废弃矿山和石漠化土地开发旅游项目的，可以通过优先安排基础设施配套建设项目、政府贴息贷款等措施予以支持。
条件许可行为
-/
def check_115f71d614de_20 : Rule := ⟨.may, some "对利用荒地、荒坡、荒滩、垃圾场、废弃矿山和石漠化土地开发旅游项目的", none, "通过优先安排基础设施配套建设项目、政府贴息贷款等措施予以支持"⟩
theorem rule_115f71d614de_20 (x : Request) :
    basis check_115f71d614de_20 x = .allowed ↔ established check_115f71d614de_20 x :=
  basis_iff check_115f71d614de_20 x
example : tests check_115f71d614de_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第十五条（节选）　因科研和育种需要利用果树种质资源的，可以向省级果树种质资源库（圃）提出申请。
条件许可行为
-/
def check_b0d0a0fc89a5_15 : Rule := ⟨.may, some "因科研和育种需要利用果树种质资源的", none, "向省级果树种质资源库（圃）提出申请"⟩
theorem rule_b0d0a0fc89a5_15 (x : Request) :
    basis check_b0d0a0fc89a5_15 x = .allowed ↔ established check_b0d0a0fc89a5_15 x :=
  basis_iff check_b0d0a0fc89a5_15 x
example : tests check_b0d0a0fc89a5_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第二十四条（节选）　省标准化行政主管部门可以组织相关单位按照规定制定果业投入品地方标准。
主体许可行为
-/
def check_b0d0a0fc89a5_24 : Rule := ⟨.may, none, some "省标准化行政主管部门", "组织相关单位按照规定制定果业投入品地方标准"⟩
theorem rule_b0d0a0fc89a5_24 (x : Request) :
    basis check_b0d0a0fc89a5_24 x = .allowed ↔ established check_b0d0a0fc89a5_24 x :=
  basis_iff check_b0d0a0fc89a5_24 x
example : tests check_b0d0a0fc89a5_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9ce7992e1f
原文节选
第十二条（节选）　县级以上人民政府可以采取政府补贴、以奖代补等方式支持非营利性民办学校保障教师待遇。
主体许可行为
-/
def check_87562f6119c7_12 : Rule := ⟨.may, none, some "县级以上人民政府", "采取政府补贴、以奖代补等方式支持非营利性民办学校保障教师待遇"⟩
theorem rule_87562f6119c7_12 (x : Request) :
    basis check_87562f6119c7_12 x = .allowed ↔ established check_87562f6119c7_12 x :=
  basis_iff check_87562f6119c7_12 x
example : tests check_87562f6119c7_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9ce7992e1f
原文节选
第十九条（节选）　实施高等学历教育的民办学校符合国家规定条件的，可以依法申请获得毕业生学位授予资格和教师职称评定资格。
条件许可行为
-/
def check_87562f6119c7_19 : Rule := ⟨.may, some "实施高等学历教育的民办学校符合国家规定条件的", none, "依法申请获得毕业生学位授予资格和教师职称评定资格"⟩
theorem rule_87562f6119c7_19 (x : Request) :
    basis check_87562f6119c7_19 x = .allowed ↔ established check_87562f6119c7_19 x :=
  basis_iff check_87562f6119c7_19 x
example : tests check_87562f6119c7_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9ce7992e1f
原文节选
第二十五条（节选）　民办学校可以以教育设施以外的财产为自身发展抵押贷款。
主体许可行为
-/
def check_87562f6119c7_25 : Rule := ⟨.may, none, some "民办学校", "以教育设施以外的财产为自身发展抵押贷款"⟩
theorem rule_87562f6119c7_25 (x : Request) :
    basis check_87562f6119c7_25 x = .allowed ↔ established check_87562f6119c7_25 x :=
  basis_iff check_87562f6119c7_25 x
example : tests check_87562f6119c7_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd1ac64b6f08
原文节选
第六条（节选）　有条件的县（市、区）、乡（镇）人民政府可以设立民生实事项目专项资金。
主体许可行为
-/
def check_5eb254539494_6 : Rule := ⟨.may, none, some "有条件的县（市、区）、乡（镇）人民政府", "设立民生实事项目专项资金"⟩
theorem rule_5eb254539494_6 (x : Request) :
    basis check_5eb254539494_6 x = .allowed ↔ established check_5eb254539494_6 x :=
  basis_iff check_5eb254539494_6 x
example : tests check_5eb254539494_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第十四条（节选）　地方人民政府承担迁移、建设费用后，可以向破坏探测环境的责任人追偿。
条件许可行为
-/
def check_b8f78d49542e_14 : Rule := ⟨.may, some "地方人民政府承担迁移、建设费用后", none, "向破坏探测环境的责任人追偿"⟩
theorem rule_b8f78d49542e_14 (x : Request) :
    basis check_b8f78d49542e_14 x = .allowed ↔ established check_b8f78d49542e_14 x :=
  basis_iff check_b8f78d49542e_14 x
example : tests check_b8f78d49542e_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第九条（节选）　单位和个人有权投诉举报货物运输车辆违法超限超载和执法人员违法行为。
主体权利行使
-/
def check_11747e6df200_9 : Rule := ⟨.right, none, some "单位和个人", "投诉举报货物运输车辆违法超限超载和执法人员违法行为"⟩
theorem rule_11747e6df200_9 (x : Request) :
    basis check_11747e6df200_9 x = .entitled ↔ established check_11747e6df200_9 x :=
  basis_iff check_11747e6df200_9 x
example : tests check_11747e6df200_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第二十六条（节选）　交通运输主管部门可以在货物运输主通道、重要桥梁前方等重点路段和节点设置不停车检测设备。
主体许可行为
-/
def check_11747e6df200_26 : Rule := ⟨.may, none, some "交通运输主管部门", "在货物运输主通道、重要桥梁前方等重点路段和节点设置不停车检测设备"⟩
theorem rule_11747e6df200_26 (x : Request) :
    basis check_11747e6df200_26 x = .allowed ↔ established check_11747e6df200_26 x :=
  basis_iff check_11747e6df200_26 x
example : tests check_11747e6df200_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第三十六条（节选）　拒不改正的，可以扣留车辆并依法处罚。
条件许可行为
-/
def check_11747e6df200_36 : Rule := ⟨.may, some "拒不改正的", none, "扣留车辆并依法处罚"⟩
theorem rule_11747e6df200_36 (x : Request) :
    basis check_11747e6df200_36 x = .allowed ↔ established check_11747e6df200_36 x :=
  basis_iff check_11747e6df200_36 x
example : tests check_11747e6df200_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第三十九条（节选）　货物运输经营者一年内违法超限超载运输的货物运输车辆超过本单位货物运输车辆总数百分之十的，县级以上交通运输主管部门可以责令其停产停业；
条件许可行为
-/
def check_11747e6df200_39 : Rule := ⟨.may, some "货物运输经营者一年内违法超限超载运输的货物运输车辆超过本单位货物运输车辆总数百分之十的", some "县级以上交通运输主管部门", "责令其停产停业"⟩
theorem rule_11747e6df200_39 (x : Request) :
    basis check_11747e6df200_39 x = .allowed ↔ established check_11747e6df200_39 x :=
  basis_iff check_11747e6df200_39 x
example : tests check_11747e6df200_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第二十三条（节选）　申请人可以通过服务窗口、网络平台等方式提出法律援助申请。
主体许可行为
-/
def check_2567c2f6331b_23 : Rule := ⟨.may, none, some "申请人", "通过服务窗口、网络平台等方式提出法律援助申请"⟩
theorem rule_2567c2f6331b_23 (x : Request) :
    basis check_2567c2f6331b_23 x = .allowed ↔ established check_2567c2f6331b_23 x :=
  basis_iff check_2567c2f6331b_23 x
example : tests check_2567c2f6331b_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第二十八条（节选）　法律援助机构需要异地核查有关情况的，可以向核查事项所在地的法律援助机构请求协作。
条件许可行为
-/
def check_2567c2f6331b_28 : Rule := ⟨.may, some "法律援助机构需要异地核查有关情况的", none, "向核查事项所在地的法律援助机构请求协作"⟩
theorem rule_2567c2f6331b_28 (x : Request) :
    basis check_2567c2f6331b_28 x = .allowed ↔ established check_2567c2f6331b_28 x :=
  basis_iff check_2567c2f6331b_28 x
example : tests check_2567c2f6331b_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第三十三条（节选）　受援人在接受法律援助过程中，有权向法律援助机构和法律援助人员了解法律援助事项办理情况。
条件权利行使
-/
def check_2567c2f6331b_33 : Rule := ⟨.right, some "受援人在接受法律援助过程中", none, "向法律援助机构和法律援助人员了解法律援助事项办理情况"⟩
theorem rule_2567c2f6331b_33 (x : Request) :
    basis check_2567c2f6331b_33 x = .entitled ↔ established check_2567c2f6331b_33 x :=
  basis_iff check_2567c2f6331b_33 x
example : tests check_2567c2f6331b_33 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第九条（节选）　消费者在购买使用商品、接受服务时，有权询问和了解该商品或者服务的真实情况及交易条件。
条件权利行使
-/
def check_79513a30ca8f_9 : Rule := ⟨.right, some "消费者在购买使用商品、接受服务时", none, "询问和了解该商品或者服务的真实情况及交易条件"⟩
theorem rule_79513a30ca8f_9 (x : Request) :
    basis check_79513a30ca8f_9 x = .entitled ↔ established check_79513a30ca8f_9 x :=
  basis_iff check_79513a30ca8f_9 x
example : tests check_79513a30ca8f_9 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第十条（节选）　消费者在自主选择商品或者服务时，有权进行比较、鉴别和挑选。
条件权利行使
-/
def check_79513a30ca8f_10 : Rule := ⟨.right, some "消费者在自主选择商品或者服务时", none, "进行比较、鉴别和挑选"⟩
theorem rule_79513a30ca8f_10 (x : Request) :
    basis check_79513a30ca8f_10 x = .entitled ↔ established check_79513a30ca8f_10 x :=
  basis_iff check_79513a30ca8f_10 x
example : tests check_79513a30ca8f_10 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第十一条（节选）　消费者有权要求经营者遵循公平原则提供商品或者服务。
主体权利行使
-/
def check_79513a30ca8f_11 : Rule := ⟨.right, none, some "消费者", "要求经营者遵循公平原则提供商品或者服务"⟩
theorem rule_79513a30ca8f_11 (x : Request) :
    basis check_79513a30ca8f_11 x = .entitled ↔ established check_79513a30ca8f_11 x :=
  basis_iff check_79513a30ca8f_11 x
example : tests check_79513a30ca8f_11 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第十二条（节选）　消费者的生命健康权、姓名权、肖像权、名誉权和个人隐私等人身权以及财产权受到损害的，有权要求经营者依法赔偿或者承担其他民事责任。
条件权利行使
-/
def check_79513a30ca8f_12 : Rule := ⟨.right, some "消费者的生命健康权、姓名权、肖像权、名誉权和个人隐私等人身权以及财产权受到损害的", none, "要求经营者依法赔偿或者承担其他民事责任"⟩
theorem rule_79513a30ca8f_12 (x : Request) :
    basis check_79513a30ca8f_12 x = .entitled ↔ established check_79513a30ca8f_12 x :=
  basis_iff check_79513a30ca8f_12 x
example : tests check_79513a30ca8f_12 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第七十条（节选）　商品交易市场经营者、展销会的举办者、柜台的出租者赔偿后，有权向销售者或者服务者追偿。
条件权利行使
-/
def check_79513a30ca8f_70 : Rule := ⟨.right, some "商品交易市场经营者、展销会的举办者、柜台的出租者赔偿后", none, "向销售者或者服务者追偿"⟩
theorem rule_79513a30ca8f_70 (x : Request) :
    basis check_79513a30ca8f_70 x = .entitled ↔ established check_79513a30ca8f_70 x :=
  basis_iff check_79513a30ca8f_70 x
example : tests check_79513a30ca8f_70 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第四十条（节选）　按照国家标准实现远程控制的，可以单人值班。
条件许可行为
-/
def check_a983eb2c3aed_40 : Rule := ⟨.may, some "按照国家标准实现远程控制的", none, "单人值班"⟩
theorem rule_a983eb2c3aed_40 (x : Request) :
    basis check_a983eb2c3aed_40 x = .allowed ↔ established check_a983eb2c3aed_40 x :=
  basis_iff check_a983eb2c3aed_40 x
example : tests check_a983eb2c3aed_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第五十六条（节选）　县级以上人民政府及其有关部门可以依法通过政府购买服务等方式推进火灾风险评估、火灾隐患排查治理、消防教育培训、特殊人群消防安全监护等工作。
主体许可行为
-/
def check_a983eb2c3aed_56 : Rule := ⟨.may, none, some "县级以上人民政府及其有关部门", "依法通过政府购买服务等方式推进火灾风险评估、火灾隐患排查治理、消防教育培训、特殊人群消防安全监护等工作"⟩
theorem rule_a983eb2c3aed_56 (x : Request) :
    basis check_a983eb2c3aed_56 x = .allowed ↔ established check_a983eb2c3aed_56 x :=
  basis_iff check_a983eb2c3aed_56 x
example : tests check_a983eb2c3aed_56 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第八十二条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_a983eb2c3aed_82 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_a983eb2c3aed_82 (x : Request) :
    basis check_a983eb2c3aed_82 x = .allowed ↔ established check_a983eb2c3aed_82 x :=
  basis_iff check_a983eb2c3aed_82 x
example : tests check_a983eb2c3aed_82 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcba261b82
原文节选
第十一条（节选）　经依法成立的清真食品认证机构认证后，清真食品生产经营企业可以在产品的包装、广告上使用清真认证标识。
条件许可行为
-/
def check_20aa1fb37fbd_11 : Rule := ⟨.may, some "经依法成立的清真食品认证机构认证后", some "清真食品生产经营企业", "在产品的包装、广告上使用清真认证标识"⟩
theorem rule_20aa1fb37fbd_11 (x : Request) :
    basis check_20aa1fb37fbd_11 x = .allowed ↔ established check_20aa1fb37fbd_11 x :=
  basis_iff check_20aa1fb37fbd_11 x
example : tests check_20aa1fb37fbd_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第一百零四条（节选）　任何单位和个人有权对破坏渭河流域生态环境的行为进行检举和控告。
主体权利行使
-/
def check_872bf1468634_104 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏渭河流域生态环境的行为进行检举和控告"⟩
theorem rule_872bf1468634_104 (x : Request) :
    basis check_872bf1468634_104 x = .entitled ↔ established check_872bf1468634_104 x :=
  basis_iff check_872bf1468634_104 x
example : tests check_872bf1468634_104 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第二十一条（节选）　任何单位和个人有权对煤炭、石油、天然气开发中的污染和破坏生态环境行为投诉举报。
主体权利行使
-/
def check_92a292533651_21 : Rule := ⟨.right, none, some "任何单位和个人", "对煤炭、石油、天然气开发中的污染和破坏生态环境行为投诉举报"⟩
theorem rule_92a292533651_21 (x : Request) :
    basis check_92a292533651_21 x = .entitled ↔ established check_92a292533651_21 x :=
  basis_iff check_92a292533651_21 x
example : tests check_92a292533651_21 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第四十一条（节选）　对需要依法追究生态环境损害赔偿责任的，可以组织有关专家或者委托生态环境损害鉴定评估机构进行鉴定评估。
条件许可行为
-/
def check_92a292533651_41 : Rule := ⟨.may, some "对需要依法追究生态环境损害赔偿责任的", none, "组织有关专家或者委托生态环境损害鉴定评估机构进行鉴定评估"⟩
theorem rule_92a292533651_41 (x : Request) :
    basis check_92a292533651_41 x = .allowed ↔ established check_92a292533651_41 x :=
  basis_iff check_92a292533651_41 x
example : tests check_92a292533651_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第十三条（节选）　老旧小区改造后，可以选择聘请物业服务人服务、居民自主管理或者社区党组织与居民委员会或者村民委员会协同管理的模式。
条件许可行为
-/
def check_8fbd45f5ed53_13 : Rule := ⟨.may, some "老旧小区改造后", none, "选择聘请物业服务人服务、居民自主管理或者社区党组织与居民委员会或者村民委员会协同管理的模式"⟩
theorem rule_8fbd45f5ed53_13 (x : Request) :
    basis check_8fbd45f5ed53_13 x = .allowed ↔ established check_8fbd45f5ed53_13 x :=
  basis_iff check_8fbd45f5ed53_13 x
example : tests check_8fbd45f5ed53_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第四十二条（节选）　业主委员会不按规定履行组织召开业主大会会议职责的，业主可以请求街道办事处或者乡（镇）人民政府责令其限期组织召开；
条件许可行为
-/
def check_8fbd45f5ed53_42 : Rule := ⟨.may, some "业主委员会不按规定履行组织召开业主大会会议职责的", some "业主", "请求街道办事处或者乡（镇）人民政府责令其限期组织召开"⟩
theorem rule_8fbd45f5ed53_42 (x : Request) :
    basis check_8fbd45f5ed53_42 x = .allowed ↔ established check_8fbd45f5ed53_42 x :=
  basis_iff check_8fbd45f5ed53_42 x
example : tests check_8fbd45f5ed53_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第六十三条（节选）　业主大会和业主委员会或者物业管理委员会作出的决定侵害业主合法权益的，受侵害的业主可以请求人民法院予以撤销。
条件许可行为
-/
def check_8fbd45f5ed53_63 : Rule := ⟨.may, some "业主大会和业主委员会或者物业管理委员会作出的决定侵害业主合法权益的", some "受侵害的业主", "请求人民法院予以撤销"⟩
theorem rule_8fbd45f5ed53_63 (x : Request) :
    basis check_8fbd45f5ed53_63 x = .allowed ↔ established check_8fbd45f5ed53_63 x :=
  basis_iff check_8fbd45f5ed53_63 x
example : tests check_8fbd45f5ed53_63 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第八十五条（节选）　业主委员会或者物业管理委员会可以聘请专业机构对公共收益的收支情况进行审计。
主体许可行为
-/
def check_8fbd45f5ed53_85 : Rule := ⟨.may, none, some "业主委员会或者物业管理委员会", "聘请专业机构对公共收益的收支情况进行审计"⟩
theorem rule_8fbd45f5ed53_85 (x : Request) :
    basis check_8fbd45f5ed53_85 x = .allowed ↔ established check_8fbd45f5ed53_85 x :=
  basis_iff check_8fbd45f5ed53_85 x
example : tests check_8fbd45f5ed53_85 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省生态环境监测服务监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fee6514672aab
原文节选
第十三条（节选）　县级以上生态环境主管部门和其他负有生态环境监测服务监督管理职责的部门可以按照《中华人民共和国行政处罚法》有关规定对涉嫌出具虚假监测数据、结果及报告的生态环境监测服务机构相关仪器设备、原始记录、合同账簿及相关资料先行登记保存。
主体许可行为
-/
def check_459b02bc5b9d_13 : Rule := ⟨.may, none, some "县级以上生态环境主管部门和其他负有生态环境监测服务监督管理职责的部门", "按照《中华人民共和国行政处罚法》有关规定对涉嫌出具虚假监测数据、结果及报告的生态环境监测服务机构相关仪器设备、原始记录、合同账簿及相关资料先行登记保存"⟩
theorem rule_459b02bc5b9d_13 (x : Request) :
    basis check_459b02bc5b9d_13 x = .allowed ↔ established check_459b02bc5b9d_13 x :=
  basis_iff check_459b02bc5b9d_13 x
example : tests check_459b02bc5b9d_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第十五条（节选）　经电力行政主管部门批准后，电力企业可以使用、改造、扩建该供电设施。
条件许可行为
-/
def check_4fd6db380f87_15 : Rule := ⟨.may, some "经电力行政主管部门批准后", some "电力企业", "使用、改造、扩建该供电设施"⟩
theorem rule_4fd6db380f87_15 (x : Request) :
    basis check_4fd6db380f87_15 x = .allowed ↔ established check_4fd6db380f87_15 x :=
  basis_iff check_4fd6db380f87_15 x
example : tests check_4fd6db380f87_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第三十五条（节选）　当事人可以通过人民调解、行政调解、司法调解等方式化解知识产权纠纷。
主体许可行为
-/
def check_4c67cd539f8b_35 : Rule := ⟨.may, none, some "当事人", "通过人民调解、行政调解、司法调解等方式化解知识产权纠纷"⟩
theorem rule_4c67cd539f8b_35 (x : Request) :
    basis check_4c67cd539f8b_35 x = .allowed ↔ established check_4c67cd539f8b_35 x :=
  basis_iff check_4c67cd539f8b_35 x
example : tests check_4c67cd539f8b_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第十七条（节选）　探矿权人在勘查区块范围内发现符合国家边探边采规定要求的复杂类型矿床时，可以申请开采。
条件许可行为
-/
def check_eca64a133a9b_17 : Rule := ⟨.may, some "探矿权人在勘查区块范围内发现符合国家边探边采规定要求的复杂类型矿床时", none, "申请开采"⟩
theorem rule_eca64a133a9b_17 (x : Request) :
    basis check_eca64a133a9b_17 x = .allowed ↔ established check_eca64a133a9b_17 x :=
  basis_iff check_eca64a133a9b_17 x
example : tests check_eca64a133a9b_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第三十七条（节选）　县级以上社会信用体系建设主管部门和有关行业主管部门可以开展公共信用综合评价和行业信用评价。
主体许可行为
-/
def check_4f2315f8572f_37 : Rule := ⟨.may, none, some "县级以上社会信用体系建设主管部门和有关行业主管部门", "开展公共信用综合评价和行业信用评价"⟩
theorem rule_4f2315f8572f_37 (x : Request) :
    basis check_4f2315f8572f_37 x = .allowed ↔ established check_4f2315f8572f_37 x :=
  basis_iff check_4f2315f8572f_37 x
example : tests check_4f2315f8572f_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第四十条（节选）　当事人对科学技术行政主管部门做出的行政处罚决定不服的，可以依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_e3264b2340ff_40 : Rule := ⟨.may, some "当事人对科学技术行政主管部门做出的行政处罚决定不服的", none, "依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》申请行政复议或者提起行政诉讼"⟩
theorem rule_e3264b2340ff_40 (x : Request) :
    basis check_e3264b2340ff_40 x = .allowed ↔ established check_e3264b2340ff_40 x :=
  basis_iff check_e3264b2340ff_40 x
example : tests check_e3264b2340ff_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第三十三条（节选）　股份合作企业年度发生亏损时，可以用公积金予以弥补。
条件许可行为
-/
def check_10fc39ce3a38_33 : Rule := ⟨.may, some "股份合作企业年度发生亏损时", none, "用公积金予以弥补"⟩
theorem rule_10fc39ce3a38_33 (x : Request) :
    basis check_10fc39ce3a38_33 x = .allowed ↔ established check_10fc39ce3a38_33 x :=
  basis_iff check_10fc39ce3a38_33 x
example : tests check_10fc39ce3a38_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第四十四条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼；
条件许可行为
-/
def check_10fc39ce3a38_44 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_10fc39ce3a38_44 (x : Request) :
    basis check_10fc39ce3a38_44 x = .allowed ↔ established check_10fc39ce3a38_44 x :=
  basis_iff check_10fc39ce3a38_44 x
example : tests check_10fc39ce3a38_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第四十七条（节选）　签订节能自愿协议的用能单位按照协议约定超额完成下达的节能目标的，省或者设区的市人民政府可以按照超额完成的节能量给予奖励。
条件许可行为
-/
def check_4c1341e9c87e_47 : Rule := ⟨.may, some "签订节能自愿协议的用能单位按照协议约定超额完成下达的节能目标的", some "省或者设区的市人民政府", "按照超额完成的节能量给予奖励"⟩
theorem rule_4c1341e9c87e_47 (x : Request) :
    basis check_4c1341e9c87e_47 x = .allowed ↔ established check_4c1341e9c87e_47 x :=
  basis_iff check_4c1341e9c87e_47 x
example : tests check_4c1341e9c87e_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
