import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第十九条（节选）　乡镇人民代表大会依照法律规定选举乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长。
单类引用要求核对
-/
def check_f76d631a3164_19 : Rule :=
  ⟨"乡镇人民代表大会", "依照法律规定", .laws, none, "选举乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长"⟩
theorem rule_f76d631a3164_19 (e : Evidence) :
    review check_f76d631a3164_19 e = .conforms ↔ aligned check_f76d631a3164_19 e :=
  aligned_iff check_f76d631a3164_19 e
example : tests check_f76d631a3164_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第二十三条（节选）　人力资源服务机构从事流动人员人事档案管理服务的，按照国家有关规定办理。
单类引用要求核对
-/
def check_f5bceec54f28_23 : Rule :=
  ⟨"人力资源服务机构从事流动人员人事档案管理服务的，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_f5bceec54f28_23 (e : Evidence) :
    review check_f5bceec54f28_23 e = .conforms ↔ aligned check_f5bceec54f28_23 e :=
  aligned_iff check_f5bceec54f28_23 e
example : tests check_f5bceec54f28_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第三条（节选）　省、设区的市、县（市、区）人民政府依照法律、法规的规定，分别代表国家对国家出资企业履行出资人职责，享有出资人权益。
两类引用要求核对
-/
def check_d4ffc7ba2a70_3 : Rule :=
  ⟨"省、设区的市、县（市、区）人民政府", "依照法律、法规的规定", .laws, (some .regulations), "分别代表国家对国家出资企业履行出资人职责，享有出资人权益"⟩
theorem rule_d4ffc7ba2a70_3 (e : Evidence) :
    review check_d4ffc7ba2a70_3 e = .conforms ↔ aligned check_d4ffc7ba2a70_3 e :=
  aligned_iff check_d4ffc7ba2a70_3 e
example : tests check_d4ffc7ba2a70_3 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第四十九条（节选）　县级以上人民政府及其有关部门对市场主体采取限产、停产等应急管理措施的，应当严格依照相关法律、法规的规定实施，并根据市场主体的具体生产经营情况采取相应措施，减少对市场主体生产经营活动的影响。
两类引用要求核对
-/
def check_6c39065599ce_49 : Rule :=
  ⟨"县级以上人民政府及其有关部门对市场主体采取限产、停产等应急管理措施的，应当严格", "依照相关法律、法规的规定", .laws, (some .regulations), "实施，并根据市场主体的具体生产经营情况采取相应措施，减少对市场主体生产经营活动的影响"⟩
theorem rule_6c39065599ce_49 (e : Evidence) :
    review check_6c39065599ce_49 e = .conforms ↔ aligned check_6c39065599ce_49 e :=
  aligned_iff check_6c39065599ce_49 e
example : tests check_6c39065599ce_49 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第二十八条（节选）　县级以上人民政府有关主管部门对列入非物质文化遗产代表性项目名录的民间传统体育项目，按照国家和省有关规定给予扶持。
两类引用要求核对
-/
def check_e295a5e49ce0_28 : Rule :=
  ⟨"县级以上人民政府有关主管部门对列入非物质文化遗产代表性项目名录的民间传统体育项目，", "按照国家和省有关规定", .national, (some .provincial), "给予扶持"⟩
theorem rule_e295a5e49ce0_28 (e : Evidence) :
    review check_e295a5e49ce0_28 e = .conforms ↔ aligned check_e295a5e49ce0_28 e :=
  aligned_iff check_e295a5e49ce0_28 e
example : tests check_e295a5e49ce0_28 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第五十条（节选）　养老服务组织按照国家和省有关规定享受税收优惠和行政事业性收费减免政策；
两类引用要求核对
-/
def check_04240c5e77a3_50 : Rule :=
  ⟨"养老服务组织", "按照国家和省有关规定", .national, (some .provincial), "享受税收优惠和行政事业性收费减免政策"⟩
theorem rule_04240c5e77a3_50 (e : Evidence) :
    review check_04240c5e77a3_50 e = .conforms ↔ aligned check_04240c5e77a3_50 e :=
  aligned_iff check_04240c5e77a3_50 e
example : tests check_04240c5e77a3_50 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b83f6acb4c31
原文节选
第二十九条（节选）　从事农业机械科研开发、生产、销售、维修和作业的单位和个人，按照国家规定享受税收优惠。
单类引用要求核对
-/
def check_5717aae8232a_29 : Rule :=
  ⟨"从事农业机械科研开发、生产、销售、维修和作业的单位和个人，", "按照国家规定", .national, none, "享受税收优惠"⟩
theorem rule_5717aae8232a_29 (e : Evidence) :
    review check_5717aae8232a_29 e = .conforms ↔ aligned check_5717aae8232a_29 e :=
  aligned_iff check_5717aae8232a_29 e
example : tests check_5717aae8232a_29 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文节选
第三十五条（节选）　农村供水用电价格和水资源税按照国家有关规定享受优惠政策。
单类引用要求核对
-/
def check_dc4831d2befc_35 : Rule :=
  ⟨"农村供水用电价格和水资源税", "按照国家有关规定", .national, none, "享受优惠政策"⟩
theorem rule_dc4831d2befc_35 (e : Evidence) :
    review check_dc4831d2befc_35 e = .conforms ↔ aligned check_dc4831d2befc_35 e :=
  aligned_iff check_dc4831d2befc_35 e
example : tests check_dc4831d2befc_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省农村集体经济审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9d3b30a9e
原文节选
第二十五条（节选）　受委托审计时，按照国家有关规定执行。
单类引用要求核对
-/
def check_7333a7e5c99c_25 : Rule :=
  ⟨"受委托审计时，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_7333a7e5c99c_25 (e : Evidence) :
    review check_7333a7e5c99c_25 e = .conforms ↔ aligned check_7333a7e5c99c_25 e :=
  aligned_iff check_7333a7e5c99c_25 e
example : tests check_7333a7e5c99c_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第二十九条（节选）　农民专业合作社应当按照法律、法规的规定，向乡镇人民政府、街道办事处农村经济经营管理机构报送统计、财务等报表。
两类引用要求核对
-/
def check_902dd3cdc014_29 : Rule :=
  ⟨"农民专业合作社应当", "按照法律、法规的规定", .laws, (some .regulations), "向乡镇人民政府、街道办事处农村经济经营管理机构报送统计、财务等报表"⟩
