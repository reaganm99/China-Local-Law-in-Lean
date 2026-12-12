import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文节选
第二十一条（节选）　延安革命遗址修缮保护工程的勘察设计单位、施工单位，应当执行国家有关文物修缮保护工程管理的规定，
规定要求核对
-/
def check_da67c7d32c61_21 : Rule := ⟨.provisions, "延安革命遗址修缮保护工程的勘察设计单位、施工单位，", "执行", "国家有关文物修缮保护工程管理的规定", []⟩
theorem rule_da67c7d32c61_21 (e : Evidence) :
    review check_da67c7d32c61_21 e = .unmet ↔ gap check_da67c7d32c61_21 e :=
  gap_iff check_da67c7d32c61_21 e
example : tests check_da67c7d32c61_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第三十条（节选）　在乡、村庄规划区内，建设基础设施、公共设施和企业生产经营性设施，应当符合乡村规划，
规划方案核对
-/
def check_8cf4d2f42fa4_30 : Rule := ⟨.planning, "在乡、村庄规划区内，建设基础设施、公共设施和企业生产经营性设施，", "符合", "乡村规划", []⟩
theorem rule_8cf4d2f42fa4_30 (e : Evidence) :
    review check_8cf4d2f42fa4_30 e = .unmet ↔ gap check_8cf4d2f42fa4_30 e :=
  gap_iff check_8cf4d2f42fa4_30 e
example : tests check_8cf4d2f42fa4_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第三条（节选）　人力资源市场活动应当遵循合法、公平、诚实信用的原则。
并列原则核对
-/
def check_0d5e7ec4a0ea_3 : Rule := ⟨.principles, "人力资源市场活动", "遵循", "合法", ["公平", "诚实信用"]⟩
theorem rule_0d5e7ec4a0ea_3 (e : Evidence) :
    review check_0d5e7ec4a0ea_3 e = .unmet ↔ gap check_0d5e7ec4a0ea_3 e :=
  gap_iff check_0d5e7ec4a0ea_3 e
example : tests check_0d5e7ec4a0ea_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第二十九条（节选）　人力资源流动，应当遵守法律法规对服务期、从业限制、保密等人员流动的有关规定，
规定要求核对
-/
def check_0d5e7ec4a0ea_29 : Rule := ⟨.provisions, "人力资源流动，", "遵守", "法律法规对服务期、从业限制、保密等人员流动的有关规定", []⟩
theorem rule_0d5e7ec4a0ea_29 (e : Evidence) :
    review check_0d5e7ec4a0ea_29 e = .unmet ↔ gap check_0d5e7ec4a0ea_29 e :=
  gap_iff check_0d5e7ec4a0ea_29 e
example : tests check_0d5e7ec4a0ea_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第三十三条（节选）　举办大型现场招聘会，应当符合《大型群众性活动安全管理条例》等法律法规的规定。
规定要求核对
-/
def check_0d5e7ec4a0ea_33 : Rule := ⟨.provisions, "举办大型现场招聘会，", "符合", "《大型群众性活动安全管理条例》等法律法规的规定", []⟩
theorem rule_0d5e7ec4a0ea_33 (e : Evidence) :
    review check_0d5e7ec4a0ea_33 e = .unmet ↔ gap check_0d5e7ec4a0ea_33 e :=
  gap_iff check_0d5e7ec4a0ea_33 e
example : tests check_0d5e7ec4a0ea_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文节选
第四条（节选）　集体协商、签订集体合同应当遵循平等合作、协商一致的原则，
并列原则核对
-/
def check_2ad3164c83ee_4 : Rule := ⟨.principles, "集体协商、签订集体合同", "遵循", "平等合作", ["协商一致"]⟩
theorem rule_2ad3164c83ee_4 (e : Evidence) :
    review check_2ad3164c83ee_4 e = .unmet ↔ gap check_2ad3164c83ee_4 e :=
  gap_iff check_2ad3164c83ee_4 e
example : tests check_2ad3164c83ee_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省体育场馆管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128435b1e02d3
原文节选
第十二条（节选）　其他经营性体育场馆的管理、收费和服务应当遵守国家和省的有关规定。
规定要求核对
-/
def check_cbecf423e4da_12 : Rule := ⟨.provisions, "其他经营性体育场馆的管理、收费和服务", "遵守", "国家和省的有关规定", []⟩
theorem rule_cbecf423e4da_12 (e : Evidence) :
    review check_cbecf423e4da_12 e = .unmet ↔ gap check_cbecf423e4da_12 e :=
  gap_iff check_cbecf423e4da_12 e
example : tests check_cbecf423e4da_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第二十一条（节选）　科技成果转化专业服务机构提供服务，应当遵循公正、客观的原则，
并列原则核对
-/
def check_5ca6a00e416d_21 : Rule := ⟨.principles, "科技成果转化专业服务机构提供服务，", "遵循", "公正", ["客观"]⟩
theorem rule_5ca6a00e416d_21 (e : Evidence) :
    review check_5ca6a00e416d_21 e = .unmet ↔ gap check_5ca6a00e416d_21 e :=
  gap_iff check_5ca6a00e416d_21 e
example : tests check_5ca6a00e416d_21 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第十一条（节选）　开展全民健身活动应当坚持科学、文明、自愿、安全的原则，
并列原则核对
-/
def check_754ec10b081f_11 : Rule := ⟨.principles, "开展全民健身活动", "坚持", "科学", ["文明", "自愿", "安全"]⟩
theorem rule_754ec10b081f_11 (e : Evidence) :
    review check_754ec10b081f_11 e = .unmet ↔ gap check_754ec10b081f_11 e :=
  gap_iff check_754ec10b081f_11 e
example : tests check_754ec10b081f_11 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第二十四条（节选）　公共体育设施的规划和建设应当遵循统筹协调、城乡兼顾、合理布局、安全规范和方便群众的原则。
并列原则核对
-/
def check_754ec10b081f_24 : Rule := ⟨.principles, "公共体育设施的规划和建设", "遵循", "统筹协调", ["城乡兼顾", "合理布局", "安全规范和方便群众"]⟩
theorem rule_754ec10b081f_24 (e : Evidence) :
    review check_754ec10b081f_24 e = .unmet ↔ gap check_754ec10b081f_24 e :=
  gap_iff check_754ec10b081f_24 e
example : tests check_754ec10b081f_24 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第二十五条（节选）　全民健身设施的建设和安装，应当符合国家体育设施建设标准、有关质量标准、安全标准和无障碍环境建设标准，
标准规范核对
-/
def check_754ec10b081f_25 : Rule := ⟨.technical, "全民健身设施的建设和安装，", "符合", "国家体育设施建设标准、有关质量标准、安全标准和无障碍环境建设标准", []⟩
theorem rule_754ec10b081f_25 (e : Evidence) :
    review check_754ec10b081f_25 e = .unmet ↔ gap check_754ec10b081f_25 e :=
  gap_iff check_754ec10b081f_25 e
example : tests check_754ec10b081f_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第十二条（节选）　公路建设应当符合公路发展规划要求和公路工程技术标准，
标准规范核对
-/
def check_d932bb9df816_12 : Rule := ⟨.technical, "公路建设", "符合", "公路发展规划要求和公路工程技术标准", []⟩
theorem rule_d932bb9df816_12 (e : Evidence) :
    review check_d932bb9df816_12 e = .unmet ↔ gap check_d932bb9df816_12 e :=
  gap_iff check_d932bb9df816_12 e
example : tests check_d932bb9df816_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第二十条（节选）　新建、改建的铁路、水利、电力、通讯、油气管线等设施与公路交叉时，交叉工程应当符合公路工程技术标准，
标准规范核对
-/
def check_d932bb9df816_20 : Rule := ⟨.technical, "新建、改建的铁路、水利、电力、通讯、油气管线等设施与公路交叉时，交叉工程", "符合", "公路工程技术标准", []⟩
theorem rule_d932bb9df816_20 (e : Evidence) :
    review check_d932bb9df816_20 e = .unmet ↔ gap check_d932bb9df816_20 e :=
  gap_iff check_d932bb9df816_20 e
example : tests check_d932bb9df816_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第五十五条（节选）　收费公路服务区的设置应当遵循统筹规划、合理布局、功能完善、适度超前的原则。
并列原则核对
-/
def check_d932bb9df816_55 : Rule := ⟨.principles, "收费公路服务区的设置", "遵循", "统筹规划", ["合理布局", "功能完善", "适度超前"]⟩
theorem rule_d932bb9df816_55 (e : Evidence) :
    review check_d932bb9df816_55 e = .unmet ↔ gap check_d932bb9df816_55 e :=
  gap_iff check_d932bb9df816_55 e
