import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第二十四条（节选）　人民法院按照国家规定，优化仲裁裁决执行流程，
明列依据与办理记录核对
-/
def check_fa5052356a3c_24 : Rule :=
  ⟨"人民法院", .record, .rule, "按照国家规定", "优化仲裁裁决执行流程"⟩
theorem rule_fa5052356a3c_24 (e : Evidence) :
    review check_fa5052356a3c_24 e = .matched ↔ confirmed check_fa5052356a3c_24 e :=
  matched_iff check_fa5052356a3c_24 e
example : tests check_fa5052356a3c_24 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第四十一条（节选）　乡、民族乡、镇人民代表大会代表名额的确定和代表的选举，依照《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》的规定办理。
明列依据与办理记录核对
-/
def check_e99c62bae113_41 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会代表名额的确定和代表的选举，", .record, .rule, "依照《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》的规定", "办理"⟩
theorem rule_e99c62bae113_41 (e : Evidence) :
    review check_e99c62bae113_41 e = .matched ↔ confirmed check_e99c62bae113_41 e :=
  matched_iff check_e99c62bae113_41 e
example : tests check_e99c62bae113_41 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f008e2d30
原文节选
第十五条（节选）　拒绝或者阻碍代表依法进行视察以及对提出批评或者反映问题的代表进行威胁或者打击报复的，依照《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的规定处理。
明列依据与办理记录核对
-/
def check_18a44c7ae0a5_15 : Rule :=
  ⟨"拒绝或者阻碍代表依法进行视察以及对提出批评或者反映问题的代表进行威胁或者打击报复的，", .record, .rule, "依照《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的规定", "处理"⟩
theorem rule_18a44c7ae0a5_15 (e : Evidence) :
    review check_18a44c7ae0a5_15 e = .matched ↔ confirmed check_18a44c7ae0a5_15 e :=
  matched_iff check_18a44c7ae0a5_15 e
example : tests check_18a44c7ae0a5_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第四条（节选）　有关专门委员会和常务委员会有关工作机构发挥各自专业优势，按照规定做好财政经济工作监督的有关工作。
明列依据与办理记录核对
-/
def check_c1a93b6a9d2c_4 : Rule :=
  ⟨"有关专门委员会和常务委员会有关工作机构发挥各自专业优势，", .record, .rule, "按照规定", "做好财政经济工作监督的有关工作"⟩
theorem rule_c1a93b6a9d2c_4 (e : Evidence) :
    review check_c1a93b6a9d2c_4 e = .matched ↔ confirmed check_c1a93b6a9d2c_4 e :=
  matched_iff check_c1a93b6a9d2c_4 e
example : tests check_c1a93b6a9d2c_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第四十六条（节选）　收费公路的年度养护计划由收费公路经营管理者按照相关标准规范编制，
明列依据与办理记录核对
-/
def check_45c91a7b44e6_46 : Rule :=
  ⟨"收费公路的年度养护计划由收费公路经营管理者", .record, .standard, "按照相关标准", "规范编制"⟩
theorem rule_45c91a7b44e6_46 (e : Evidence) :
    review check_45c91a7b44e6_46 e = .matched ↔ confirmed check_45c91a7b44e6_46 e :=
  matched_iff check_45c91a7b44e6_46 e
example : tests check_45c91a7b44e6_46 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第四十八条（节选）　养老机构、养老服务中心、养老服务站按照相关规定享受税收优惠、行政事业性收费减免等支持政策，
明列依据与办理记录核对
-/
def check_a5d1e412c3da_48 : Rule :=
  ⟨"养老机构、养老服务中心、养老服务站", .record, .rule, "按照相关规定", "享受税收优惠、行政事业性收费减免等支持政策"⟩
theorem rule_a5d1e412c3da_48 (e : Evidence) :
    review check_a5d1e412c3da_48 e = .matched ↔ confirmed check_a5d1e412c3da_48 e :=
  matched_iff check_a5d1e412c3da_48 e