theorem rule_902dd3cdc014_29 (e : Evidence) :
    review check_902dd3cdc014_29 e = .conforms ↔ aligned check_902dd3cdc014_29 e :=
  aligned_iff check_902dd3cdc014_29 e
example : tests check_902dd3cdc014_29 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第二条（节选）　华侨身份的界定，按照国家有关规定执行。
单类引用要求核对
-/
def check_bd37acf5fbc1_2 : Rule :=
  ⟨"华侨身份的界定，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_bd37acf5fbc1_2 (e : Evidence) :
    review check_bd37acf5fbc1_2 e = .conforms ↔ aligned check_bd37acf5fbc1_2 e :=
  aligned_iff check_bd37acf5fbc1_2 e
example : tests check_bd37acf5fbc1_2 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第十一条（节选）　华侨死亡后可以回本省安葬，并按照国家和省有关规定办理。
两类引用要求核对
-/
def check_bd37acf5fbc1_11 : Rule :=
  ⟨"华侨死亡后可以回本省安葬，并", "按照国家和省有关规定", .national, (some .provincial), "办理"⟩
theorem rule_bd37acf5fbc1_11 (e : Evidence) :
    review check_bd37acf5fbc1_11 e = .conforms ↔ aligned check_bd37acf5fbc1_11 e :=
  aligned_iff check_bd37acf5fbc1_11 e
example : tests check_bd37acf5fbc1_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第二十三条（节选）　华侨在本省投资的，依法适用市场准入负面清单管理制度，并按照国家和省有关规定享受投资优惠。
两类引用要求核对
-/
def check_bd37acf5fbc1_23 : Rule :=
  ⟨"华侨在本省投资的，依法适用市场准入负面清单管理制度，并", "按照国家和省有关规定", .national, (some .provincial), "享受投资优惠"⟩
theorem rule_bd37acf5fbc1_23 (e : Evidence) :
    review check_bd37acf5fbc1_23 e = .conforms ↔ aligned check_bd37acf5fbc1_23 e :=
  aligned_iff check_bd37acf5fbc1_23 e
example : tests check_bd37acf5fbc1_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第三十条（节选）　两部制水价的具体标准按照国家和省有关规定执行。
两类引用要求核对
-/
def check_fc34e37477a7_30 : Rule :=
  ⟨"两部制水价的具体标准", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_fc34e37477a7_30 (e : Evidence) :
    review check_fc34e37477a7_30 e = .conforms ↔ aligned check_fc34e37477a7_30 e :=
  aligned_iff check_fc34e37477a7_30 e
example : tests check_fc34e37477a7_30 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第十二条（节选）　国家历史文化名城和中国历史文化名镇、名村的申报认定以及直接确定的条件与程序，依照国家有关规定执行。
单类引用要求核对
-/
def check_0e7762a63ea7_12 : Rule :=
  ⟨"国家历史文化名城和中国历史文化名镇、名村的申报认定以及直接确定的条件与程序，", "依照国家有关规定", .national, none, "执行"⟩
theorem rule_0e7762a63ea7_12 (e : Evidence) :
    review check_0e7762a63ea7_12 e = .conforms ↔ aligned check_0e7762a63ea7_12 e :=
  aligned_iff check_0e7762a63ea7_12 e
example : tests check_0e7762a63ea7_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文节选
第十条（节选）　台湾同胞投资按照国家有关规定享受税收优惠。
单类引用要求核对
-/
def check_78a160f67446_10 : Rule :=
  ⟨"台湾同胞投资", "按照国家有关规定", .national, none, "享受税收优惠"⟩
theorem rule_78a160f67446_10 (e : Evidence) :
    review check_78a160f67446_10 e = .conforms ↔ aligned check_78a160f67446_10 e :=
  aligned_iff check_78a160f67446_10 e
example : tests check_78a160f67446_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第三十三条（节选）　司法鉴定实施程序和适用的技术标准、操作规范，按照国家有关规定执行。
单类引用要求核对
-/
def check_980f8451f170_33 : Rule :=
  ⟨"司法鉴定实施程序和适用的技术标准、操作规范，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_980f8451f170_33 (e : Evidence) :
    review check_980f8451f170_33 e = .conforms ↔ aligned check_980f8451f170_33 e :=
  aligned_iff check_980f8451f170_33 e
example : tests check_980f8451f170_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第十五条（节选）　县级以上人民政府国土资源主管部门根据国家和省有关规定确定土地整治项目承担单位，具体负责项目组织实施。
两类引用要求核对
-/
def check_e93f5c3223c4_15 : Rule :=
  ⟨"县级以上人民政府国土资源主管部门", "根据国家和省有关规定", .national, (some .provincial), "确定土地整治项目承担单位，具体负责项目组织实施"⟩
theorem rule_e93f5c3223c4_15 (e : Evidence) :
    review check_e93f5c3223c4_15 e = .conforms ↔ aligned check_e93f5c3223c4_15 e :=
  aligned_iff check_e93f5c3223c4_15 e
example : tests check_e93f5c3223c4_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第三十九条（节选）　土壤污染责任人不明确或者存在争议的，由所在地人民政府生态环境、农业农村等部门依据国家相关规定组织认定。
单类引用要求核对
-/
def check_3bab600ae07f_39 : Rule :=
  ⟨"土壤污染责任人不明确或者存在争议的，由所在地人民政府生态环境、农业农村等部门", "依据国家相关规定", .national, none, "组织认定"⟩
theorem rule_3bab600ae07f_39 (e : Evidence) :
    review check_3bab600ae07f_39 e = .conforms ↔ aligned check_3bab600ae07f_39 e :=
  aligned_iff check_3bab600ae07f_39 e
example : tests check_3bab600ae07f_39 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第五十七条（节选）　典当、融资租赁、商业保理、非融资担保业务的监督管理，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_071ecaa0feff_57 : Rule :=
  ⟨"典当、融资租赁、商业保理、非融资担保业务的监督管理，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_071ecaa0feff_57 (e : Evidence) :
    review check_071ecaa0feff_57 e = .conforms ↔ aligned check_071ecaa0feff_57 e :=
  aligned_iff check_071ecaa0feff_57 e
example : tests check_071ecaa0feff_57 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第三十二条（节选）　含有挥发性有机物的产品，应当按照国家有关规定标识。
单类引用要求核对
-/
def check_3a96df763123_32 : Rule :=
  ⟨"含有挥发性有机物的产品，应当", "按照国家有关规定", .national, none, "标识"⟩