example : tests check_d932bb9df816_55 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第三十四条（节选）　入住养老机构的老年人及其代理人应当遵守养老机构的规章制度，
规定要求核对
-/
def check_a2b3d4085241_34 : Rule := ⟨.provisions, "入住养老机构的老年人及其代理人", "遵守", "养老机构的规章制度", []⟩
theorem rule_a2b3d4085241_34 (e : Evidence) :
    review check_a2b3d4085241_34 e = .unmet ↔ gap check_a2b3d4085241_34 e :=
  gap_iff check_a2b3d4085241_34 e
example : tests check_a2b3d4085241_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fd008a6c790a
原文节选
第四条（节选）　农业机械的使用和管理应当遵循因地制宜、方便生产、提高效率、确保安全和推广农业机械新技术、提高农业机械社会化服务水平的原则。
并列原则核对
-/
def check_711a5c838513_4 : Rule := ⟨.principles, "农业机械的使用和管理", "遵循", "因地制宜", ["方便生产", "提高效率", "确保安全和推广农业机械新技术", "提高农业机械社会化服务水平"]⟩
theorem rule_711a5c838513_4 (e : Evidence) :
    review check_711a5c838513_4 e = .unmet ↔ gap check_711a5c838513_4 e :=
  gap_iff check_711a5c838513_4 e
example : tests check_711a5c838513_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fd008a6c790a
原文节选
第十四条（节选）　农业机械销售单位和个人必须执行国家价格管理的规定，
规定要求核对
-/
def check_711a5c838513_14 : Rule := ⟨.provisions, "农业机械销售单位和个人", "执行", "国家价格管理的规定", []⟩
theorem rule_711a5c838513_14 (e : Evidence) :
    review check_711a5c838513_14 e = .unmet ↔ gap check_711a5c838513_14 e :=
  gap_iff check_711a5c838513_14 e
example : tests check_711a5c838513_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第四条（节选）　出租汽车客运应当遵循统一管理、合法经营、公平竞争、诚信文明、安全运行、方便公众的原则。
并列原则核对
-/
def check_10a1aa0ae19d_4 : Rule := ⟨.principles, "出租汽车客运", "遵循", "统一管理", ["合法经营", "公平竞争", "诚信文明", "安全运行", "方便公众"]⟩
theorem rule_10a1aa0ae19d_4 (e : Evidence) :
    review check_10a1aa0ae19d_4 e = .unmet ↔ gap check_10a1aa0ae19d_4 e :=
  gap_iff check_10a1aa0ae19d_4 e
example : tests check_10a1aa0ae19d_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省医疗纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fd0c4b63b0a
原文节选
第十二条（节选）　新闻媒体报道医疗纠纷，应当遵守有关法律、法规的规定，
规定要求核对
-/
def check_de60116f8dbe_12 : Rule := ⟨.provisions, "新闻媒体报道医疗纠纷，", "遵守", "有关法律、法规的规定", []⟩
theorem rule_de60116f8dbe_12 (e : Evidence) :
    review check_de60116f8dbe_12 e = .unmet ↔ gap check_de60116f8dbe_12 e :=
  gap_iff check_de60116f8dbe_12 e
example : tests check_de60116f8dbe_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省医疗纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fd0c4b63b0a
原文节选
第十四条（节选）　处理医疗纠纷，应当遵守有关法律、行政法规的规定，
规定要求核对
-/
def check_de60116f8dbe_14 : Rule := ⟨.provisions, "处理医疗纠纷，", "遵守", "有关法律、行政法规的规定", []⟩
theorem rule_de60116f8dbe_14 (e : Evidence) :
    review check_de60116f8dbe_14 e = .unmet ↔ gap check_de60116f8dbe_14 e :=
  gap_iff check_de60116f8dbe_14 e
example : tests check_de60116f8dbe_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省医疗纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fd0c4b63b0a
原文节选
第十七条（节选）　设立医疗纠纷人民调解委员会，应当遵守《中华人民共和国人民调解法》的规定，
规定要求核对
-/
def check_de60116f8dbe_17 : Rule := ⟨.provisions, "设立医疗纠纷人民调解委员会，", "遵守", "《中华人民共和国人民调解法》的规定", []⟩
theorem rule_de60116f8dbe_17 (e : Evidence) :
    review check_de60116f8dbe_17 e = .unmet ↔ gap check_de60116f8dbe_17 e :=
  gap_iff check_de60116f8dbe_17 e
example : tests check_de60116f8dbe_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第十一条（节选）　在华山风景名胜区及其外围保护地带开展建设、保护、利用和管理等相关活动，应当遵守华山风景名胜区规划。
规划方案核对
-/
def check_c4b4f35d218b_11 : Rule := ⟨.planning, "在华山风景名胜区及其外围保护地带开展建设、保护、利用和管理等相关活动，", "遵守", "华山风景名胜区规划", []⟩
theorem rule_c4b4f35d218b_11 (e : Evidence) :
    review check_c4b4f35d218b_11 e = .unmet ↔ gap check_c4b4f35d218b_11 e :=
  gap_iff check_c4b4f35d218b_11 e
example : tests check_c4b4f35d218b_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第十七条（节选）　华山风景名胜区及其外围保护地带的村（居）民住宅和乡村公共设施建设，应当符合华山风景名胜区规划要求，
规划方案核对
-/
def check_c4b4f35d218b_17 : Rule := ⟨.planning, "华山风景名胜区及其外围保护地带的村（居）民住宅和乡村公共设施建设，", "符合", "华山风景名胜区规划要求", []⟩
theorem rule_c4b4f35d218b_17 (e : Evidence) :
    review check_c4b4f35d218b_17 e = .unmet ↔ gap check_c4b4f35d218b_17 e :=
  gap_iff check_c4b4f35d218b_17 e
example : tests check_c4b4f35d218b_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第二十一条（节选）　历史文化名城、名镇、名村，以及历史文化街区、历史地段和传统村落保护规划应当符合国土空间总体规划、乡村振兴战略规划的要求，
规划方案核对
-/
def check_d3e0ed22b841_21 : Rule := ⟨.planning, "历史文化名城、名镇、名村，以及历史文化街区、历史地段和传统村落保护规划", "符合", "国土空间总体规划、乡村振兴战略规划的要求", []⟩
theorem rule_d3e0ed22b841_21 (e : Evidence) :
    review check_d3e0ed22b841_21 e = .unmet ↔ gap check_d3e0ed22b841_21 e :=
  gap_iff check_d3e0ed22b841_21 e
example : tests check_d3e0ed22b841_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第三十条（节选）　在历史文化名城、名镇、名村，以及历史文化街区、历史地段、历史建筑和传统村落保护范围内从事建设活动，应当符合保护规划和保护方案的要求，
规定要求核对
-/
def check_d3e0ed22b841_30 : Rule := ⟨.provisions, "在历史文化名城、名镇、名村，以及历史文化街区、历史地段、历史建筑和传统村落保护范围内从事建设活动，", "符合", "保护规划和保护方案的要求", []⟩
theorem rule_d3e0ed22b841_30 (e : Evidence) :
    review check_d3e0ed22b841_30 e = .unmet ↔ gap check_d3e0ed22b841_30 e :=
  gap_iff check_d3e0ed22b841_30 e
example : tests check_d3e0ed22b841_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第三十二条（节选）　在历史文化街区、历史地段、历史文化名镇、名村、传统村落建设控制地带内新建建（构）筑物，应当符合保护规划确定的建设控制要求。
规定要求核对
-/
def check_d3e0ed22b841_32 : Rule := ⟨.provisions, "在历史文化街区、历史地段、历史文化名镇、名村、传统村落建设控制地带内新建建（构）筑物，", "符合", "保护规划确定的建设控制要求", []⟩
theorem rule_d3e0ed22b841_32 (e : Evidence) :
    review check_d3e0ed22b841_32 e = .unmet ↔ gap check_d3e0ed22b841_32 e :=
  gap_iff check_d3e0ed22b841_32 e
example : tests check_d3e0ed22b841_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第七条（节选）　认捐、认养应当遵循自愿、公益和有利于保护的原则，
并列原则核对
-/
def check_b81869629ec6_7 : Rule := ⟨.principles, "认捐、认养", "遵循", "自愿", ["公益和有利于保护"]⟩
theorem rule_b81869629ec6_7 (e : Evidence) :
    review check_b81869629ec6_7 e = .unmet ↔ gap check_b81869629ec6_7 e :=
  gap_iff check_b81869629ec6_7 e
example : tests check_b81869629ec6_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第三十二条（节选）　利用古树名木资源应当遵循保护优先、科学适度、可持续的原则，
并列原则核对
-/
def check_b81869629ec6_32 : Rule := ⟨.principles, "利用古树名木资源", "遵循", "保护优先", ["科学适度", "可持续"]⟩
theorem rule_b81869629ec6_32 (e : Evidence) :
    review check_b81869629ec6_32 e = .unmet ↔ gap check_b81869629ec6_32 e :=
  gap_iff check_b81869629ec6_32 e