example : tests check_a5d1e412c3da_48 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第十五条（节选）　集体资产的产权界定依照《北京市农村集体资产管理条例》的规定执行。
明列依据与办理记录核对
-/
def check_60370634f57d_15 : Rule :=
  ⟨"集体资产的产权界定", .record, .rule, "依照《北京市农村集体资产管理条例》的规定", "执行"⟩
theorem rule_60370634f57d_15 (e : Evidence) :
    review check_60370634f57d_15 e = .matched ↔ confirmed check_60370634f57d_15 e :=
  matched_iff check_60370634f57d_15 e
example : tests check_60370634f57d_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第七条（节选）　少数民族的选举按照《选举法》有关规定办理。
明列依据与办理记录核对
-/
def check_ca5e1d356da0_7 : Rule :=
  ⟨"少数民族的选举", .record, .rule, "按照《选举法》有关规定", "办理"⟩
theorem rule_ca5e1d356da0_7 (e : Evidence) :
    review check_ca5e1d356da0_7 e = .matched ↔ confirmed check_ca5e1d356da0_7 e :=
  matched_iff check_ca5e1d356da0_7 e
example : tests check_ca5e1d356da0_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第十四条（节选）　有关专门委员会或者常务委员会有关工作机构应当根据年度监督工作计划，制订听取和审议专项工作报告的具体工作方案，
明列依据与办理记录核对
-/
def check_40a96db71e92_14 : Rule :=
  ⟨"有关专门委员会或者常务委员会有关工作机构", .duty, .plan, "根据年度监督工作计划", "制订听取和审议专项工作报告的具体工作方案"⟩
theorem rule_40a96db71e92_14 (e : Evidence) :
    review check_40a96db71e92_14 e = .matched ↔ confirmed check_40a96db71e92_14 e :=
  matched_iff check_40a96db71e92_14 e
example : tests check_40a96db71e92_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第七十五条（节选）　有关专门委员会或者常务委员会有关工作机构应当根据年度监督工作计划，制订专题询问具体工作方案，
明列依据与办理记录核对
-/
def check_40a96db71e92_75 : Rule :=
  ⟨"有关专门委员会或者常务委员会有关工作机构", .duty, .plan, "根据年度监督工作计划", "制订专题询问具体工作方案"⟩
theorem rule_40a96db71e92_75 (e : Evidence) :
    review check_40a96db71e92_75 e = .matched ↔ confirmed check_40a96db71e92_75 e :=
  matched_iff check_40a96db71e92_75 e
example : tests check_40a96db71e92_75 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第二十条（节选）　本市按照国家关于扩大银行保险领域外资金融机构准入的规定，支持符合条件的外资机构依法开展银行卡清算业务，
明列依据与办理记录核对
-/
def check_2139762f0f55_20 : Rule :=
  ⟨"本市", .record, .rule, "按照国家关于扩大银行保险领域外资金融机构准入的规定", "支持符合条件的外资机构依法开展银行卡清算业务"⟩
theorem rule_2139762f0f55_20 (e : Evidence) :
    review check_2139762f0f55_20 e = .matched ↔ confirmed check_2139762f0f55_20 e :=
  matched_iff check_2139762f0f55_20 e
example : tests check_2139762f0f55_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第二十九条（节选）　教育行政部门按照国家规定完善校长任职资格标准体系和校长持证上岗制度，
明列依据与办理记录核对
-/
def check_92bcc0147d61_29 : Rule :=
  ⟨"教育行政部门", .record, .rule, "按照国家规定", "完善校长任职资格标准体系和校长持证上岗制度"⟩
theorem rule_92bcc0147d61_29 (e : Evidence) :
    review check_92bcc0147d61_29 e = .matched ↔ confirmed check_92bcc0147d61_29 e :=
  matched_iff check_92bcc0147d61_29 e
example : tests check_92bcc0147d61_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e
原文节选
第十条（节选）　农村集体经济组织及其所属农业生产经营单位，应当根据需要配备专职或者兼职技术人员，
实际情况和需要核对
-/
def check_d0c79d6bb059_10 : Rule :=
  ⟨"农村集体经济组织及其所属农业生产经营单位，", .duty, .need, "根据需要", "配备专职或者兼职技术人员"⟩