theorem rule_3a96df763123_32 (e : Evidence) :
    review check_3a96df763123_32 e = .conforms ↔ aligned check_3a96df763123_32 e :=
  aligned_iff check_3a96df763123_32 e
example : tests check_3a96df763123_32 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第五十一条（节选）　专职从事特殊教育的幼儿园教师按照国家和省规定享受特殊教育津贴。
两类引用要求核对
-/
def check_1aa457435d95_51 : Rule :=
  ⟨"专职从事特殊教育的幼儿园教师", "按照国家和省规定", .national, (some .provincial), "享受特殊教育津贴"⟩
theorem rule_1aa457435d95_51 (e : Evidence) :
    review check_1aa457435d95_51 e = .conforms ↔ aligned check_1aa457435d95_51 e :=
  aligned_iff check_1aa457435d95_51 e
example : tests check_1aa457435d95_51 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第六十二条（节选）　幼儿园按照国家和省有关规定享受相关税费优惠政策。
两类引用要求核对
-/
def check_1aa457435d95_62 : Rule :=
  ⟨"幼儿园", "按照国家和省有关规定", .national, (some .provincial), "享受相关税费优惠政策"⟩
theorem rule_1aa457435d95_62 (e : Evidence) :
    review check_1aa457435d95_62 e = .conforms ↔ aligned check_1aa457435d95_62 e :=
  aligned_iff check_1aa457435d95_62 e
example : tests check_1aa457435d95_62 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第二十九条（节选）　宗教教职人员担任或者离任宗教活动场所主要教职，经本宗教团体同意后，按照国家有关规定办理相关手续。
单类引用要求核对
-/
def check_7c497a7af6eb_29 : Rule :=
  ⟨"宗教教职人员担任或者离任宗教活动场所主要教职，经本宗教团体同意后，", "按照国家有关规定", .national, none, "办理相关手续"⟩
theorem rule_7c497a7af6eb_29 (e : Evidence) :
    review check_7c497a7af6eb_29 e = .conforms ↔ aligned check_7c497a7af6eb_29 e :=
  aligned_iff check_7c497a7af6eb_29 e
example : tests check_7c497a7af6eb_29 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第四十三条（节选）　本省宗教团体、宗教院校、宗教活动场所和宗教教职人员的对外交往、交流以及信仰伊斯兰教的公民出国朝觐等活动，按照国家有关规定执行。
单类引用要求核对
-/
def check_7c497a7af6eb_43 : Rule :=
  ⟨"本省宗教团体、宗教院校、宗教活动场所和宗教教职人员的对外交往、交流以及信仰伊斯兰教的公民出国朝觐等活动，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_7c497a7af6eb_43 (e : Evidence) :
    review check_7c497a7af6eb_43 e = .conforms ↔ aligned check_7c497a7af6eb_43 e :=
  aligned_iff check_7c497a7af6eb_43 e
example : tests check_7c497a7af6eb_43 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第二十八条（节选）　法律、法规对产品质量违法行为有明确处罚规定的，按照法律、法规的有关规定执行。
两类引用要求核对
-/
def check_cc2341f87d88_28 : Rule :=
  ⟨"法律、法规对产品质量违法行为有明确处罚规定的，", "按照法律、法规的有关规定", .laws, (some .regulations), "执行"⟩
theorem rule_cc2341f87d88_28 (e : Evidence) :
    review check_cc2341f87d88_28 e = .conforms ↔ aligned check_cc2341f87d88_28 e :=
  aligned_iff check_cc2341f87d88_28 e
example : tests check_cc2341f87d88_28 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第四十二条（节选）　代表依法执行代表职务，按照国家有关规定给予往返的旅费和必要的物质上的便利或者补贴。
单类引用要求核对
-/
def check_23bea56af515_42 : Rule :=
  ⟨"代表依法执行代表职务，", "按照国家有关规定", .national, none, "给予往返的旅费和必要的物质上的便利或者补贴"⟩
theorem rule_23bea56af515_42 (e : Evidence) :
    review check_23bea56af515_42 e = .conforms ↔ aligned check_23bea56af515_42 e :=
  aligned_iff check_23bea56af515_42 e
example : tests check_23bea56af515_42 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文节选
第七条（节选）　对在居民自治工作中做出突出贡献的组织和个人，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_4af06e34dada_7 : Rule :=
  ⟨"对在居民自治工作中做出突出贡献的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_4af06e34dada_7 (e : Evidence) :
    review check_4af06e34dada_7 e = .conforms ↔ aligned check_4af06e34dada_7 e :=
  aligned_iff check_4af06e34dada_7 e
example : tests check_4af06e34dada_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第三十四条（节选）　全部职工工资总额的组成按照国家规定执行。
单类引用要求核对
-/
def check_b99f33e7e036_34 : Rule :=
  ⟨"全部职工工资总额的组成", "按照国家规定", .national, none, "执行"⟩
theorem rule_b99f33e7e036_34 (e : Evidence) :
    review check_b99f33e7e036_34 e = .conforms ↔ aligned check_b99f33e7e036_34 e :=
  aligned_iff check_b99f33e7e036_34 e
example : tests check_b99f33e7e036_34 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第三十八条（节选）　工会资产按照国家有关规定进行资产清查、登记和管理。
单类引用要求核对
-/
def check_b99f33e7e036_38 : Rule :=
  ⟨"工会资产", "按照国家有关规定", .national, none, "进行资产清查、登记和管理"⟩
theorem rule_b99f33e7e036_38 (e : Evidence) :
    review check_b99f33e7e036_38 e = .conforms ↔ aligned check_b99f33e7e036_38 e :=
  aligned_iff check_b99f33e7e036_38 e
example : tests check_b99f33e7e036_38 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128272ec669e4
原文节选
第五条（节选）　学校及其他教育机构根据国家规定，自主进行教师管理工作。
单类引用要求核对
-/
def check_cf515eb8c550_5 : Rule :=
  ⟨"学校及其他教育机构", "根据国家规定", .national, none, "自主进行教师管理工作"⟩
theorem rule_cf515eb8c550_5 (e : Evidence) :
    review check_cf515eb8c550_5 e = .conforms ↔ aligned check_cf515eb8c550_5 e :=
  aligned_iff check_cf515eb8c550_5 e
example : tests check_cf515eb8c550_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第七条（节选）　对在村民自治工作中做出突出贡献的组织和个人，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_6b19ac689f38_7 : Rule :=
  ⟨"对在村民自治工作中做出突出贡献的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_6b19ac689f38_7 (e : Evidence) :
    review check_6b19ac689f38_7 e = .conforms ↔ aligned check_6b19ac689f38_7 e :=
  aligned_iff check_6b19ac689f38_7 e