example : tests check_b81869629ec6_32 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第三十七条（节选）　地质灾害治理工程的勘查、设计、施工和监理单位应当符合国家法律法规的规定，
规定要求核对
-/
def check_370b732889c7_37 : Rule := ⟨.provisions, "地质灾害治理工程的勘查、设计、施工和监理单位", "符合", "国家法律法规的规定", []⟩
theorem rule_370b732889c7_37 (e : Evidence) :
    review check_370b732889c7_37 e = .unmet ↔ gap check_370b732889c7_37 e :=
  gap_iff check_370b732889c7_37 e
example : tests check_370b732889c7_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第十一条（节选）　城乡供水工程建设项目应当符合城乡供水发展规划，
规划方案核对
-/
def check_d676c5667999_11 : Rule := ⟨.planning, "城乡供水工程建设项目", "符合", "城乡供水发展规划", []⟩
theorem rule_d676c5667999_11 (e : Evidence) :
    review check_d676c5667999_11 e = .unmet ↔ gap check_d676c5667999_11 e :=
  gap_iff check_d676c5667999_11 e
example : tests check_d676c5667999_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第十二条（节选）　城乡供水工程的设计、施工应当符合国家及本省技术标准和规范，
规定要求核对
-/
def check_d676c5667999_12 : Rule := ⟨.provisions, "城乡供水工程的设计、施工", "符合", "国家及本省技术标准和规范", []⟩
theorem rule_d676c5667999_12 (e : Evidence) :
    review check_d676c5667999_12 e = .unmet ↔ gap check_d676c5667999_12 e :=
  gap_iff check_d676c5667999_12 e
example : tests check_d676c5667999_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第十六条（节选）　自备水源工程供水，应当符合法律法规及国家、省相关技术规范的要求。
规定要求核对
-/
def check_d676c5667999_16 : Rule := ⟨.provisions, "自备水源工程供水，", "符合", "法律法规及国家、省相关技术规范的要求", []⟩
theorem rule_d676c5667999_16 (e : Evidence) :
    review check_d676c5667999_16 e = .unmet ↔ gap check_d676c5667999_16 e :=
  gap_iff check_d676c5667999_16 e
example : tests check_d676c5667999_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第三条（节选）　制定和实施城乡规划，应当遵循城乡统筹、因地制宜、合理布局、节约土地、集约发展和先规划后建设的原则，
并列原则核对
-/
def check_ec7ce2025d74_3 : Rule := ⟨.principles, "制定和实施城乡规划，", "遵循", "城乡统筹", ["因地制宜", "合理布局", "节约土地", "集约发展和先规划后建设"]⟩
theorem rule_ec7ce2025d74_3 (e : Evidence) :
    review check_ec7ce2025d74_3 e = .unmet ↔ gap check_ec7ce2025d74_3 e :=
  gap_iff check_ec7ce2025d74_3 e
example : tests check_ec7ce2025d74_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第七条（节选）　省域交通、水资源开发利用、生态环境保护等专项规划的编制应当符合省域城镇体系规划。
规划方案核对
-/
def check_ec7ce2025d74_7 : Rule := ⟨.planning, "省域交通、水资源开发利用、生态环境保护等专项规划的编制", "符合", "省域城镇体系规划", []⟩
theorem rule_ec7ce2025d74_7 (e : Evidence) :
    review check_ec7ce2025d74_7 e = .unmet ↔ gap check_ec7ce2025d74_7 e :=
  gap_iff check_ec7ce2025d74_7 e
example : tests check_ec7ce2025d74_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第二十八条（节选）　各类开发区、产业园区、城镇新区的设立，应当符合城镇体系规划和城市、镇的总体规划，
规划方案核对
-/
def check_ec7ce2025d74_28 : Rule := ⟨.planning, "各类开发区、产业园区、城镇新区的设立，", "符合", "城镇体系规划和城市、镇的总体规划", []⟩
theorem rule_ec7ce2025d74_28 (e : Evidence) :
    review check_ec7ce2025d74_28 e = .unmet ↔ gap check_ec7ce2025d74_28 e :=
  gap_iff check_ec7ce2025d74_28 e
example : tests check_ec7ce2025d74_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第十九条（节选）　集贸市场和临时便民摊点的经营者应当遵守食品安全卫生、环境卫生、消防、公共安全等管理规定。
规定要求核对
-/
def check_36bb073df22f_19 : Rule := ⟨.provisions, "集贸市场和临时便民摊点的经营者", "遵守", "食品安全卫生、环境卫生、消防、公共安全等管理规定", []⟩
theorem rule_36bb073df22f_19 (e : Evidence) :
    review check_36bb073df22f_19 e = .unmet ↔ gap check_36bb073df22f_19 e :=
  gap_iff check_36bb073df22f_19 e
example : tests check_36bb073df22f_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第二十四条（节选）　公共停车场和专用停车场的设计方案，应当符合国家和本省停车场的设置标准和设计规范。
标准规范核对
-/
def check_36bb073df22f_24 : Rule := ⟨.technical, "公共停车场和专用停车场的设计方案，", "符合", "国家和本省停车场的设置标准和设计规范", []⟩
theorem rule_36bb073df22f_24 (e : Evidence) :
    review check_36bb073df22f_24 e = .unmet ↔ gap check_36bb073df22f_24 e :=
  gap_iff check_36bb073df22f_24 e
example : tests check_36bb073df22f_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第四十一条（节选）　在城市滨水区域活动应当遵守有关安全管理规定，
规定要求核对
-/
def check_36bb073df22f_41 : Rule := ⟨.provisions, "在城市滨水区域活动", "遵守", "有关安全管理规定", []⟩
theorem rule_36bb073df22f_41 (e : Evidence) :
    review check_36bb073df22f_41 e = .unmet ↔ gap check_36bb073df22f_41 e :=
  gap_iff check_36bb073df22f_41 e
example : tests check_36bb073df22f_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第三十五条（节选）　地下管线综合管廊的规划和建设应当符合国土空间总体规划，
规划方案核对
-/
def check_9243aba48f93_35 : Rule := ⟨.planning, "地下管线综合管廊的规划和建设", "符合", "国土空间总体规划", []⟩
theorem rule_9243aba48f93_35 (e : Evidence) :
    review check_9243aba48f93_35 e = .unmet ↔ gap check_9243aba48f93_35 e :=
  gap_iff check_9243aba48f93_35 e
example : tests check_9243aba48f93_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第四十六条（节选）　地下管线产权、管理单位建立各自地下管线信息系统时，应当符合本省规定的信息标准和要求，
规定要求核对
-/
def check_9243aba48f93_46 : Rule := ⟨.provisions, "地下管线产权、管理单位建立各自地下管线信息系统时，", "符合", "本省规定的信息标准和要求", []⟩
theorem rule_9243aba48f93_46 (e : Evidence) :
    review check_9243aba48f93_46 e = .unmet ↔ gap check_9243aba48f93_46 e :=
  gap_iff check_9243aba48f93_46 e
example : tests check_9243aba48f93_46 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第五十五条（节选）　地下管线地理信息库数据的共享和开发应用，应当符合国家和本地有关数据安全、保密等管理规定。
规定要求核对
-/
def check_9243aba48f93_55 : Rule := ⟨.provisions, "地下管线地理信息库数据的共享和开发应用，", "符合", "国家和本地有关数据安全、保密等管理规定", []⟩
theorem rule_9243aba48f93_55 (e : Evidence) :
    review check_9243aba48f93_55 e = .unmet ↔ gap check_9243aba48f93_55 e :=
  gap_iff check_9243aba48f93_55 e
example : tests check_9243aba48f93_55 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第三十一条（节选）　住宅用房的租赁，应当执行国家和房屋所在地城市人民政府有关租赁的规定。
规定要求核对
-/
def check_08a127f5685d_31 : Rule := ⟨.provisions, "住宅用房的租赁，", "执行", "国家和房屋所在地城市人民政府有关租赁的规定", []⟩
theorem rule_08a127f5685d_31 (e : Evidence) :
    review check_08a127f5685d_31 e = .unmet ↔ gap check_08a127f5685d_31 e :=
  gap_iff check_08a127f5685d_31 e
example : tests check_08a127f5685d_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第四十一条（节选）　房地产价格评估应当遵循公正、公平、公开的原则，
并列原则核对
-/
def check_08a127f5685d_41 : Rule := ⟨.principles, "房地产价格评估", "遵循", "公正", ["公平", "公开"]⟩
theorem rule_08a127f5685d_41 (e : Evidence) :
    review check_08a127f5685d_41 e = .unmet ↔ gap check_08a127f5685d_41 e :=
  gap_iff check_08a127f5685d_41 e