theorem rule_d0c79d6bb059_10 (e : Evidence) :
    review check_d0c79d6bb059_10 e = .matched ↔ confirmed check_d0c79d6bb059_10 e :=
  matched_iff check_d0c79d6bb059_10 e
example : tests check_d0c79d6bb059_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81
原文节选
第十四条（节选）　本市的归侨学生、归侨子女和华侨在国内的子女报考本市行政区域内非义务教育的各级各类学校，按照招生的有关规定，给予照顾。
明列依据与办理记录核对
-/
def check_5a30ec14cc75_14 : Rule :=
  ⟨"本市的归侨学生、归侨子女和华侨在国内的子女报考本市行政区域内非义务教育的各级各类学校，", .record, .rule, "按照招生的有关规定", "给予照顾"⟩
theorem rule_5a30ec14cc75_14 (e : Evidence) :
    review check_5a30ec14cc75_14 e = .matched ↔ confirmed check_5a30ec14cc75_14 e :=
  matched_iff check_5a30ec14cc75_14 e
example : tests check_5a30ec14cc75_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第八条（节选）　单位档案机构是各单位设置的档案馆、档案室、档案处、档案科，负责管理并且按照规定向综合档案馆和专门档案馆移交本单位的档案，
明列依据与办理记录核对
-/
def check_0a6927abf77a_8 : Rule :=
  ⟨"单位档案机构是各单位设置的档案馆、档案室、档案处、档案科，负责管理并且", .record, .rule, "按照规定", "向综合档案馆和专门档案馆移交本单位的档案"⟩
theorem rule_0a6927abf77a_8 (e : Evidence) :
    review check_0a6927abf77a_8 e = .matched ↔ confirmed check_0a6927abf77a_8 e :=
  matched_iff check_0a6927abf77a_8 e
example : tests check_0a6927abf77a_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第三十三条（节选）　用人单位安排残疾人就业的，按照规定享受岗位补贴和社会保险补贴。
明列依据与办理记录核对
-/
def check_d4c0b22ca88a_33 : Rule :=
  ⟨"用人单位安排残疾人就业的，", .record, .rule, "按照规定", "享受岗位补贴和社会保险补贴"⟩
theorem rule_d4c0b22ca88a_33 (e : Evidence) :
    review check_d4c0b22ca88a_33 e = .matched ↔ confirmed check_d4c0b22ca88a_33 e :=
  matched_iff check_d4c0b22ca88a_33 e
example : tests check_d4c0b22ca88a_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第一百一十条（节选）　摩托车（含轻便摩托车），动力装置驱动的三轮车、四轮车按照国家和本市机动车管理的相关规定执行。
明列依据与办理记录核对
-/
def check_b63be49b9f98_110 : Rule :=
  ⟨"摩托车（含轻便摩托车），动力装置驱动的三轮车、四轮车", .record, .rule, "按照国家和本市机动车管理的相关规定", "执行"⟩
theorem rule_b63be49b9f98_110 (e : Evidence) :
    review check_b63be49b9f98_110 e = .matched ↔ confirmed check_b63be49b9f98_110 e :=
  matched_iff check_b63be49b9f98_110 e
example : tests check_b63be49b9f98_110 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第二十条（节选）　新建、改建、扩建跨河、穿河、临河、穿堤的桥梁、码头、道路、渡口、管道、缆线和取水、排水等工程设施，按照《防洪法》第二十七条的规定执行。
明列依据与办理记录核对
-/
def check_48a8b1488034_20 : Rule :=
  ⟨"新建、改建、扩建跨河、穿河、临河、穿堤的桥梁、码头、道路、渡口、管道、缆线和取水、排水等工程设施，", .record, .rule, "按照《防洪法》第二十七条的规定", "执行"⟩
theorem rule_48a8b1488034_20 (e : Evidence) :
    review check_48a8b1488034_20 e = .matched ↔ confirmed check_48a8b1488034_20 e :=
  matched_iff check_48a8b1488034_20 e
