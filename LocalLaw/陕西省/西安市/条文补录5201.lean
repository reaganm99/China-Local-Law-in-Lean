import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第三十八条（节选）　涉及企业商业和技术秘密的，按照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_fbb1087d55a0_38 : Rule :=
  ⟨"涉及企业商业和技术秘密的，", "按照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_fbb1087d55a0_38 (e : Evidence) :
    review check_fbb1087d55a0_38 e = .conforms ↔ aligned check_fbb1087d55a0_38 e :=
  aligned_iff check_fbb1087d55a0_38 e
example : tests check_fbb1087d55a0_38 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第十九条（节选）　单位和个人缴存的住房公积金及其利息，依照国家有关规定免交个人所得税。
单类引用要求核对
-/
def check_aa3fb0c3dd9d_19 : Rule :=
  ⟨"单位和个人缴存的住房公积金及其利息，", "依照国家有关规定", .national, none, "免交个人所得税"⟩
theorem rule_aa3fb0c3dd9d_19 (e : Evidence) :
    review check_aa3fb0c3dd9d_19 e = .conforms ↔ aligned check_aa3fb0c3dd9d_19 e :=
  aligned_iff check_aa3fb0c3dd9d_19 e
example : tests check_aa3fb0c3dd9d_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第三十条（节选）　住房公积金的增值收益，应当严格按照国家有关规定管理、使用。
单类引用要求核对
-/
def check_aa3fb0c3dd9d_30 : Rule :=
  ⟨"住房公积金的增值收益，应当严格", "按照国家有关规定", .national, none, "管理、使用"⟩
theorem rule_aa3fb0c3dd9d_30 (e : Evidence) :
    review check_aa3fb0c3dd9d_30 e = .conforms ↔ aligned check_aa3fb0c3dd9d_30 e :=
  aligned_iff check_aa3fb0c3dd9d_30 e
example : tests check_aa3fb0c3dd9d_30 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西安市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3
原文节选
第二条（节选）　体育经营活动的具体项目，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_70f79fc066e5_2 : Rule :=
  ⟨"体育经营活动的具体项目，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_70f79fc066e5_2 (e : Evidence) :
    review check_70f79fc066e5_2 e = .conforms ↔ aligned check_70f79fc066e5_2 e :=
  aligned_iff check_70f79fc066e5_2 e
example : tests check_70f79fc066e5_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4
原文节选
第二十四条（节选）　在遗址保护范围内，侵占、买卖、非法转让土地的，或者擅自设立垃圾堆放场地的，分别由资源规划主管部门、城市管理综合执法主管部门根据有关法律、法规的规定予以处罚。
两类引用要求核对
-/
def check_ae25c5f531da_24 : Rule :=
  ⟨"在遗址保护范围内，侵占、买卖、非法转让土地的，或者擅自设立垃圾堆放场地的，分别由资源规划主管部门、城市管理综合执法主管部门", "根据有关法律、法规的规定", .laws, (some .regulations), "予以处罚"⟩
theorem rule_ae25c5f531da_24 (e : Evidence) :
    review check_ae25c5f531da_24 e = .conforms ↔ aligned check_ae25c5f531da_24 e :=
  aligned_iff check_ae25c5f531da_24 e
example : tests check_ae25c5f531da_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第八条（节选）　从事城乡建设档案工作的人员应当具备档案和建设工程相关专业知识，依照国家规定接受培训，经考核合格后上岗。
单类引用要求核对
-/
def check_9c186aef0df5_8 : Rule :=
  ⟨"从事城乡建设档案工作的人员应当具备档案和建设工程相关专业知识，", "依照国家规定", .national, none, "接受培训，经考核合格后上岗"⟩
theorem rule_9c186aef0df5_8 (e : Evidence) :
    review check_9c186aef0df5_8 e = .conforms ↔ aligned check_9c186aef0df5_8 e :=
  aligned_iff check_9c186aef0df5_8 e
example : tests check_9c186aef0df5_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第二十四条（节选）　房屋安全鉴定应当由依照国家规定设立的房屋安全鉴定机构进行。
单类引用要求核对
-/
def check_6308d9e71cf0_24 : Rule :=
  ⟨"房屋安全鉴定应当由", "依照国家规定", .national, none, "设立的房屋安全鉴定机构进行"⟩
theorem rule_6308d9e71cf0_24 (e : Evidence) :
    review check_6308d9e71cf0_24 e = .conforms ↔ aligned check_6308d9e71cf0_24 e :=
  aligned_iff check_6308d9e71cf0_24 e
example : tests check_6308d9e71cf0_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第三十八条（节选）　出租人明知承租人利用租赁房屋进行违法活动，不向有关部门报告或者参与其活动的，由有关部门依照法律、法规的规定进行处理。
两类引用要求核对
-/
def check_43c3ff0b4ddb_38 : Rule :=
  ⟨"出租人明知承租人利用租赁房屋进行违法活动，不向有关部门报告或者参与其活动的，由有关部门", "依照法律、法规的规定", .laws, (some .regulations), "进行处理"⟩