example : tests check_08a127f5685d_41 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第十条（节选）　城镇绿地系统专项规划应当符合城镇国土空间总体规划。
规划方案核对
-/
def check_71781dd3b785_10 : Rule := ⟨.planning, "城镇绿地系统专项规划", "符合", "城镇国土空间总体规划", []⟩
theorem rule_71781dd3b785_10 (e : Evidence) :
    review check_71781dd3b785_10 e = .unmet ↔ gap check_71781dd3b785_10 e :=
  gap_iff check_71781dd3b785_10 e
example : tests check_71781dd3b785_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第十四条（节选）　新建、改建、扩建工程建设项目的绿地率，应当符合国家和本省有关规定。
规定要求核对
-/
def check_71781dd3b785_14 : Rule := ⟨.provisions, "新建、改建、扩建工程建设项目的绿地率，", "符合", "国家和本省有关规定", []⟩
theorem rule_71781dd3b785_14 (e : Evidence) :
    review check_71781dd3b785_14 e = .unmet ↔ gap check_71781dd3b785_14 e :=
  gap_iff check_71781dd3b785_14 e
example : tests check_71781dd3b785_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第十九条（节选）　设计方案应当符合绿地系统专项规划和详细规划要求。
规划方案核对
-/
def check_71781dd3b785_19 : Rule := ⟨.planning, "设计方案", "符合", "绿地系统专项规划和详细规划要求", []⟩
theorem rule_71781dd3b785_19 (e : Evidence) :
    review check_71781dd3b785_19 e = .unmet ↔ gap check_71781dd3b785_19 e :=
  gap_iff check_71781dd3b785_19 e
example : tests check_71781dd3b785_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第二十三条（节选）　绿地保护和管理应当执行城镇绿化养护技术规范。
标准规范核对
-/
def check_71781dd3b785_23 : Rule := ⟨.technical, "绿地保护和管理", "执行", "城镇绿化养护技术规范", []⟩
theorem rule_71781dd3b785_23 (e : Evidence) :
    review check_71781dd3b785_23 e = .unmet ↔ gap check_71781dd3b785_23 e :=
  gap_iff check_71781dd3b785_23 e
example : tests check_71781dd3b785_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第三条（节选）　大数据工作应当坚持统筹规划、创新引领、共享开放、依法管理、保障安全的原则。
并列原则核对
-/
def check_81c10b79a073_3 : Rule := ⟨.principles, "大数据工作", "坚持", "统筹规划", ["创新引领", "共享开放", "依法管理", "保障安全"]⟩
theorem rule_81c10b79a073_3 (e : Evidence) :
    review check_81c10b79a073_3 e = .unmet ↔ gap check_81c10b79a073_3 e :=
  gap_iff check_81c10b79a073_3 e
example : tests check_81c10b79a073_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第六条（节选）　排放大气污染物，应当符合国家、地方排放标准，
标准规范核对
-/
def check_580eaeaf8397_6 : Rule := ⟨.technical, "排放大气污染物，", "符合", "国家、地方排放标准", []⟩
theorem rule_580eaeaf8397_6 (e : Evidence) :
    review check_580eaeaf8397_6 e = .unmet ↔ gap check_580eaeaf8397_6 e :=
  gap_iff check_580eaeaf8397_6 e
example : tests check_580eaeaf8397_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第四十二条（节选）　生产、进口、销售机动车、船、航空器使用的燃料，应当符合国家燃料有毒有害物质控制相关标准。
标准规范核对
-/
def check_580eaeaf8397_42 : Rule := ⟨.technical, "生产、进口、销售机动车、船、航空器使用的燃料，", "符合", "国家燃料有毒有害物质控制相关标准", []⟩
theorem rule_580eaeaf8397_42 (e : Evidence) :
    review check_580eaeaf8397_42 e = .unmet ↔ gap check_580eaeaf8397_42 e :=
  gap_iff check_580eaeaf8397_42 e
example : tests check_580eaeaf8397_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第五十条（节选）　各类节庆、宗教、殡葬、祭祀等活动应当遵守有关法律、法规规定，
规定要求核对
-/
def check_580eaeaf8397_50 : Rule := ⟨.provisions, "各类节庆、宗教、殡葬、祭祀等活动", "遵守", "有关法律、法规规定", []⟩
theorem rule_580eaeaf8397_50 (e : Evidence) :
    review check_580eaeaf8397_50 e = .unmet ↔ gap check_580eaeaf8397_50 e :=
  gap_iff check_580eaeaf8397_50 e
example : tests check_580eaeaf8397_50 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第二十五条（节选）　任何组织和个人在网络上发布、传播有关宗教方面的信息，应当遵守国家有关法律法规的规定。
规定要求核对
-/
def check_c35710361adb_25 : Rule := ⟨.provisions, "任何组织和个人在网络上发布、传播有关宗教方面的信息，", "遵守", "国家有关法律法规的规定", []⟩
theorem rule_c35710361adb_25 (e : Evidence) :
    review check_c35710361adb_25 e = .unmet ↔ gap check_c35710361adb_25 e :=
  gap_iff check_c35710361adb_25 e
example : tests check_c35710361adb_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第三十五条（节选）　宗教团体、宗教院校、宗教活动场所应当执行国家的财务、会计、税收管理制度，
规定要求核对
-/
def check_c35710361adb_35 : Rule := ⟨.provisions, "宗教团体、宗教院校、宗教活动场所", "执行", "国家的财务、会计、税收管理制度", []⟩
theorem rule_c35710361adb_35 (e : Evidence) :
    review check_c35710361adb_35 e = .unmet ↔ gap check_c35710361adb_35 e :=
  gap_iff check_c35710361adb_35 e
example : tests check_c35710361adb_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第十七条（节选）　义务教育学校的校舍、教学设施和其他设施设备的建设、配备应当符合国家规定的标准，
标准规范核对
-/
def check_d267e6151080_17 : Rule := ⟨.technical, "义务教育学校的校舍、教学设施和其他设施设备的建设、配备", "符合", "国家规定的标准", []⟩
theorem rule_d267e6151080_17 (e : Evidence) :
    review check_d267e6151080_17 e = .unmet ↔ gap check_d267e6151080_17 e :=
  gap_iff check_d267e6151080_17 e
example : tests check_d267e6151080_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第六条（节选）　详细规划和相关专项规划应当符合总体规划，
规划方案核对
-/
def check_1882bff3fd14_6 : Rule := ⟨.planning, "详细规划和相关专项规划", "符合", "总体规划", []⟩
theorem rule_1882bff3fd14_6 (e : Evidence) :
    review check_1882bff3fd14_6 e = .unmet ↔ gap check_1882bff3fd14_6 e :=
  gap_iff check_1882bff3fd14_6 e
example : tests check_1882bff3fd14_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第四十二条（节选）　建设项目需要使用土地的，应当符合国土空间规划、土地利用年度计划和土地用途管制以及节约资源、保护生态环境的要求，
规定要求核对
-/
def check_1882bff3fd14_42 : Rule := ⟨.provisions, "建设项目需要使用土地的，", "符合", "国土空间规划、土地利用年度计划和土地用途管制以及节约资源、保护生态环境的要求", []⟩
theorem rule_1882bff3fd14_42 (e : Evidence) :
    review check_1882bff3fd14_42 e = .unmet ↔ gap check_1882bff3fd14_42 e :=
  gap_iff check_1882bff3fd14_42 e
example : tests check_1882bff3fd14_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第三十五条（节选）　慈善组织开展投资活动应当遵循合法、安全、有效的原则，
并列原则核对
-/
def check_ede803ddb212_35 : Rule := ⟨.principles, "慈善组织开展投资活动", "遵循", "合法", ["安全", "有效"]⟩
theorem rule_ede803ddb212_35 (e : Evidence) :
    review check_ede803ddb212_35 e = .unmet ↔ gap check_ede803ddb212_35 e :=
  gap_iff check_ede803ddb212_35 e
example : tests check_ede803ddb212_35 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第三条（节选）　招标投标活动应当遵循公开、公平、公正和诚实信用的原则。
并列原则核对
-/
def check_cea0dbc5abea_3 : Rule := ⟨.principles, "招标投标活动", "遵循", "公开", ["公平", "公正和诚实信用"]⟩
theorem rule_cea0dbc5abea_3 (e : Evidence) :
    review check_cea0dbc5abea_3 e = .unmet ↔ gap check_cea0dbc5abea_3 e :=
  gap_iff check_cea0dbc5abea_3 e
example : tests check_cea0dbc5abea_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第六条（节选）　未成年人应当遵守法律法规及社会公共道德规范，
规定要求核对
-/
def check_22c5cd8c48b6_6 : Rule := ⟨.provisions, "未成年人", "遵守", "法律法规及社会公共道德规范", []⟩
theorem rule_22c5cd8c48b6_6 (e : Evidence) :
    review check_22c5cd8c48b6_6 e = .unmet ↔ gap check_22c5cd8c48b6_6 e :=
  gap_iff check_22c5cd8c48b6_6 e