example : tests check_48a8b1488034_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第八条（节选）　本市各级人民代表大会少数民族代表的选举，依照《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和本市有关规定执行。
明列依据与办理记录核对
-/
def check_3a418b23f3a3_8 : Rule :=
  ⟨"本市各级人民代表大会少数民族代表的选举，", .record, .rule, "依照《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和本市有关规定", "执行"⟩
theorem rule_3a418b23f3a3_8 (e : Evidence) :
    review check_3a418b23f3a3_8 e = .matched ↔ confirmed check_3a418b23f3a3_8 e :=
  matched_iff check_3a418b23f3a3_8 e
example : tests check_3a418b23f3a3_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第五十九条（节选）　按照环境卫生设施建设定额指标和设置标准配套建设的环境卫生设施，
明列依据与办理记录核对
-/
def check_eece1816ecf7_59 : Rule :=
  ⟨"", .record, .standard, "按照环境卫生设施建设定额指标和设置标准", "配套建设的环境卫生设施"⟩
theorem rule_eece1816ecf7_59 (e : Evidence) :
    review check_eece1816ecf7_59 e = .matched ↔ confirmed check_eece1816ecf7_59 e :=
  matched_iff check_eece1816ecf7_59 e
example : tests check_eece1816ecf7_59 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第七条（节选）　建设单位在新建、改建、扩建建筑工程中，承担按照建筑绿色发展要求进行建设的责任，
明列依据与办理记录核对
-/
def check_869b4067cc8c_7 : Rule :=
  ⟨"建设单位在新建、改建、扩建建筑工程中，承担", .record, .requirement, "按照建筑绿色发展要求", "进行建设的责任"⟩
theorem rule_869b4067cc8c_7 (e : Evidence) :
    review check_869b4067cc8c_7 e = .matched ↔ confirmed check_869b4067cc8c_7 e :=
  matched_iff check_869b4067cc8c_7 e
example : tests check_869b4067cc8c_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第九条（节选）　勘察单位应当按照法律法规和工程建设强制性标准开展勘察工作，
明列依据与办理记录核对
-/
def check_635dcb8af2d1_9 : Rule :=
  ⟨"勘察单位", .duty, .standard, "按照法律法规和工程建设强制性标准", "开展勘察工作"⟩
theorem rule_635dcb8af2d1_9 (e : Evidence) :
    review check_635dcb8af2d1_9 e = .matched ↔ confirmed check_635dcb8af2d1_9 e :=
  matched_iff check_635dcb8af2d1_9 e
example : tests check_635dcb8af2d1_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第十条（节选）　设计单位应当按照法律法规和工程建设强制性标准开展设计工作，
明列依据与办理记录核对
-/
def check_635dcb8af2d1_10 : Rule :=
  ⟨"设计单位", .duty, .standard, "按照法律法规和工程建设强制性标准", "开展设计工作"⟩
theorem rule_635dcb8af2d1_10 (e : Evidence) :
    review check_635dcb8af2d1_10 e = .matched ↔ confirmed check_635dcb8af2d1_10 e :=
  matched_iff check_635dcb8af2d1_10 e
example : tests check_635dcb8af2d1_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第十七条（节选）　农村地区可以根据需要建立为本乡、镇村民服务的公益性骨灰堂。
明列依据与可选行为核对
-/
def check_fcc798a40ffb_17 : Rule :=
  ⟨"农村地区", .option, .need, "根据需要", "建立为本乡、镇村民服务的公益性骨灰堂"⟩
theorem rule_fcc798a40ffb_17 (e : Evidence) :
    review check_fcc798a40ffb_17 e = .matched ↔ confirmed check_fcc798a40ffb_17 e :=
  matched_iff check_fcc798a40ffb_17 e
example : tests check_fcc798a40ffb_17 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第四条（节选）　街道办事处根据所在区人民政府的要求，开展本辖区内有关的水污染防治工作。
明列依据与办理记录核对
-/
def check_c07088b7d566_4 : Rule :=
  ⟨"街道办事处", .record, .requirement, "根据所在区人民政府的要求", "开展本辖区内有关的水污染防治工作"⟩