example : tests check_6b19ac689f38_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第三十四条（节选）　残疾人申请从事个体经营的，按照国家有关规定享受税收优惠，有关部门和单位应当在场地、摊点、摊位等方面提供方便。
单类引用要求核对
-/
def check_e6aa27b1e2a6_34 : Rule :=
  ⟨"残疾人申请从事个体经营的，", "按照国家有关规定", .national, none, "享受税收优惠，有关部门和单位应当在场地、摊点、摊位等方面提供方便"⟩
theorem rule_e6aa27b1e2a6_34 (e : Evidence) :
    review check_e6aa27b1e2a6_34 e = .conforms ↔ aligned check_e6aa27b1e2a6_34 e :=
  aligned_iff check_e6aa27b1e2a6_34 e
example : tests check_e6aa27b1e2a6_34 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第三十四条（节选）　在汛期，各地和有关部门应当保障防汛指挥车辆、抢险救灾车辆的畅通，对执行抢险救灾任务的车辆，按照国家有关规定免交车辆通行费。
单类引用要求核对
-/
def check_765f52c60101_34 : Rule :=
  ⟨"在汛期，各地和有关部门应当保障防汛指挥车辆、抢险救灾车辆的畅通，对执行抢险救灾任务的车辆，", "按照国家有关规定", .national, none, "免交车辆通行费"⟩
theorem rule_765f52c60101_34 (e : Evidence) :
    review check_765f52c60101_34 e = .conforms ↔ aligned check_765f52c60101_34 e :=
  aligned_iff check_765f52c60101_34 e
example : tests check_765f52c60101_34 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第十五条（节选）　从事房屋建筑和市政基础设施工程施工图审查活动的机构，应当按照国家规定向省住房城乡建设主管部门提出认定申请，取得施工图审查资格后，方可在认定的业务范围内承揽施工图审查业务。
单类引用要求核对
-/
def check_a1f0a083c243_15 : Rule :=
  ⟨"从事房屋建筑和市政基础设施工程施工图审查活动的机构，应当", "按照国家规定", .national, none, "向省住房城乡建设主管部门提出认定申请，取得施工图审查资格后，方可在认定的业务范围内承揽施工图审查业务"⟩
theorem rule_a1f0a083c243_15 (e : Evidence) :
    review check_a1f0a083c243_15 e = .conforms ↔ aligned check_a1f0a083c243_15 e :=
  aligned_iff check_a1f0a083c243_15 e
example : tests check_a1f0a083c243_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第十七条（节选）　专业技术人员执业资格注册管理，按照国家有关规定执行。
单类引用要求核对
-/
def check_a1f0a083c243_17 : Rule :=
  ⟨"专业技术人员执业资格注册管理，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_a1f0a083c243_17 (e : Evidence) :
    review check_a1f0a083c243_17 e = .conforms ↔ aligned check_a1f0a083c243_17 e :=
  aligned_iff check_a1f0a083c243_17 e
example : tests check_a1f0a083c243_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第十条（节选）　符合定居条件的，按照国家和省有关规定办理相应手续。
两类引用要求核对
-/
def check_91da483a32ec_10 : Rule :=
  ⟨"符合定居条件的，", "按照国家和省有关规定", .national, (some .provincial), "办理相应手续"⟩
theorem rule_91da483a32ec_10 (e : Evidence) :
    review check_91da483a32ec_10 e = .conforms ↔ aligned check_91da483a32ec_10 e :=
  aligned_iff check_91da483a32ec_10 e
example : tests check_91da483a32ec_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128896e94404f
原文节选
第二十二条（节选）　义务兵家属的优待和义务兵退伍后的安置工作，按照国家和省的有关规定执行。
两类引用要求核对
-/
def check_75da99fbd1ba_22 : Rule :=
  ⟨"义务兵家属的优待和义务兵退伍后的安置工作，", "按照国家和省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_75da99fbd1ba_22 (e : Evidence) :
    review check_75da99fbd1ba_22 e = .conforms ↔ aligned check_75da99fbd1ba_22 e :=
  aligned_iff check_75da99fbd1ba_22 e
example : tests check_75da99fbd1ba_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第二十六条（节选）　各级人民政府和有关部门可以依法通过购买服务等方式，支持志愿服务运营管理，支持志愿服务组织承接扶贫、济困、扶老、救孤、恤病、助残、救灾、助医、助学等领域的志愿服务项目，并按照国家有关规定向社会公开购买志愿服务的项目目录、服务标准、资金预算等相关信息。
单类引用要求核对
-/
def check_bc1e5508ad48_26 : Rule :=
  ⟨"各级人民政府和有关部门可以依法通过购买服务等方式，支持志愿服务运营管理，支持志愿服务组织承接扶贫、济困、扶老、救孤、恤病、助残、救灾、助医、助学等领域的志愿服务项目，并", "按照国家有关规定", .national, none, "向社会公开购买志愿服务的项目目录、服务标准、资金预算等相关信息"⟩
theorem rule_bc1e5508ad48_26 (e : Evidence) :
    review check_bc1e5508ad48_26 e = .conforms ↔ aligned check_bc1e5508ad48_26 e :=
  aligned_iff check_bc1e5508ad48_26 e
example : tests check_bc1e5508ad48_26 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第四十二条（节选）　设立慈善信托，受托人应当按照国家有关规定将信托财产合法性声明、信托文件、信托财产交付证明等材料向受托人所在地县级以上人民政府民政部门备案；
单类引用要求核对
-/
def check_5f75e283cdf8_42 : Rule :=
  ⟨"设立慈善信托，受托人应当", "按照国家有关规定", .national, none, "将信托财产合法性声明、信托文件、信托财产交付证明等材料向受托人所在地县级以上人民政府民政部门备案"⟩
theorem rule_5f75e283cdf8_42 (e : Evidence) :
    review check_5f75e283cdf8_42 e = .conforms ↔ aligned check_5f75e283cdf8_42 e :=
  aligned_iff check_5f75e283cdf8_42 e
example : tests check_5f75e283cdf8_42 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第十四条（节选）　当事人从事技术交易活动应当按照国家有关规定订立技术合同。
单类引用要求核对
-/
def check_65ecae6791f3_14 : Rule :=
  ⟨"当事人从事技术交易活动应当", "按照国家有关规定", .national, none, "订立技术合同"⟩