example : tests check_22c5cd8c48b6_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文节选
第十六条（节选）　渔业养殖用水的水质应当符合国家渔业水质标准，
标准规范核对
-/
def check_94e5dbdee1f6_16 : Rule := ⟨.technical, "渔业养殖用水的水质", "符合", "国家渔业水质标准", []⟩
theorem rule_94e5dbdee1f6_16 (e : Evidence) :
    review check_94e5dbdee1f6_16 e = .unmet ↔ gap check_94e5dbdee1f6_16 e :=
  gap_iff check_94e5dbdee1f6_16 e
example : tests check_94e5dbdee1f6_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第十九条（节选）　应急预案应当符合有关法律、法规的规定。
规定要求核对
-/
def check_8aee92e0b832_19 : Rule := ⟨.provisions, "应急预案", "符合", "有关法律、法规的规定", []⟩
theorem rule_8aee92e0b832_19 (e : Evidence) :
    review check_8aee92e0b832_19 e = .unmet ↔ gap check_8aee92e0b832_19 e :=
  gap_iff check_8aee92e0b832_19 e
example : tests check_8aee92e0b832_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第二十三条（节选）　职业学校、职业培训机构的设立、变更和终止应当符合法律、法规规定，
规定要求核对
-/
def check_732fcf0854bd_23 : Rule := ⟨.provisions, "职业学校、职业培训机构的设立、变更和终止", "符合", "法律、法规规定", []⟩
theorem rule_732fcf0854bd_23 (e : Evidence) :
    review check_732fcf0854bd_23 e = .unmet ↔ gap check_732fcf0854bd_23 e :=
  gap_iff check_732fcf0854bd_23 e
example : tests check_732fcf0854bd_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第四十四条（节选）　在草原上开展经营性旅游活动，应当符合有关草原保护、建设、利用规划，
规划方案核对
-/
def check_f7d01ea47b07_44 : Rule := ⟨.planning, "在草原上开展经营性旅游活动，", "符合", "有关草原保护、建设、利用规划", []⟩
theorem rule_f7d01ea47b07_44 (e : Evidence) :
    review check_f7d01ea47b07_44 e = .unmet ↔ gap check_f7d01ea47b07_44 e :=
  gap_iff check_f7d01ea47b07_44 e
example : tests check_f7d01ea47b07_44 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文节选
第九条（节选）　防沙治沙规划中确定的沙化土地用途，应当符合本级人民政府的土地利用总体规划。
规划方案核对
-/
def check_b330a62c6896_9 : Rule := ⟨.planning, "防沙治沙规划中确定的沙化土地用途，", "符合", "本级人民政府的土地利用总体规划", []⟩
theorem rule_b330a62c6896_9 (e : Evidence) :
    review check_b330a62c6896_9 e = .unmet ↔ gap check_b330a62c6896_9 e :=
  gap_iff check_b330a62c6896_9 e
example : tests check_b330a62c6896_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省封山禁牧条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201743438e3467a63
原文节选
第三条（节选）　封山禁牧应当遵循保护优先、统筹规划、封育结合、严格监管的原则。
并列原则核对
-/
def check_75cde207c4a6_3 : Rule := ⟨.principles, "封山禁牧", "遵循", "保护优先", ["统筹规划", "封育结合", "严格监管"]⟩
theorem rule_75cde207c4a6_3 (e : Evidence) :
    review check_75cde207c4a6_3 e = .unmet ↔ gap check_75cde207c4a6_3 e :=
  gap_iff check_75cde207c4a6_3 e
example : tests check_75cde207c4a6_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第二十四条（节选）　延安革命旧址的修缮应当遵循最小干预、不改变旧址原状的原则，
并列原则核对
-/
def check_d3a5f625d69f_24 : Rule := ⟨.principles, "延安革命旧址的修缮", "遵循", "最小干预", ["不改变旧址原状"]⟩
theorem rule_d3a5f625d69f_24 (e : Evidence) :
    review check_d3a5f625d69f_24 e = .unmet ↔ gap check_d3a5f625d69f_24 e :=
  gap_iff check_d3a5f625d69f_24 e
example : tests check_d3a5f625d69f_24 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第四十条（节选）　生产、销售单位所提供的建筑材料、建筑构配件及设备、商品混凝土和有关安全生产防护用品（具）应当符合有关技术标准的质量要求，
标准规范核对
-/
def check_942a65b11222_40 : Rule := ⟨.technical, "生产、销售单位所提供的建筑材料、建筑构配件及设备、商品混凝土和有关安全生产防护用品（具）", "符合", "有关技术标准的质量要求", []⟩
theorem rule_942a65b11222_40 (e : Evidence) :
    review check_942a65b11222_40 e = .unmet ↔ gap check_942a65b11222_40 e :=
  gap_iff check_942a65b11222_40 e
example : tests check_942a65b11222_40 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第四十九条（节选）　城乡居民应当遵守垃圾分类管理规定。
规定要求核对
-/
def check_3d8e0b707c23_49 : Rule := ⟨.provisions, "城乡居民", "遵守", "垃圾分类管理规定", []⟩
theorem rule_3d8e0b707c23_49 (e : Evidence) :
    review check_3d8e0b707c23_49 e = .unmet ↔ gap check_3d8e0b707c23_49 e :=
  gap_iff check_3d8e0b707c23_49 e
example : tests check_3d8e0b707c23_49 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第二十七条（节选）　旅游资源开发应当坚持依法保护、统一规划、合理利用、可持续发展的原则。
并列原则核对
-/
def check_115f71d614de_27 : Rule := ⟨.principles, "旅游资源开发", "坚持", "依法保护", ["统一规划", "合理利用", "可持续发展"]⟩
theorem rule_115f71d614de_27 (e : Evidence) :
    review check_115f71d614de_27 e = .unmet ↔ gap check_115f71d614de_27 e :=
  gap_iff check_115f71d614de_27 e
example : tests check_115f71d614de_27 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第二十九条（节选）　对自然资源和文物、宗教等人文资源进行旅游利用，应当遵守有关法律、法规的规定，
规定要求核对
-/
def check_115f71d614de_29 : Rule := ⟨.provisions, "对自然资源和文物、宗教等人文资源进行旅游利用，", "遵守", "有关法律、法规的规定", []⟩
theorem rule_115f71d614de_29 (e : Evidence) :
    review check_115f71d614de_29 e = .unmet ↔ gap check_115f71d614de_29 e :=
  gap_iff check_115f71d614de_29 e
example : tests check_115f71d614de_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第五十二条（节选）　为旅游者提供交通、住宿、餐饮、娱乐等服务的经营者，应当符合法律、法规规定的要求，
规定要求核对
-/
def check_115f71d614de_52 : Rule := ⟨.provisions, "为旅游者提供交通、住宿、餐饮、娱乐等服务的经营者，", "符合", "法律、法规规定的要求", []⟩
theorem rule_115f71d614de_52 (e : Evidence) :
    review check_115f71d614de_52 e = .unmet ↔ gap check_115f71d614de_52 e :=
  gap_iff check_115f71d614de_52 e
example : tests check_115f71d614de_52 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第六十四条（节选）　经营涉及人身安全的特殊旅游项目和客运索道、大型游乐项目，其设备、设施应当符合国家有关安全标准，
标准规范核对
-/
def check_115f71d614de_64 : Rule := ⟨.technical, "经营涉及人身安全的特殊旅游项目和客运索道、大型游乐项目，其设备、设施", "符合", "国家有关安全标准", []⟩
theorem rule_115f71d614de_64 (e : Evidence) :
    review check_115f71d614de_64 e = .unmet ↔ gap check_115f71d614de_64 e :=
  gap_iff check_115f71d614de_64 e
example : tests check_115f71d614de_64 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第十七条（节选）　建设固定台址的无线电台（站）的选址，应当符合国土空间规划的要求，
规划方案核对
-/
def check_7b73e7fdc556_17 : Rule := ⟨.planning, "建设固定台址的无线电台（站）的选址，", "符合", "国土空间规划的要求", []⟩
theorem rule_7b73e7fdc556_17 (e : Evidence) :
    review check_7b73e7fdc556_17 e = .unmet ↔ gap check_7b73e7fdc556_17 e :=
  gap_iff check_7b73e7fdc556_17 e
example : tests check_7b73e7fdc556_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e456ce3a3b45
原文节选
第二十五条（节选）　尚未集中办公的机关，应当执行机关运行保障统一的制度和标准，
标准规范核对
-/
def check_c400b3f14503_25 : Rule := ⟨.technical, "尚未集中办公的机关，", "执行", "机关运行保障统一的制度和标准", []⟩
theorem rule_c400b3f14503_25 (e : Evidence) :
    review check_c400b3f14503_25 e = .unmet ↔ gap check_c400b3f14503_25 e :=
  gap_iff check_c400b3f14503_25 e