theorem rule_43c3ff0b4ddb_38 (e : Evidence) :
    review check_43c3ff0b4ddb_38 e = .conforms ↔ aligned check_43c3ff0b4ddb_38 e :=
  aligned_iff check_43c3ff0b4ddb_38 e
example : tests check_43c3ff0b4ddb_38 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第十七条（节选）　城市轨道交通建设需要征收土地、房屋及其他建筑物、构筑物的，按照有关法律法规的规定进行，并依法予以补偿。
两类引用要求核对
-/
def check_8b2372de0ece_17 : Rule :=
  ⟨"城市轨道交通建设需要征收土地、房屋及其他建筑物、构筑物的，", "按照有关法律法规的规定", .laws, (some .regulations), "进行，并依法予以补偿"⟩
theorem rule_8b2372de0ece_17 (e : Evidence) :
    review check_8b2372de0ece_17 e = .conforms ↔ aligned check_8b2372de0ece_17 e :=
  aligned_iff check_8b2372de0ece_17 e
example : tests check_8b2372de0ece_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第四十条（节选）　从事导游活动的人员应当按照国家规定取得导游证。
单类引用要求核对
-/
def check_14146639e4df_40 : Rule :=
  ⟨"从事导游活动的人员应当", "按照国家规定", .national, none, "取得导游证"⟩
theorem rule_14146639e4df_40 (e : Evidence) :
    review check_14146639e4df_40 e = .conforms ↔ aligned check_14146639e4df_40 e :=
  aligned_iff check_14146639e4df_40 e
example : tests check_14146639e4df_40 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第三十七条（节选）　档案的公布按照法律法规的规定执行。
两类引用要求核对
-/
def check_99e3e5a0c876_37 : Rule :=
  ⟨"档案的公布", "按照法律法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_99e3e5a0c876_37 (e : Evidence) :
    review check_99e3e5a0c876_37 e = .conforms ↔ aligned check_99e3e5a0c876_37 e :=
  aligned_iff check_99e3e5a0c876_37 e
example : tests check_99e3e5a0c876_37 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西安市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a53ee8521e
原文节选
第五条（节选）　从事涉案物品价格鉴证人员应当具备相关专业知识，依照国家规定接受培训，经考核合格后上岗。
单类引用要求核对
-/
def check_c82fa09f88f7_5 : Rule :=
  ⟨"从事涉案物品价格鉴证人员应当具备相关专业知识，", "依照国家规定", .national, none, "接受培训，经考核合格后上岗"⟩
theorem rule_c82fa09f88f7_5 (e : Evidence) :
    review check_c82fa09f88f7_5 e = .conforms ↔ aligned check_c82fa09f88f7_5 e :=
  aligned_iff check_c82fa09f88f7_5 e
example : tests check_c82fa09f88f7_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第二十三条（节选）　湿地自然保护区的建立、管理，依照有关法律法规规定执行。
两类引用要求核对
-/
def check_216763adea20_23 : Rule :=
  ⟨"湿地自然保护区的建立、管理，", "依照有关法律法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_216763adea20_23 (e : Evidence) :
    review check_216763adea20_23 e = .conforms ↔ aligned check_216763adea20_23 e :=
  aligned_iff check_216763adea20_23 e
example : tests check_216763adea20_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文节选
第四十三条（节选）　单位或者机构专门用于公务事项的法定代表人、负责人、财务人员等有关人员印章（包括签名章），按照国家有关规定实施管理。
单类引用要求核对
-/
def check_89ac5b2ca3da_43 : Rule :=
  ⟨"单位或者机构专门用于公务事项的法定代表人、负责人、财务人员等有关人员印章（包括签名章），", "按照国家有关规定", .national, none, "实施管理"⟩
theorem rule_89ac5b2ca3da_43 (e : Evidence) :
    review check_89ac5b2ca3da_43 e = .conforms ↔ aligned check_89ac5b2ca3da_43 e :=
  aligned_iff check_89ac5b2ca3da_43 e
example : tests check_89ac5b2ca3da_43 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第二十七条（节选）　从事厨余垃圾、其他垃圾经营性收集、运输、处理的单位，以及从事有害垃圾经营性收集的单位，应当按照国家规定取得生活垃圾经营服务许可证。
单类引用要求核对
-/
def check_bd90f033091b_27 : Rule :=
  ⟨"从事厨余垃圾、其他垃圾经营性收集、运输、处理的单位，以及从事有害垃圾经营性收集的单位，应当", "按照国家规定", .national, none, "取得生活垃圾经营服务许可证"⟩