theorem rule_65ecae6791f3_14 (e : Evidence) :
    review check_65ecae6791f3_14 e = .conforms ↔ aligned check_65ecae6791f3_14 e :=
  aligned_iff check_65ecae6791f3_14 e
example : tests check_65ecae6791f3_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第三十三条（节选）　文物科研标本或者文物发生损毁的，按照国家有关规定处理。
单类引用要求核对
-/
def check_bf4fbe9dcf81_33 : Rule :=
  ⟨"文物科研标本或者文物发生损毁的，", "按照国家有关规定", .national, none, "处理"⟩
theorem rule_bf4fbe9dcf81_33 (e : Evidence) :
    review check_bf4fbe9dcf81_33 e = .conforms ↔ aligned check_bf4fbe9dcf81_33 e :=
  aligned_iff check_bf4fbe9dcf81_33 e
example : tests check_bf4fbe9dcf81_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第十条（节选）　使用无线电频率应当依法取得许可，许可的范围、条件、程序等按照国家有关规定执行。
单类引用要求核对
-/
def check_64bbfdf49564_10 : Rule :=
  ⟨"使用无线电频率应当依法取得许可，许可的范围、条件、程序等", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_64bbfdf49564_10 (e : Evidence) :
    review check_64bbfdf49564_10 e = .conforms ↔ aligned check_64bbfdf49564_10 e :=
  aligned_iff check_64bbfdf49564_10 e
example : tests check_64bbfdf49564_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第三十九条（节选）　国际无线电频率协调以及境内无线电台（站）与境外无线电台（站）产生有害干扰等涉外事宜，按照国家有关规定处理。
单类引用要求核对
-/
def check_64bbfdf49564_39 : Rule :=
  ⟨"国际无线电频率协调以及境内无线电台（站）与境外无线电台（站）产生有害干扰等涉外事宜，", "按照国家有关规定", .national, none, "处理"⟩
theorem rule_64bbfdf49564_39 (e : Evidence) :
    review check_64bbfdf49564_39 e = .conforms ↔ aligned check_64bbfdf49564_39 e :=
  aligned_iff check_64bbfdf49564_39 e
example : tests check_64bbfdf49564_39 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecdc91640cb
原文节选
第十七条（节选）　省人民政府生态环境主管部门根据国家有关规定，确定统一的机动车排放检验方法与技术规范并公布实施。
单类引用要求核对
-/
def check_8020718a9deb_17 : Rule :=
  ⟨"省人民政府生态环境主管部门", "根据国家有关规定", .national, none, "确定统一的机动车排放检验方法与技术规范并公布实施"⟩
theorem rule_8020718a9deb_17 (e : Evidence) :
    review check_8020718a9deb_17 e = .conforms ↔ aligned check_8020718a9deb_17 e :=
  aligned_iff check_8020718a9deb_17 e
example : tests check_8020718a9deb_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第二十五条（节选）　因国有资产转让需转让有关档案的，按照国家有关规定执行。
单类引用要求核对
-/
def check_053f8eff7652_25 : Rule :=
  ⟨"因国有资产转让需转让有关档案的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_053f8eff7652_25 (e : Evidence) :
    review check_053f8eff7652_25 e = .conforms ↔ aligned check_053f8eff7652_25 e :=
  aligned_iff check_053f8eff7652_25 e
example : tests check_053f8eff7652_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第三十八条（节选）　外商投资企业档案管理按照国家有关规定执行。
单类引用要求核对
-/
def check_053f8eff7652_38 : Rule :=
  ⟨"外商投资企业档案管理", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_053f8eff7652_38 (e : Evidence) :
    review check_053f8eff7652_38 e = .conforms ↔ aligned check_053f8eff7652_38 e :=
  aligned_iff check_053f8eff7652_38 e
example : tests check_053f8eff7652_38 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第九条（节选）　对在残疾预防和残疾人康复工作中做出突出贡献的组织和个人，按照国家和本省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_3fb46c567450_9 : Rule :=
  ⟨"对在残疾预防和残疾人康复工作中做出突出贡献的组织和个人，", "按照国家和本省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_3fb46c567450_9 (e : Evidence) :
    review check_3fb46c567450_9 e = .conforms ↔ aligned check_3fb46c567450_9 e :=
  aligned_iff check_3fb46c567450_9 e
example : tests check_3fb46c567450_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第二十三条（节选）　残疾的评定，按照国家有关规定执行。
单类引用要求核对
-/
def check_3fb46c567450_23 : Rule :=
  ⟨"残疾的评定，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_3fb46c567450_23 (e : Evidence) :
    review check_3fb46c567450_23 e = .conforms ↔ aligned check_3fb46c567450_23 e :=
  aligned_iff check_3fb46c567450_23 e
example : tests check_3fb46c567450_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第十九条（节选）　省、设区的市和有少数民族人口的县（市、区）、乡镇的人民代表大会，应当依照法律规定有适当名额的少数民族代表。
单类引用要求核对
-/
def check_a9a5c0a9a0a5_19 : Rule :=
  ⟨"省、设区的市和有少数民族人口的县（市、区）、乡镇的人民代表大会，应当", "依照法律规定", .laws, none, "有适当名额的少数民族代表"⟩
theorem rule_a9a5c0a9a0a5_19 (e : Evidence) :
    review check_a9a5c0a9a0a5_19 e = .conforms ↔ aligned check_a9a5c0a9a0a5_19 e :=
  aligned_iff check_a9a5c0a9a0a5_19 e
example : tests check_a9a5c0a9a0a5_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第二十四条（节选）　少数民族公民参加本民族重大节日活动的假期和工资待遇，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_a9a5c0a9a0a5_24 : Rule :=
  ⟨"少数民族公民参加本民族重大节日活动的假期和工资待遇，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_a9a5c0a9a0a5_24 (e : Evidence) :
    review check_a9a5c0a9a0a5_24 e = .conforms ↔ aligned check_a9a5c0a9a0a5_24 e :=
  aligned_iff check_a9a5c0a9a0a5_24 e
example : tests check_a9a5c0a9a0a5_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第三十七条（节选）　居住建筑采用地热能、太阳能等可再生能源采暖、制冷、供应热水的，其用电按照国家和省有关规定享受优惠政策。
两类引用要求核对
-/
def check_0962f592862f_37 : Rule :=
  ⟨"居住建筑采用地热能、太阳能等可再生能源采暖、制冷、供应热水的，其用电", "按照国家和省有关规定", .national, (some .provincial), "享受优惠政策"⟩