example : tests check_c400b3f14503_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第三十七条（节选）　果品贮藏、加工应当符合国家和本省标准和规范，
规定要求核对
-/
def check_b0d0a0fc89a5_37 : Rule := ⟨.provisions, "果品贮藏、加工", "符合", "国家和本省标准和规范", []⟩
theorem rule_b0d0a0fc89a5_37 (e : Evidence) :
    review check_b0d0a0fc89a5_37 e = .unmet ↔ gap check_b0d0a0fc89a5_37 e :=
  gap_iff check_b0d0a0fc89a5_37 e
example : tests check_b0d0a0fc89a5_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第三条（节选）　民用建筑节能与绿色发展应当遵循政府引导、市场推动、统筹兼顾、绿色低碳、安全耐久、技术先进、经济合理和因地制宜的原则，
并列原则核对
-/
def check_60dc079f50f2_3 : Rule := ⟨.principles, "民用建筑节能与绿色发展", "遵循", "政府引导", ["市场推动", "统筹兼顾", "绿色低碳", "安全耐久", "技术先进", "经济合理和因地制宜"]⟩
theorem rule_60dc079f50f2_3 (e : Evidence) :
    review check_60dc079f50f2_3 e = .unmet ↔ gap check_60dc079f50f2_3 e :=
  gap_iff check_60dc079f50f2_3 e
example : tests check_60dc079f50f2_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第十六条（节选）　从事商业性气象服务的组织和个人，应当遵守国家和本省有关规定。
规定要求核对
-/
def check_b8f78d49542e_16 : Rule := ⟨.provisions, "从事商业性气象服务的组织和个人，", "遵守", "国家和本省有关规定", []⟩
theorem rule_b8f78d49542e_16 (e : Evidence) :
    review check_b8f78d49542e_16 e = .unmet ↔ gap check_b8f78d49542e_16 e :=
  gap_iff check_b8f78d49542e_16 e
example : tests check_b8f78d49542e_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第二十五条（节选）　各类建（构）筑物、场所和设施安装雷电防护装置应当符合国家有关防雷标准的规定。
规定要求核对
-/
def check_b8f78d49542e_25 : Rule := ⟨.provisions, "各类建（构）筑物、场所和设施安装雷电防护装置", "符合", "国家有关防雷标准的规定", []⟩
theorem rule_b8f78d49542e_25 (e : Evidence) :
    review check_b8f78d49542e_25 e = .unmet ↔ gap check_b8f78d49542e_25 e :=
  gap_iff check_b8f78d49542e_25 e
example : tests check_b8f78d49542e_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第四十三条（节选）　从事水土保持的方案编制、工程监理和监测的技术服务单位，应当执行国家有关技术规范和要求，
规定要求核对
-/
def check_882d21ad74e2_43 : Rule := ⟨.provisions, "从事水土保持的方案编制、工程监理和监测的技术服务单位，", "执行", "国家有关技术规范和要求", []⟩
theorem rule_882d21ad74e2_43 (e : Evidence) :
    review check_882d21ad74e2_43 e = .unmet ↔ gap check_882d21ad74e2_43 e :=
  gap_iff check_882d21ad74e2_43 e
example : tests check_882d21ad74e2_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文节选
第十一条（节选）　新建、扩建、改建水工程，必须遵守统一规划，
规划方案核对
-/
def check_7b5cea3799a4_11 : Rule := ⟨.planning, "新建、扩建、改建水工程，", "遵守", "统一规划", []⟩
theorem rule_7b5cea3799a4_11 (e : Evidence) :
    review check_7b5cea3799a4_11 e = .unmet ↔ gap check_7b5cea3799a4_11 e :=
  gap_iff check_7b5cea3799a4_11 e
example : tests check_7b5cea3799a4_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第十四条（节选）　水文监测活动使用的专用技术装备应当符合国务院水行政主管部门规定的技术要求。
标准规范核对
-/
def check_8b6c80f213af_14 : Rule := ⟨.technical, "水文监测活动使用的专用技术装备", "符合", "国务院水行政主管部门规定的技术要求", []⟩
theorem rule_8b6c80f213af_14 (e : Evidence) :
    review check_8b6c80f213af_14 e = .unmet ↔ gap check_8b6c80f213af_14 e :=
  gap_iff check_8b6c80f213af_14 e
example : tests check_8b6c80f213af_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第十条（节选）　企业生产、销售的货物运输车辆的外廓尺寸、轴荷和质量等应当符合国家有关机动车安全技术标准。
标准规范核对
-/
def check_11747e6df200_10 : Rule := ⟨.technical, "企业生产、销售的货物运输车辆的外廓尺寸、轴荷和质量等", "符合", "国家有关机动车安全技术标准", []⟩
theorem rule_11747e6df200_10 (e : Evidence) :
    review check_11747e6df200_10 e = .unmet ↔ gap check_11747e6df200_10 e :=
  gap_iff check_11747e6df200_10 e
example : tests check_11747e6df200_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第三十二条（节选）　存储属于国家秘密测绘成果的场所应当符合国家秘密载体保密管理要求，
规定要求核对
-/
def check_089c427b2d2f_32 : Rule := ⟨.provisions, "存储属于国家秘密测绘成果的场所", "符合", "国家秘密载体保密管理要求", []⟩
theorem rule_089c427b2d2f_32 (e : Evidence) :
    review check_089c427b2d2f_32 e = .unmet ↔ gap check_089c427b2d2f_32 e :=
  gap_iff check_089c427b2d2f_32 e
example : tests check_089c427b2d2f_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第二十六条（节选）　既有建筑改造利用，应当执行现行国家工程建设消防技术标准，
标准规范核对
-/
def check_a983eb2c3aed_26 : Rule := ⟨.technical, "既有建筑改造利用，", "执行", "现行国家工程建设消防技术标准", []⟩
theorem rule_a983eb2c3aed_26 (e : Evidence) :
    review check_a983eb2c3aed_26 e = .unmet ↔ gap check_a983eb2c3aed_26 e :=
  gap_iff check_a983eb2c3aed_26 e
example : tests check_a983eb2c3aed_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文节选
第四条（节选）　涉案财物价格认定应当遵循依法、公正、科学、效率的原则。
并列原则核对
-/
def check_9667a1721f6c_4 : Rule := ⟨.principles, "涉案财物价格认定", "遵循", "依法", ["公正", "科学", "效率"]⟩
theorem rule_9667a1721f6c_4 (e : Evidence) :
    review check_9667a1721f6c_4 e = .unmet ↔ gap check_9667a1721f6c_4 e :=
  gap_iff check_9667a1721f6c_4 e
example : tests check_9667a1721f6c_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcba261b82
原文节选
第十二条（节选）　生产经营清真食品应当符合国家有关食品安全、卫生管理的法律、法规规定及标准。
标准规范核对
-/
def check_20aa1fb37fbd_12 : Rule := ⟨.technical, "生产经营清真食品", "符合", "国家有关食品安全、卫生管理的法律、法规规定及标准", []⟩
theorem rule_20aa1fb37fbd_12 (e : Evidence) :
    review check_20aa1fb37fbd_12 e = .unmet ↔ gap check_20aa1fb37fbd_12 e :=
  gap_iff check_20aa1fb37fbd_12 e
example : tests check_20aa1fb37fbd_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第十五条（节选）　省渭河流域综合规划应当符合省黄河流域生态保护和高质量发展规划、省国土空间规划，
规划方案核对
-/
def check_872bf1468634_15 : Rule := ⟨.planning, "省渭河流域综合规划", "符合", "省黄河流域生态保护和高质量发展规划、省国土空间规划", []⟩
theorem rule_872bf1468634_15 (e : Evidence) :
    review check_872bf1468634_15 e = .unmet ↔ gap check_872bf1468634_15 e :=
  gap_iff check_872bf1468634_15 e
example : tests check_872bf1468634_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第三十条（节选）　渭河干流及其支流沿岸设区的市、县（市、区）人民政府开展岸线治理修复，应当符合水域岸线保护利用规划，
规划方案核对
-/
def check_872bf1468634_30 : Rule := ⟨.planning, "渭河干流及其支流沿岸设区的市、县（市、区）人民政府开展岸线治理修复，", "符合", "水域岸线保护利用规划", []⟩
theorem rule_872bf1468634_30 (e : Evidence) :
    review check_872bf1468634_30 e = .unmet ↔ gap check_872bf1468634_30 e :=
  gap_iff check_872bf1468634_30 e