theorem rule_c07088b7d566_4 (e : Evidence) :
    review check_c07088b7d566_4 e = .matched ↔ confirmed check_c07088b7d566_4 e :=
  matched_iff check_c07088b7d566_4 e
example : tests check_c07088b7d566_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第三十二条（节选）　本市按照国家有关循环经济和清洁生产的要求推动工业园区建设，
明列依据与办理记录核对
-/
def check_c07088b7d566_32 : Rule :=
  ⟨"本市", .record, .requirement, "按照国家有关循环经济和清洁生产的要求", "推动工业园区建设"⟩
theorem rule_c07088b7d566_32 (e : Evidence) :
    review check_c07088b7d566_32 e = .matched ↔ confirmed check_c07088b7d566_32 e :=
  matched_iff check_c07088b7d566_32 e
example : tests check_c07088b7d566_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第十六条（节选）　建设水工程，依照《中华人民共和国水法》及相关法律、法规的规定执行。
明列依据与办理记录核对
-/
def check_67ba9cb96090_16 : Rule :=
  ⟨"建设水工程，", .record, .rule, "依照《中华人民共和国水法》及相关法律、法规的规定", "执行"⟩
theorem rule_67ba9cb96090_16 (e : Evidence) :
    review check_67ba9cb96090_16 e = .matched ↔ confirmed check_67ba9cb96090_16 e :=
  matched_iff check_67ba9cb96090_16 e
example : tests check_67ba9cb96090_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第七条（节选）　外国的组织或者个人在本市从事测绘活动的，依照《中华人民共和国测绘法》规定执行。
明列依据与办理记录核对
-/
def check_c48ba73bd3a9_7 : Rule :=
  ⟨"外国的组织或者个人在本市从事测绘活动的，", .record, .rule, "依照《中华人民共和国测绘法》规定", "执行"⟩
theorem rule_c48ba73bd3a9_7 (e : Evidence) :
    review check_c48ba73bd3a9_7 e = .matched ↔ confirmed check_c48ba73bd3a9_7 e :=
  matched_iff check_c48ba73bd3a9_7 e
example : tests check_c48ba73bd3a9_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第十条（节选）　物业服务人应当按照要求服从政府统一指挥，
明列依据与办理记录核对
-/
def check_f6387d871123_10 : Rule :=
  ⟨"物业服务人", .duty, .requirement, "按照要求", "服从政府统一指挥"⟩
theorem rule_f6387d871123_10 (e : Evidence) :
    review check_f6387d871123_10 e = .matched ↔ confirmed check_f6387d871123_10 e :=
  matched_iff check_f6387d871123_10 e
example : tests check_f6387d871123_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第十条（节选）　国家机关、企事业单位、社会团体、驻京部队、居民委员会、村民委员会，应当按照《中华人民共和国献血法》的规定，动员组织本单位或者本居住区的健康适龄个人自愿参加献血。
明列依据与办理记录核对
-/
def check_04091771d681_10 : Rule :=
  ⟨"国家机关、企事业单位、社会团体、驻京部队、居民委员会、村民委员会，", .duty, .rule, "按照《中华人民共和国献血法》的规定", "动员组织本单位或者本居住区的健康适龄个人自愿参加献血"⟩
theorem rule_04091771d681_10 (e : Evidence) :
    review check_04091771d681_10 e = .matched ↔ confirmed check_04091771d681_10 e :=
  matched_iff check_04091771d681_10 e
example : tests check_04091771d681_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第四十四条（节选）　本市根据生态涵养区的功能定位和发展需要，加强专业人才配备与培训，
实际情况和需要核对
-/
def check_3c0366df0d92_44 : Rule :=
  ⟨"本市", .record, .need, "根据生态涵养区的功能定位和发展需要", "加强专业人才配备与培训"⟩