theorem rule_0962f592862f_37 (e : Evidence) :
    review check_0962f592862f_37 e = .conforms ↔ aligned check_0962f592862f_37 e :=
  aligned_iff check_0962f592862f_37 e
example : tests check_0962f592862f_37 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第九条（节选）　其他水资源综合规划的编制、批准，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_c2914e3a6f34_9 : Rule :=
  ⟨"其他水资源综合规划的编制、批准，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_c2914e3a6f34_9 (e : Evidence) :
    review check_c2914e3a6f34_9 e = .conforms ↔ aligned check_c2914e3a6f34_9 e :=
  aligned_iff check_c2914e3a6f34_9 e
example : tests check_c2914e3a6f34_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128350d227513
原文节选
第九条（节选）　见义勇为行为的认定，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_5df19917c446_9 : Rule :=
  ⟨"见义勇为行为的认定，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_5df19917c446_9 (e : Evidence) :
    review check_5df19917c446_9 e = .conforms ↔ aligned check_5df19917c446_9 e :=
  aligned_iff check_5df19917c446_9 e
example : tests check_5df19917c446_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第二条（节选）　海岸线的划定，按照国家有关规定执行。
单类引用要求核对
-/
def check_26f07fd0c6c7_2 : Rule :=
  ⟨"海岸线的划定，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_26f07fd0c6c7_2 (e : Evidence) :
    review check_26f07fd0c6c7_2 e = .conforms ↔ aligned check_26f07fd0c6c7_2 e :=
  aligned_iff check_26f07fd0c6c7_2 e
example : tests check_26f07fd0c6c7_2 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第六十六条（节选）　根据国家和省有关规定聘用的政府专职消防员，经培训考试合格后可以协助开展消防业务受理、宣传教育、指导服务、火灾隐患登记和火场秩序维护等工作。
两类引用要求核对
-/
def check_ca9dd422bfcd_66 : Rule :=
  ⟨"", "根据国家和省有关规定", .national, (some .provincial), "聘用的政府专职消防员，经培训考试合格后可以协助开展消防业务受理、宣传教育、指导服务、火灾隐患登记和火场秩序维护等工作"⟩
theorem rule_ca9dd422bfcd_66 (e : Evidence) :
    review check_ca9dd422bfcd_66 e = .conforms ↔ aligned check_ca9dd422bfcd_66 e :=
  aligned_iff check_ca9dd422bfcd_66 e
example : tests check_ca9dd422bfcd_66 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第二十二条（节选）　燃气经营企业从事安全管理、作业和抢险抢修的人员，应当按照国家和省有关规定接受培训，经考核合格后，方可从事相应的安全管理或者作业活动。
两类引用要求核对
-/
def check_ed4cfe40233d_22 : Rule :=
  ⟨"燃气经营企业从事安全管理、作业和抢险抢修的人员，应当", "按照国家和省有关规定", .national, (some .provincial), "接受培训，经考核合格后，方可从事相应的安全管理或者作业活动"⟩
theorem rule_ed4cfe40233d_22 (e : Evidence) :
    review check_ed4cfe40233d_22 e = .conforms ↔ aligned check_ed4cfe40233d_22 e :=
  aligned_iff check_ed4cfe40233d_22 e
example : tests check_ed4cfe40233d_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第六十九条（节选）　专项维修资金的交存、使用、管理，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_4a45af942e52_69 : Rule :=
  ⟨"专项维修资金的交存、使用、管理，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_4a45af942e52_69 (e : Evidence) :
    review check_4a45af942e52_69 e = .conforms ↔ aligned check_4a45af942e52_69 e :=
  aligned_iff check_4a45af942e52_69 e
example : tests check_4a45af942e52_69 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第二十一条（节选）　公用工程、城市绿化工程和其他工程在建设中与电力设施相遇的，或者电力设施在建设中与公用工程、城市绿化工程和其他工程相遇的，双方单位应当按照国家有关规定协商，就迁移、跨越、安全防护措施和补偿等达成协议后方可施工。
单类引用要求核对
-/
def check_eb386d22c9e8_21 : Rule :=
  ⟨"公用工程、城市绿化工程和其他工程在建设中与电力设施相遇的，或者电力设施在建设中与公用工程、城市绿化工程和其他工程相遇的，双方单位应当", "按照国家有关规定", .national, none, "协商，就迁移、跨越、安全防护措施和补偿等达成协议后方可施工"⟩
theorem rule_eb386d22c9e8_21 (e : Evidence) :
    review check_eb386d22c9e8_21 e = .conforms ↔ aligned check_eb386d22c9e8_21 e :=
  aligned_iff check_eb386d22c9e8_21 e
example : tests check_eb386d22c9e8_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第三十六条（节选）　知识产权权利人转让或者许可使用知识产权所得，以及从事与该知识产权相关的技术咨询、技术服务等取得的收入，按照国家规定享受有关税收优惠。
单类引用要求核对
-/
def check_b7e696fad17c_36 : Rule :=
  ⟨"知识产权权利人转让或者许可使用知识产权所得，以及从事与该知识产权相关的技术咨询、技术服务等取得的收入，", "按照国家规定", .national, none, "享受有关税收优惠"⟩
theorem rule_b7e696fad17c_36 (e : Evidence) :
    review check_b7e696fad17c_36 e = .conforms ↔ aligned check_b7e696fad17c_36 e :=
  aligned_iff check_b7e696fad17c_36 e
example : tests check_b7e696fad17c_36 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第十七条（节选）　管道建设工程与其他建设工程相遇时，法律有规定的，按照相关法律的规定执行；
单类引用要求核对
-/
def check_f8adb0b432aa_17 : Rule :=
  ⟨"管道建设工程与其他建设工程相遇时，法律有规定的，", "按照相关法律的规定", .laws, none, "执行"⟩
theorem rule_f8adb0b432aa_17 (e : Evidence) :
    review check_f8adb0b432aa_17 e = .conforms ↔ aligned check_f8adb0b432aa_17 e :=
  aligned_iff check_f8adb0b432aa_17 e
example : tests check_f8adb0b432aa_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第六十条（节选）　征信业的监督管理，依照法律、行政法规的有关规定执行。
两类引用要求核对
-/
def check_f9a29fdd18d4_60 : Rule :=
  ⟨"征信业的监督管理，", "依照法律、行政法规的有关规定", .laws, (some .administrative), "执行"⟩