example : tests check_872bf1468634_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第四十九条（节选）　渭河流域防洪工程建设应当符合防洪规划和相关技术规范的要求，
规定要求核对
-/
def check_872bf1468634_49 : Rule := ⟨.provisions, "渭河流域防洪工程建设", "符合", "防洪规划和相关技术规范的要求", []⟩
theorem rule_872bf1468634_49 (e : Evidence) :
    review check_872bf1468634_49 e = .unmet ↔ gap check_872bf1468634_49 e :=
  gap_iff check_872bf1468634_49 e
example : tests check_872bf1468634_49 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第七十六条（节选）　在渭河生态区范围内，建设桥梁、道路、管道、缆线等基础设施，应当符合渭河生态区保护利用规划，
规划方案核对
-/
def check_872bf1468634_76 : Rule := ⟨.planning, "在渭河生态区范围内，建设桥梁、道路、管道、缆线等基础设施，", "符合", "渭河生态区保护利用规划", []⟩
theorem rule_872bf1468634_76 (e : Evidence) :
    review check_872bf1468634_76 e = .unmet ↔ gap check_872bf1468634_76 e :=
  gap_iff check_872bf1468634_76 e
example : tests check_872bf1468634_76 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第三条（节选）　湿地保护应当坚持保护优先、严格管理、系统治理、科学修复、合理利用的原则，
并列原则核对
-/
def check_ec8e9484c4d5_3 : Rule := ⟨.principles, "湿地保护", "坚持", "保护优先", ["严格管理", "系统治理", "科学修复", "合理利用"]⟩
theorem rule_ec8e9484c4d5_3 (e : Evidence) :
    review check_ec8e9484c4d5_3 e = .unmet ↔ gap check_ec8e9484c4d5_3 e :=
  gap_iff check_ec8e9484c4d5_3 e
example : tests check_ec8e9484c4d5_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第三十五条（节选）　省级重要湿地范围内开展利用活动应当符合生态保护红线管控要求和有关法律、法规的规定。
规定要求核对
-/
def check_ec8e9484c4d5_35 : Rule := ⟨.provisions, "省级重要湿地范围内开展利用活动", "符合", "生态保护红线管控要求和有关法律、法规的规定", []⟩
theorem rule_ec8e9484c4d5_35 (e : Evidence) :
    review check_ec8e9484c4d5_35 e = .unmet ↔ gap check_ec8e9484c4d5_35 e :=
  gap_iff check_ec8e9484c4d5_35 e
example : tests check_ec8e9484c4d5_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第二十七条（节选）　煤矸石临时性堆放场（库）选址、设计、建设以及运行管理，应当符合国家一般工业固体废物污染控制标准要求。
规定要求核对
-/
def check_92a292533651_27 : Rule := ⟨.provisions, "煤矸石临时性堆放场（库）选址、设计、建设以及运行管理，", "符合", "国家一般工业固体废物污染控制标准要求", []⟩
theorem rule_92a292533651_27 (e : Evidence) :
    review check_92a292533651_27 e = .unmet ↔ gap check_92a292533651_27 e :=
  gap_iff check_92a292533651_27 e
example : tests check_92a292533651_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第四条（节选）　发展燃气事业应当遵循统一规划、合理利用、配套建设、保障安全、规范服务、节能高效、有序竞争、依法监管的原则。
并列原则核对
-/
def check_5a07a741cbbe_4 : Rule := ⟨.principles, "发展燃气事业", "遵循", "统一规划", ["合理利用", "配套建设", "保障安全", "规范服务", "节能高效", "有序竞争", "依法监管"]⟩
theorem rule_5a07a741cbbe_4 (e : Evidence) :
    review check_5a07a741cbbe_4 e = .unmet ↔ gap check_5a07a741cbbe_4 e :=
  gap_iff check_5a07a741cbbe_4 e
example : tests check_5a07a741cbbe_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第二十二条（节选）　燃气价格以及燃气服务收费项目、标准的制定，应当遵守价格法律、法规和价格行政主管部门的规定。
规定要求核对
-/
def check_5a07a741cbbe_22 : Rule := ⟨.provisions, "燃气价格以及燃气服务收费项目、标准的制定，", "遵守", "价格法律、法规和价格行政主管部门的规定", []⟩
theorem rule_5a07a741cbbe_22 (e : Evidence) :
    review check_5a07a741cbbe_22 e = .unmet ↔ gap check_5a07a741cbbe_22 e :=
  gap_iff check_5a07a741cbbe_22 e
example : tests check_5a07a741cbbe_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第七十二条（节选）　物业服务收费应当遵循诚实守信、公平合理、质价相符的原则，
并列原则核对
-/
def check_8fbd45f5ed53_72 : Rule := ⟨.principles, "物业服务收费", "遵循", "诚实守信", ["公平合理", "质价相符"]⟩
theorem rule_8fbd45f5ed53_72 (e : Evidence) :
    review check_8fbd45f5ed53_72 e = .unmet ↔ gap check_8fbd45f5ed53_72 e :=
  gap_iff check_8fbd45f5ed53_72 e
example : tests check_8fbd45f5ed53_72 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第九条（节选）　现代农业园区发展规划和建设项目应当符合土地利用总体规划、农业发展规划、林业长远规划、水资源开发利用和渔业发展规划，
规划方案核对
-/
def check_959e08de7261_9 : Rule := ⟨.planning, "现代农业园区发展规划和建设项目", "符合", "土地利用总体规划、农业发展规划、林业长远规划、水资源开发利用和渔业发展规划", []⟩
theorem rule_959e08de7261_9 (e : Evidence) :
    review check_959e08de7261_9 e = .unmet ↔ gap check_959e08de7261_9 e :=
  gap_iff check_959e08de7261_9 e
example : tests check_959e08de7261_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第十八条（节选）　生产者、销售者应当执行国家和本省有关限制产品过度包装的规定，
规定要求核对
-/
def check_8c4495325ef9_18 : Rule := ⟨.provisions, "生产者、销售者", "执行", "国家和本省有关限制产品过度包装的规定", []⟩
theorem rule_8c4495325ef9_18 (e : Evidence) :
    review check_8c4495325ef9_18 e = .unmet ↔ gap check_8c4495325ef9_18 e :=
  gap_iff check_8c4495325ef9_18 e
example : tests check_8c4495325ef9_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第十九条（节选）　肉品品质检验应当遵守国家畜禽屠宰肉品品质检验规程，
标准规范核对
-/
def check_68a00af2e0b4_19 : Rule := ⟨.technical, "肉品品质检验", "遵守", "国家畜禽屠宰肉品品质检验规程", []⟩
theorem rule_68a00af2e0b4_19 (e : Evidence) :
    review check_68a00af2e0b4_19 e = .unmet ↔ gap check_68a00af2e0b4_19 e :=
  gap_iff check_68a00af2e0b4_19 e
example : tests check_68a00af2e0b4_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第四条（节选）　知识产权保护和促进应当遵循激励创新、高效运用、依法保护、科学管理、优化服务的原则。
并列原则核对
-/
def check_4c67cd539f8b_4 : Rule := ⟨.principles, "知识产权保护和促进", "遵循", "激励创新", ["高效运用", "依法保护", "科学管理", "优化服务"]⟩
theorem rule_4c67cd539f8b_4 (e : Evidence) :
    review check_4c67cd539f8b_4 e = .unmet ↔ gap check_4c67cd539f8b_4 e :=
  gap_iff check_4c67cd539f8b_4 e
example : tests check_4c67cd539f8b_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第四十条（节选）　体育、文化、旅游等重大活动的主办单位和承办单位，应当遵守官方标志、特殊标志、吉祥物以及特许经营产品等知识产权保护的法律法规，
规定要求核对
-/
def check_4c67cd539f8b_40 : Rule := ⟨.provisions, "体育、文化、旅游等重大活动的主办单位和承办单位，", "遵守", "官方标志、特殊标志、吉祥物以及特许经营产品等知识产权保护的法律法规", []⟩
theorem rule_4c67cd539f8b_40 (e : Evidence) :
    review check_4c67cd539f8b_40 e = .unmet ↔ gap check_4c67cd539f8b_40 e :=
  gap_iff check_4c67cd539f8b_40 e
example : tests check_4c67cd539f8b_40 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第八条（节选）　勘查、开采矿产资源应当遵守国家有关矿山安全、水土保持、防洪、森林、草原、土地管理、自然保护区、文物保护和环境保护的法律、法规的规定。
规定要求核对
-/
def check_eca64a133a9b_8 : Rule := ⟨.provisions, "勘查、开采矿产资源", "遵守", "国家有关矿山安全、水土保持、防洪、森林、草原、土地管理、自然保护区、文物保护和环境保护的法律、法规的规定", []⟩
theorem rule_eca64a133a9b_8 (e : Evidence) :
    review check_eca64a133a9b_8 e = .unmet ↔ gap check_eca64a133a9b_8 e :=
  gap_iff check_eca64a133a9b_8 e