theorem rule_3c0366df0d92_44 (e : Evidence) :
    review check_3c0366df0d92_44 e = .matched ↔ confirmed check_3c0366df0d92_44 e :=
  matched_iff check_3c0366df0d92_44 e
example : tests check_3c0366df0d92_44 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第十四条（节选）　市农业农村、园林绿化部门可以根据需要建立种质资源库（圃）、种质资源保护区、种质资源保护地，
明列依据与可选行为核对
-/
def check_ea7d5f1b9db0_14 : Rule :=
  ⟨"市农业农村、园林绿化部门", .option, .need, "根据需要", "建立种质资源库（圃）、种质资源保护区、种质资源保护地"⟩
theorem rule_ea7d5f1b9db0_14 (e : Evidence) :
    review check_ea7d5f1b9db0_14 e = .matched ↔ confirmed check_ea7d5f1b9db0_14 e :=
  matched_iff check_ea7d5f1b9db0_14 e
example : tests check_ea7d5f1b9db0_14 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第四条（节选）　本市根据经济社会发展水平和精神卫生工作需要，建立精神卫生工作经费保障制度，
实际情况和需要核对
-/
def check_20a816d10e6c_4 : Rule :=
  ⟨"本市", .record, .need, "根据经济社会发展水平和精神卫生工作需要", "建立精神卫生工作经费保障制度"⟩
theorem rule_20a816d10e6c_4 (e : Evidence) :
    review check_20a816d10e6c_4 e = .matched ↔ confirmed check_20a816d10e6c_4 e :=
  matched_iff check_20a816d10e6c_4 e
example : tests check_20a816d10e6c_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第十六条（节选）　本市依照北京城市总体规划，建设绿化隔离地区，
明列依据与办理记录核对
-/
def check_0073d439641f_16 : Rule :=
  ⟨"本市", .record, .plan, "依照北京城市总体规划", "建设绿化隔离地区"⟩
theorem rule_0073d439641f_16 (e : Evidence) :
    review check_0073d439641f_16 e = .matched ↔ confirmed check_0073d439641f_16 e :=
  matched_iff check_0073d439641f_16 e
example : tests check_0073d439641f_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118
原文节选
第十六条（节选）　因见义勇为牺牲的，其抚恤按照国家有关因公（工）死亡规定办理；
明列依据与办理记录核对
-/
def check_3a47361a5cba_16 : Rule :=
  ⟨"因见义勇为牺牲的，其抚恤", .record, .rule, "按照国家有关因公（工）死亡规定", "办理"⟩
theorem rule_3a47361a5cba_16 (e : Evidence) :
    review check_3a47361a5cba_16 e = .matched ↔ confirmed check_3a47361a5cba_16 e :=
  matched_iff check_3a47361a5cba_16 e
example : tests check_3a47361a5cba_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第十二条（节选）　市野生动物主管部门根据全市野生动物及其栖息地保护规划，编制并公布本市野生动物重要栖息地名录，
明列依据与办理记录核对
-/
def check_57c160480a31_12 : Rule :=
  ⟨"市野生动物主管部门", .record, .plan, "根据全市野生动物及其栖息地保护规划", "编制并公布本市野生动物重要栖息地名录"⟩
theorem rule_57c160480a31_12 (e : Evidence) :
    review check_57c160480a31_12 e = .matched ↔ confirmed check_57c160480a31_12 e :=
  matched_iff check_57c160480a31_12 e
example : tests check_57c160480a31_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《北京经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb
原文节选
第六条（节选）　投资者可以按照开发区的规划，依法投资开发成片土地。
明列依据与可选行为核对
-/
def check_a4db9d566f2a_6 : Rule :=
  ⟨"投资者", .option, .plan, "按照开发区的规划", "依法投资开发成片土地"⟩
theorem rule_a4db9d566f2a_6 (e : Evidence) :
    review check_a4db9d566f2a_6 e = .matched ↔ confirmed check_a4db9d566f2a_6 e :=
  matched_iff check_a4db9d566f2a_6 e
example : tests check_a4db9d566f2a_6 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