theorem rule_f9a29fdd18d4_60 (e : Evidence) :
    review check_f9a29fdd18d4_60 e = .conforms ↔ aligned check_f9a29fdd18d4_60 e :=
  aligned_iff check_f9a29fdd18d4_60 e
example : tests check_f9a29fdd18d4_60 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第二十四条（节选）　社区矫正机构、受委托的司法所应当按照国家有关规定，依法采取通信联络、信息化核查、实地查访或者使用电子定位装置等措施，了解掌握社区矫正对象的活动情况和行为表现，有关单位和个人应当依法协助配合。
单类引用要求核对
-/
def check_510e976a94a3_24 : Rule :=
  ⟨"社区矫正机构、受委托的司法所应当", "按照国家有关规定", .national, none, "依法采取通信联络、信息化核查、实地查访或者使用电子定位装置等措施，了解掌握社区矫正对象的活动情况和行为表现，有关单位和个人应当依法协助配合"⟩
theorem rule_510e976a94a3_24 (e : Evidence) :
    review check_510e976a94a3_24 e = .conforms ↔ aligned check_510e976a94a3_24 e :=
  aligned_iff check_510e976a94a3_24 e
example : tests check_510e976a94a3_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a2250181938c320608b1
原文节选
第十九条（节选）　捐赠财物用于科学技术公益性事业的，按照国家有关规定享受税收优惠。
单类引用要求核对
-/
def check_cdb8732df41e_19 : Rule :=
  ⟨"捐赠财物用于科学技术公益性事业的，", "按照国家有关规定", .national, none, "享受税收优惠"⟩
theorem rule_cdb8732df41e_19 (e : Evidence) :
    review check_cdb8732df41e_19 e = .conforms ↔ aligned check_cdb8732df41e_19 e :=
  aligned_iff check_cdb8732df41e_19 e
example : tests check_cdb8732df41e_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第七十六条（节选）　参与应急保障运输的车辆按照国家有关规定享受通行费减免以及优先通行等优惠。
单类引用要求核对
-/
def check_b3e14f148fa0_76 : Rule :=
  ⟨"参与应急保障运输的车辆", "按照国家有关规定", .national, none, "享受通行费减免以及优先通行等优惠"⟩
theorem rule_b3e14f148fa0_76 (e : Evidence) :
    review check_b3e14f148fa0_76 e = .conforms ↔ aligned check_b3e14f148fa0_76 e :=
  aligned_iff check_b3e14f148fa0_76 e
example : tests check_b3e14f148fa0_76 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第十一条（节选）　各级人民政府和有关部门对维护老年人合法权益和敬老、养老、助老成绩显著的组织、家庭或者个人，以及参与社会发展做出突出贡献的老年人，按照国家规定给予表彰或者奖励。
单类引用要求核对
-/
def check_e3e16226b9ab_11 : Rule :=
  ⟨"各级人民政府和有关部门对维护老年人合法权益和敬老、养老、助老成绩显著的组织、家庭或者个人，以及参与社会发展做出突出贡献的老年人，", "按照国家规定", .national, none, "给予表彰或者奖励"⟩
theorem rule_e3e16226b9ab_11 (e : Evidence) :
    review check_e3e16226b9ab_11 e = .conforms ↔ aligned check_e3e16226b9ab_11 e :=
  aligned_iff check_e3e16226b9ab_11 e
example : tests check_e3e16226b9ab_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第三十四条（节选）　老年教育机构按照国家和省有关规定享受税收优惠和行政事业性收费减免。
两类引用要求核对
-/
def check_eee2441a15a0_34 : Rule :=
  ⟨"老年教育机构", "按照国家和省有关规定", .national, (some .provincial), "享受税收优惠和行政事业性收费减免"⟩
theorem rule_eee2441a15a0_34 (e : Evidence) :
    review check_eee2441a15a0_34 e = .conforms ↔ aligned check_eee2441a15a0_34 e :=
  aligned_iff check_eee2441a15a0_34 e
example : tests check_eee2441a15a0_34 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第二十四条（节选）　集中供水的农村居民生活用水按照国家和省有关规定逐步推行阶梯水价。
两类引用要求核对
-/
def check_227739402b9a_24 : Rule :=
  ⟨"集中供水的农村居民生活用水", "按照国家和省有关规定", .national, (some .provincial), "逐步推行阶梯水价"⟩
theorem rule_227739402b9a_24 (e : Evidence) :
    review check_227739402b9a_24 e = .conforms ↔ aligned check_227739402b9a_24 e :=
  aligned_iff check_227739402b9a_24 e
example : tests check_227739402b9a_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第八条（节选）　出版或者复制境外作品，应当取得境外著作权人的授权，订立出版或者复制合同，按照国家有关规定，持合同登记表和出版或者复制合同正本、副本及中文翻译文本到省著作权行政管理部门办理合同登记备案手续。
单类引用要求核对
-/
def check_db26ec271489_8 : Rule :=
  ⟨"出版或者复制境外作品，应当取得境外著作权人的授权，订立出版或者复制合同，", "按照国家有关规定", .national, none, "持合同登记表和出版或者复制合同正本、副本及中文翻译文本到省著作权行政管理部门办理合同登记备案手续"⟩
theorem rule_db26ec271489_8 (e : Evidence) :
    review check_db26ec271489_8 e = .conforms ↔ aligned check_db26ec271489_8 e :=
  aligned_iff check_db26ec271489_8 e
example : tests check_db26ec271489_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第十一条（节选）　计算机软件的著作权登记按照国家有关规定执行。
单类引用要求核对
-/
def check_db26ec271489_11 : Rule :=
  ⟨"计算机软件的著作权登记", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_db26ec271489_11 (e : Evidence) :
    review check_db26ec271489_11 e = .conforms ↔ aligned check_db26ec271489_11 e :=
  aligned_iff check_db26ec271489_11 e
example : tests check_db26ec271489_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第二十八条（节选）　因见义勇为死亡的人员被评定为烈士或者经有关部门认定为因公(工)牺牲(死亡)的,其近亲属按照国家规定享受相关待遇；
单类引用要求核对
-/
def check_0e08a8f891a9_28 : Rule :=
  ⟨"因见义勇为死亡的人员被评定为烈士或者经有关部门认定为因公(工)牺牲(死亡)的,其近亲属", "按照国家规定", .national, none, "享受相关待遇"⟩