example : tests check_eca64a133a9b_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第二十五条（节选）　各类信用信息系统应当符合国家网络安全等级保护要求。
规定要求核对
-/
def check_4f2315f8572f_25 : Rule := ⟨.provisions, "各类信用信息系统", "符合", "国家网络安全等级保护要求", []⟩
theorem rule_4f2315f8572f_25 (e : Evidence) :
    review check_4f2315f8572f_25 e = .unmet ↔ gap check_4f2315f8572f_25 e :=
  gap_iff check_4f2315f8572f_25 e
example : tests check_4f2315f8572f_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文节选
第十二条（节选）　秦始皇陵保护规划应当符合《保护世界文化和自然遗产公约》要求，
规定要求核对
-/
def check_b8971c3d0208_12 : Rule := ⟨.provisions, "秦始皇陵保护规划", "符合", "《保护世界文化和自然遗产公约》要求", []⟩
theorem rule_b8971c3d0208_12 (e : Evidence) :
    review check_b8971c3d0208_12 e = .unmet ↔ gap check_b8971c3d0208_12 e :=
  gap_iff check_b8971c3d0208_12 e
example : tests check_b8971c3d0208_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文节选
第二十条（节选）　秦始皇陵建设控制地带的建筑物、构筑物，其风格、色调、高度、密度以及建设项目的性质应当符合秦始皇陵保护规划要求，
规划方案核对
-/
def check_b8971c3d0208_20 : Rule := ⟨.planning, "秦始皇陵建设控制地带的建筑物、构筑物，其风格、色调、高度、密度以及建设项目的性质", "符合", "秦始皇陵保护规划要求", []⟩
theorem rule_b8971c3d0208_20 (e : Evidence) :
    review check_b8971c3d0208_20 e = .unmet ↔ gap check_b8971c3d0208_20 e :=
  gap_iff check_b8971c3d0208_20 e
example : tests check_b8971c3d0208_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第四条（节选）　辅警管理工作应当遵循规范管理、权责明晰、严格监督、合理保障的原则。
并列原则核对
-/
def check_e4fbd3fe73ca_4 : Rule := ⟨.principles, "辅警管理工作", "遵循", "规范管理", ["权责明晰", "严格监督", "合理保障"]⟩
theorem rule_e4fbd3fe73ca_4 (e : Evidence) :
    review check_e4fbd3fe73ca_4 e = .unmet ↔ gap check_e4fbd3fe73ca_4 e :=
  gap_iff check_e4fbd3fe73ca_4 e
example : tests check_e4fbd3fe73ca_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第二十六条（节选）　质量检验机构收取检验费用应当遵守国家和省有关价格和收费管理的规定。
规定要求核对
-/
def check_de5a51cdc7f9_26 : Rule := ⟨.provisions, "质量检验机构收取检验费用", "遵守", "国家和省有关价格和收费管理的规定", []⟩
theorem rule_de5a51cdc7f9_26 (e : Evidence) :
    review check_de5a51cdc7f9_26 e = .unmet ↔ gap check_de5a51cdc7f9_26 e :=
  gap_iff check_de5a51cdc7f9_26 e
example : tests check_de5a51cdc7f9_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第四十三条（节选）　邮政企业、快递企业及其工作人员应当遵守邮政法律、法规和服务标准，
标准规范核对
-/
def check_1dd78c77459d_43 : Rule := ⟨.technical, "邮政企业、快递企业及其工作人员", "遵守", "邮政法律、法规和服务标准", []⟩
theorem rule_1dd78c77459d_43 (e : Evidence) :
    review check_1dd78c77459d_43 e = .unmet ↔ gap check_1dd78c77459d_43 e :=
  gap_iff check_1dd78c77459d_43 e
example : tests check_1dd78c77459d_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第九条（节选）　从事防震减灾活动，应当遵守国家有关防震减灾标准。
标准规范核对
-/
def check_0e4ea36d8450_9 : Rule := ⟨.technical, "从事防震减灾活动，", "遵守", "国家有关防震减灾标准", []⟩
theorem rule_0e4ea36d8450_9 (e : Evidence) :
    review check_0e4ea36d8450_9 e = .unmet ↔ gap check_0e4ea36d8450_9 e :=
  gap_iff check_0e4ea36d8450_9 e
example : tests check_0e4ea36d8450_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文节选
第三条（节选）　风景名胜区应当坚持科学规划、统一管理、严格保护、永续利用的原则。
并列原则核对
-/
def check_d47ff023e80b_3 : Rule := ⟨.principles, "风景名胜区", "坚持", "科学规划", ["统一管理", "严格保护", "永续利用"]⟩
theorem rule_d47ff023e80b_3 (e : Evidence) :
    review check_d47ff023e80b_3 e = .unmet ↔ gap check_d47ff023e80b_3 e :=
  gap_iff check_d47ff023e80b_3 e
example : tests check_d47ff023e80b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文节选
第十一条（节选）　编制风景名胜区规划应当符合国土空间总体规划，
规划方案核对
-/
def check_d47ff023e80b_11 : Rule := ⟨.planning, "编制风景名胜区规划", "符合", "国土空间总体规划", []⟩
theorem rule_d47ff023e80b_11 (e : Evidence) :
    review check_d47ff023e80b_11 e = .unmet ↔ gap check_d47ff023e80b_11 e :=
  gap_iff check_d47ff023e80b_11 e
example : tests check_d47ff023e80b_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文节选
第十九条（节选）　在风景名胜区内从事各种活动的单位和个人，应当遵守风景名胜区管理规定，
规定要求核对
-/
def check_d47ff023e80b_19 : Rule := ⟨.provisions, "在风景名胜区内从事各种活动的单位和个人，", "遵守", "风景名胜区管理规定", []⟩
theorem rule_d47ff023e80b_19 (e : Evidence) :
    review check_d47ff023e80b_19 e = .unmet ↔ gap check_d47ff023e80b_19 e :=
  gap_iff check_d47ff023e80b_19 e
example : tests check_d47ff023e80b_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第九条（节选）　食盐的包装应当符合食品安全的有关规定。
规定要求核对
-/
def check_3dbf31db2e1d_9 : Rule := ⟨.provisions, "食盐的包装", "符合", "食品安全的有关规定", []⟩
theorem rule_3dbf31db2e1d_9 (e : Evidence) :
    review check_3dbf31db2e1d_9 e = .unmet ↔ gap check_3dbf31db2e1d_9 e :=
  gap_iff check_3dbf31db2e1d_9 e
example : tests check_3dbf31db2e1d_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第十五条（节选）　食盐定点生产企业、批发企业贮存、运输食盐应当符合食品安全的要求，
规定要求核对
-/
def check_3dbf31db2e1d_15 : Rule := ⟨.provisions, "食盐定点生产企业、批发企业贮存、运输食盐", "符合", "食品安全的要求", []⟩
theorem rule_3dbf31db2e1d_15 (e : Evidence) :
    review check_3dbf31db2e1d_15 e = .unmet ↔ gap check_3dbf31db2e1d_15 e :=
  gap_iff check_3dbf31db2e1d_15 e
example : tests check_3dbf31db2e1d_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第三条（节选）　饮用水水源保护应当坚持统筹规划、保护优先、节约用水、综合治理、严格监管、确保安全的原则。
并列原则核对
-/
def check_0d6822fc71dd_3 : Rule := ⟨.principles, "饮用水水源保护", "坚持", "统筹规划", ["保护优先", "节约用水", "综合治理", "严格监管", "确保安全"]⟩
theorem rule_0d6822fc71dd_3 (e : Evidence) :
    review check_0d6822fc71dd_3 e = .unmet ↔ gap check_0d6822fc71dd_3 e :=
  gap_iff check_0d6822fc71dd_3 e
example : tests check_0d6822fc71dd_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第二十二条（节选）　饮用水水源保护区水质应当符合国家规定的水质标准。
标准规范核对
-/
def check_0d6822fc71dd_22 : Rule := ⟨.technical, "饮用水水源保护区水质", "符合", "国家规定的水质标准", []⟩
theorem rule_0d6822fc71dd_22 (e : Evidence) :
    review check_0d6822fc71dd_22 e = .unmet ↔ gap check_0d6822fc71dd_22 e :=
  gap_iff check_0d6822fc71dd_22 e
example : tests check_0d6822fc71dd_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第三十九条（节选）　开采地下水作为饮用水水源的，应当遵守国家和本省有关地下水资源保护和开采的规定，
规定要求核对
-/
def check_0d6822fc71dd_39 : Rule := ⟨.provisions, "开采地下水作为饮用水水源的，", "遵守", "国家和本省有关地下水资源保护和开采的规定", []⟩
theorem rule_0d6822fc71dd_39 (e : Evidence) :
    review check_0d6822fc71dd_39 e = .unmet ↔ gap check_0d6822fc71dd_39 e :=
  gap_iff check_0d6822fc71dd_39 e
example : tests check_0d6822fc71dd_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