theorem rule_bd90f033091b_27 (e : Evidence) :
    review check_bd90f033091b_27 e = .conforms ↔ aligned check_bd90f033091b_27 e :=
  aligned_iff check_bd90f033091b_27 e
example : tests check_bd90f033091b_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第二十四条（节选）　鼓励高等学校、科研机构按照国家、省有关规定健全横向经费管理制度，支持横向科研项目结余经费出资科技成果转化。
两类引用要求核对
-/
def check_545fe7bb1520_24 : Rule :=
  ⟨"鼓励高等学校、科研机构", "按照国家、省有关规定", .national, (some .provincial), "健全横向经费管理制度，支持横向科研项目结余经费出资科技成果转化"⟩
theorem rule_545fe7bb1520_24 (e : Evidence) :
    review check_545fe7bb1520_24 e = .conforms ↔ aligned check_545fe7bb1520_24 e :=
  aligned_iff check_545fe7bb1520_24 e
example : tests check_545fe7bb1520_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西安市经纪人条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9
原文节选
第十二条（节选）　国家有限制性规定的商品交易，经纪人应依照国家有关规定进行经纪活动。
单类引用要求核对
-/
def check_4aaf1f404228_12 : Rule :=
  ⟨"国家有限制性规定的商品交易，经纪人应", "依照国家有关规定", .national, none, "进行经纪活动"⟩
theorem rule_4aaf1f404228_12 (e : Evidence) :
    review check_4aaf1f404228_12 e = .conforms ↔ aligned check_4aaf1f404228_12 e :=
  aligned_iff check_4aaf1f404228_12 e
example : tests check_4aaf1f404228_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西安市经纪人条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9
原文节选
第十八条（节选）　经纪人进行经纪活动应有业务记录，并按照国家有关规定设立账簿。
单类引用要求核对
-/
def check_4aaf1f404228_18 : Rule :=
  ⟨"经纪人进行经纪活动应有业务记录，并", "按照国家有关规定", .national, none, "设立账簿"⟩
theorem rule_4aaf1f404228_18 (e : Evidence) :
    review check_4aaf1f404228_18 e = .conforms ↔ aligned check_4aaf1f404228_18 e :=
  aligned_iff check_4aaf1f404228_18 e
example : tests check_4aaf1f404228_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第十五条（节选）　民间统计调查活动，按照国家规定办理。
单类引用要求核对
-/
def check_96b0e35bfeda_15 : Rule :=
  ⟨"民间统计调查活动，", "按照国家规定", .national, none, "办理"⟩
theorem rule_96b0e35bfeda_15 (e : Evidence) :
    review check_96b0e35bfeda_15 e = .conforms ↔ aligned check_96b0e35bfeda_15 e :=
  aligned_iff check_96b0e35bfeda_15 e
example : tests check_96b0e35bfeda_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第十二条（节选）　国有小企业和集体企业实行股份合作制改建，必须进行清产核资和资产评估，依照国家有关规定界定产权。
单类引用要求核对
-/
def check_76c98eb6d021_12 : Rule :=
  ⟨"国有小企业和集体企业实行股份合作制改建，必须进行清产核资和资产评估，", "依照国家有关规定", .national, none, "界定产权"⟩
theorem rule_76c98eb6d021_12 (e : Evidence) :
    review check_76c98eb6d021_12 e = .conforms ↔ aligned check_76c98eb6d021_12 e :=
  aligned_iff check_76c98eb6d021_12 e
example : tests check_76c98eb6d021_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第十八条（节选）　实行集中供热的新建、改建、扩建民用建筑，按照国家有关规定，安装供热系统调控装置、用热计量装置和室内温度调控装置。
单类引用要求核对
-/
def check_e4c0864c3966_18 : Rule :=
  ⟨"实行集中供热的新建、改建、扩建民用建筑，", "按照国家有关规定", .national, none, "安装供热系统调控装置、用热计量装置和室内温度调控装置"⟩
theorem rule_e4c0864c3966_18 (e : Evidence) :
    review check_e4c0864c3966_18 e = .conforms ↔ aligned check_e4c0864c3966_18 e :=
  aligned_iff check_e4c0864c3966_18 e
example : tests check_e4c0864c3966_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第三十三条（节选）　市人大常委会在审议预算执行情况报告、预算调整方案报告和决算草案报告时，提出的议案、质询、询问，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_e4794d8d1fb3_33 : Rule :=
  ⟨"市人大常委会在审议预算执行情况报告、预算调整方案报告和决算草案报告时，提出的议案、质询、询问，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_e4794d8d1fb3_33 (e : Evidence) :
    review check_e4794d8d1fb3_33 e = .conforms ↔ aligned check_e4794d8d1fb3_33 e :=
  aligned_iff check_e4794d8d1fb3_33 e
example : tests check_e4794d8d1fb3_33 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