theorem rule_0e08a8f891a9_28 (e : Evidence) :
    review check_0e08a8f891a9_28 e = .conforms ↔ aligned check_0e08a8f891a9_28 e :=
  aligned_iff check_0e08a8f891a9_28 e
example : tests check_0e08a8f891a9_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第六条（节选）　国家法定计量单位的名称、符号按照国家有关规定执行。
单类引用要求核对
-/
def check_aa7b921a7565_6 : Rule :=
  ⟨"国家法定计量单位的名称、符号", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_aa7b921a7565_6 (e : Evidence) :
    review check_aa7b921a7565_6 e = .conforms ↔ aligned check_aa7b921a7565_6 e :=
  aligned_iff check_aa7b921a7565_6 e
example : tests check_aa7b921a7565_6 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第八条（节选）　从事进出口贸易、出版古籍和文学书籍以及其他需要使用非国家法定计量单位的，按照国家有关规定执行。
单类引用要求核对
-/
def check_aa7b921a7565_8 : Rule :=
  ⟨"从事进出口贸易、出版古籍和文学书籍以及其他需要使用非国家法定计量单位的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_aa7b921a7565_8 (e : Evidence) :
    review check_aa7b921a7565_8 e = .conforms ↔ aligned check_aa7b921a7565_8 e :=
  aligned_iff check_aa7b921a7565_8 e
example : tests check_aa7b921a7565_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第十八条（节选）　设立国家级高新区，按照国家有关规定办理。
单类引用要求核对
-/
def check_320154dd1bad_18 : Rule :=
  ⟨"设立国家级高新区，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_320154dd1bad_18 (e : Evidence) :
    review check_320154dd1bad_18 e = .conforms ↔ aligned check_320154dd1bad_18 e :=
  aligned_iff check_320154dd1bad_18 e
example : tests check_320154dd1bad_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第五条（节选）　高速公路收费经营权的取得和经营期限，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_f7c97ebb36e0_5 : Rule :=
  ⟨"高速公路收费经营权的取得和经营期限，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_f7c97ebb36e0_5 (e : Evidence) :
    review check_f7c97ebb36e0_5 e = .conforms ↔ aligned check_f7c97ebb36e0_5 e :=
  aligned_iff check_f7c97ebb36e0_5 e
example : tests check_f7c97ebb36e0_5 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第十条（节选）　国道高速公路规划的编制，按照国家规定执行。
单类引用要求核对
-/
def check_f7c97ebb36e0_10 : Rule :=
  ⟨"国道高速公路规划的编制，", "按照国家规定", .national, none, "执行"⟩
theorem rule_f7c97ebb36e0_10 (e : Evidence) :
    review check_f7c97ebb36e0_10 e = .conforms ↔ aligned check_f7c97ebb36e0_10 e :=
  aligned_iff check_f7c97ebb36e0_10 e
example : tests check_f7c97ebb36e0_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第三十一条（节选）　东平湖的水量调度，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_74cfe4940d55_31 : Rule :=
  ⟨"东平湖的水量调度，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_74cfe4940d55_31 (e : Evidence) :
    review check_74cfe4940d55_31 e = .conforms ↔ aligned check_74cfe4940d55_31 e :=
  aligned_iff check_74cfe4940d55_31 e
example : tests check_74cfe4940d55_31 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第四十三条（节选）　黄河干流、大汶河、东平湖的洪水调度方案按照国家规定编制并组织实施。
单类引用要求核对
-/
def check_74cfe4940d55_43 : Rule :=
  ⟨"黄河干流、大汶河、东平湖的洪水调度方案", "按照国家规定", .national, none, "编制并组织实施"⟩
theorem rule_74cfe4940d55_43 (e : Evidence) :
    review check_74cfe4940d55_43 e = .conforms ↔ aligned check_74cfe4940d55_43 e :=
  aligned_iff check_74cfe4940d55_43 e
example : tests check_74cfe4940d55_43 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第十一条（节选）　建设项目按照国家有关规定验收合格后方可启用，并纳入黄河防洪安全的统一管理。
单类引用要求核对
-/
def check_538932b88f87_11 : Rule :=
  ⟨"建设项目", "按照国家有关规定", .national, none, "验收合格后方可启用，并纳入黄河防洪安全的统一管理"⟩
theorem rule_538932b88f87_11 (e : Evidence) :
    review check_538932b88f87_11 e = .conforms ↔ aligned check_538932b88f87_11 e :=
  aligned_iff check_538932b88f87_11 e
example : tests check_538932b88f87_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第三十八条（节选）　黄河入海口新淤出的土地属于国家所有，由县级以上人民政府按照国家有关规定统一管理。
单类引用要求核对
-/
def check_538932b88f87_38 : Rule :=
  ⟨"黄河入海口新淤出的土地属于国家所有，由县级以上人民政府", "按照国家有关规定", .national, none, "统一管理"⟩
theorem rule_538932b88f87_38 (e : Evidence) :
    review check_538932b88f87_38 e = .conforms ↔ aligned check_538932b88f87_38 e :=
  aligned_iff check_538932b88f87_38 e
example : tests check_538932b88f87_38 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第三十三条（节选）　因黄河滩区自然行洪、蓄滞洪水和蓄滞洪区蓄滞洪水等导致受淹造成损失的，按照国家有关规定予以补偿。
单类引用要求核对
-/
def check_cf0311615987_33 : Rule :=
  ⟨"因黄河滩区自然行洪、蓄滞洪水和蓄滞洪区蓄滞洪水等导致受淹造成损失的，", "按照国家有关规定", .national, none, "予以补偿"⟩
theorem rule_cf0311615987_33 (e : Evidence) :
    review check_cf0311615987_33 e = .conforms ↔ aligned check_cf0311615987_33 e :=
  aligned_iff check_cf0311615987_33 e
example : tests check_cf0311615987_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第二十条（节选）　在泰山风景名胜区内进行各项建设，应当经泰山风景名胜区管理机构审核后，依照有关法律、法规的规定办理审批手续。
两类引用要求核对
-/
def check_d05e811d8f05_20 : Rule :=
  ⟨"在泰山风景名胜区内进行各项建设，应当经泰山风景名胜区管理机构审核后，", "依照有关法律、法规的规定", .laws, (some .regulations), "办理审批手续"⟩
theorem rule_d05e811d8f05_20 (e : Evidence) :
    review check_d05e811d8f05_20 e = .conforms ↔ aligned check_d05e811d8f05_20 e :=
  aligned_iff check_d05e811d8f05_20 e
example : tests check_d05e811d8f05_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
