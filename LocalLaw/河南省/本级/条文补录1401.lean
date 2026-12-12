import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第三条（节选）　专利促进和保护工作应当遵循激励创造、有效运用、依法保护、科学管理、优化服务的原则。
并列原则核对
-/
def check_7c9c807c1a6a_3 : Rule := ⟨.principles, "专利促进和保护工作", "遵循", "激励创造", ["有效运用", "依法保护", "科学管理", "优化服务"]⟩
theorem rule_7c9c807c1a6a_3 (e : Evidence) :
    review check_7c9c807c1a6a_3 e = .unmet ↔ gap check_7c9c807c1a6a_3 e :=
  gap_iff check_7c9c807c1a6a_3 e
example : tests check_7c9c807c1a6a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文节选
第十二条（节选）　新建的村（居）民住宅和乡村公共设施，应当符合景区规划要求，
规划方案核对
-/
def check_9d14d090eaf7_12 : Rule := ⟨.planning, "新建的村（居）民住宅和乡村公共设施，", "符合", "景区规划要求", []⟩
theorem rule_9d14d090eaf7_12 (e : Evidence) :
    review check_9d14d090eaf7_12 e = .unmet ↔ gap check_9d14d090eaf7_12 e :=
  gap_iff check_9d14d090eaf7_12 e
example : tests check_9d14d090eaf7_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文节选
第二十三条（节选）　旅游设备、设施应当符合国家有关安全标准。
标准规范核对
-/
def check_9d14d090eaf7_23 : Rule := ⟨.technical, "旅游设备、设施", "符合", "国家有关安全标准", []⟩
theorem rule_9d14d090eaf7_23 (e : Evidence) :
    review check_9d14d090eaf7_23 e = .unmet ↔ gap check_9d14d090eaf7_23 e :=
  gap_iff check_9d14d090eaf7_23 e
example : tests check_9d14d090eaf7_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第二十八条（节选）　产品或其包装上的标识应当符合国家的有关规定。
规定要求核对
-/
def check_b58a1ca4ad30_28 : Rule := ⟨.provisions, "产品或其包装上的标识", "符合", "国家的有关规定", []⟩
theorem rule_b58a1ca4ad30_28 (e : Evidence) :
    review check_b58a1ca4ad30_28 e = .unmet ↔ gap check_b58a1ca4ad30_28 e :=
  gap_iff check_b58a1ca4ad30_28 e
example : tests check_b58a1ca4ad30_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第二十五条（节选）　企业实行厂务公开制度应当遵守法律、法规的规定，
规定要求核对
-/
def check_f0fc8ef0cdff_25 : Rule := ⟨.provisions, "企业实行厂务公开制度", "遵守", "法律、法规的规定", []⟩
theorem rule_f0fc8ef0cdff_25 (e : Evidence) :
    review check_f0fc8ef0cdff_25 e = .unmet ↔ gap check_f0fc8ef0cdff_25 e :=
  gap_iff check_f0fc8ef0cdff_25 e
example : tests check_f0fc8ef0cdff_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文节选
第四条（节选）　签订集体合同应当遵循平等合作、协商一致的原则。
并列原则核对
-/
def check_7badb2e6bccf_4 : Rule := ⟨.principles, "签订集体合同", "遵循", "平等合作", ["协商一致"]⟩
theorem rule_7badb2e6bccf_4 (e : Evidence) :
    review check_7badb2e6bccf_4 e = .unmet ↔ gap check_7badb2e6bccf_4 e :=
  gap_iff check_7badb2e6bccf_4 e
example : tests check_7badb2e6bccf_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第六条（节选）　供电企业与用电人应当遵循平等自愿、协商一致、诚实信用的原则，
并列原则核对
-/
def check_257d9f1ff3e6_6 : Rule := ⟨.principles, "供电企业与用电人", "遵循", "平等自愿", ["协商一致", "诚实信用"]⟩
theorem rule_257d9f1ff3e6_6 (e : Evidence) :
    review check_257d9f1ff3e6_6 e = .unmet ↔ gap check_257d9f1ff3e6_6 e :=
  gap_iff check_257d9f1ff3e6_6 e
example : tests check_257d9f1ff3e6_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第四条（节选）　应当遵循自愿、互利、公平、诚实信用的原则，
并列原则核对
-/
def check_42ea0b1b1720_4 : Rule := ⟨.principles, "", "遵循", "自愿", ["互利", "公平", "诚实信用"]⟩
theorem rule_42ea0b1b1720_4 (e : Evidence) :
    review check_42ea0b1b1720_4 e = .unmet ↔ gap check_42ea0b1b1720_4 e :=
  gap_iff check_42ea0b1b1720_4 e
example : tests check_42ea0b1b1720_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文节选
第三条（节选）　信息化建设应当坚持统筹规划、资源共享、科学发展、安全可靠的原则。
并列原则核对
-/
def check_87e005b3f4a7_3 : Rule := ⟨.principles, "信息化建设", "坚持", "统筹规划", ["资源共享", "科学发展", "安全可靠"]⟩
theorem rule_87e005b3f4a7_3 (e : Evidence) :
    review check_87e005b3f4a7_3 e = .unmet ↔ gap check_87e005b3f4a7_3 e :=
  gap_iff check_87e005b3f4a7_3 e
example : tests check_87e005b3f4a7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cbbea7c32
原文节选
第七条（节选）　公共场所经营项目和从业人员，应当符合国家和本省治安管理规定。
规定要求核对
-/
def check_3cac3d42e318_7 : Rule := ⟨.provisions, "公共场所经营项目和从业人员，", "符合", "国家和本省治安管理规定", []⟩
theorem rule_3cac3d42e318_7 (e : Evidence) :
    review check_3cac3d42e318_7 e = .unmet ↔ gap check_3cac3d42e318_7 e :=
  gap_iff check_3cac3d42e318_7 e
example : tests check_3cac3d42e318_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第八条（节选）　编制公路规划应当符合国家和省环境保护、文物保护等法律、法规的规定。
规定要求核对
-/
def check_23b4da955db5_8 : Rule := ⟨.provisions, "编制公路规划", "符合", "国家和省环境保护、文物保护等法律、法规的规定", []⟩
theorem rule_23b4da955db5_8 (e : Evidence) :
    review check_23b4da955db5_8 e = .unmet ↔ gap check_23b4da955db5_8 e :=
  gap_iff check_23b4da955db5_8 e
example : tests check_23b4da955db5_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第十条（节选）　航道规划应当遵循统筹兼顾、综合利用、保护生态的原则。
并列原则核对
-/
def check_35f68b6191dd_10 : Rule := ⟨.principles, "航道规划", "遵循", "统筹兼顾", ["综合利用", "保护生态"]⟩
theorem rule_35f68b6191dd_10 (e : Evidence) :
    review check_35f68b6191dd_10 e = .unmet ↔ gap check_35f68b6191dd_10 e :=
  gap_iff check_35f68b6191dd_10 e
example : tests check_35f68b6191dd_10 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第十二条（节选）　在航道规划控制范围内，规划、建设永久性设施的，应当符合航道规划控制的要求。
规定要求核对
-/
def check_35f68b6191dd_12 : Rule := ⟨.provisions, "在航道规划控制范围内，规划、建设永久性设施的，", "符合", "航道规划控制的要求", []⟩
theorem rule_35f68b6191dd_12 (e : Evidence) :
    review check_35f68b6191dd_12 e = .unmet ↔ gap check_35f68b6191dd_12 e :=
  gap_iff check_35f68b6191dd_12 e
example : tests check_35f68b6191dd_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第十三条（节选）　航道、港口等基础设施建设项目的投资应当遵循科学决策、规范管理、风险可控的原则。
并列原则核对
-/
def check_35f68b6191dd_13 : Rule := ⟨.principles, "航道、港口等基础设施建设项目的投资", "遵循", "科学决策", ["规范管理", "风险可控"]⟩
theorem rule_35f68b6191dd_13 (e : Evidence) :
    review check_35f68b6191dd_13 e = .unmet ↔ gap check_35f68b6191dd_13 e :=
  gap_iff check_35f68b6191dd_13 e
example : tests check_35f68b6191dd_13 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第三十三条（节选）　村民委员会筹集村道建设和养护资金，应当遵循村民自愿、公平负担、量力而行的原则，
并列原则核对
-/
def check_9104310cc12f_33 : Rule := ⟨.principles, "村民委员会筹集村道建设和养护资金，", "遵循", "村民自愿", ["公平负担", "量力而行"]⟩
theorem rule_9104310cc12f_33 (e : Evidence) :
    review check_9104310cc12f_33 e = .unmet ↔ gap check_9104310cc12f_33 e :=
  gap_iff check_9104310cc12f_33 e
example : tests check_9104310cc12f_33 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840a4e10026
原文节选
第四条（节选）　劳动保障行政部门实施劳动保障监察，应当遵循合法、公正、公开的原则，
并列原则核对
-/
def check_693524add130_4 : Rule := ⟨.principles, "劳动保障行政部门实施劳动保障监察，", "遵循", "合法", ["公正", "公开"]⟩
theorem rule_693524add130_4 (e : Evidence) :
    review check_693524add130_4 e = .unmet ↔ gap check_693524add130_4 e :=
  gap_iff check_693524add130_4 e
example : tests check_693524add130_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第二十八条（节选）　在南水北调工程保护范围内，建设桥梁、码头、道路、渡口、管道、缆线、取水、排水等工程设施，应当符合防洪标准、岸线规划和其他技术要求，
标准规范核对
-/
def check_8c4887704ab6_28 : Rule := ⟨.technical, "在南水北调工程保护范围内，建设桥梁、码头、道路、渡口、管道、缆线、取水、排水等工程设施，", "符合", "防洪标准、岸线规划和其他技术要求", []⟩
theorem rule_8c4887704ab6_28 (e : Evidence) :
    review check_8c4887704ab6_28 e = .unmet ↔ gap check_8c4887704ab6_28 e :=
  gap_iff check_8c4887704ab6_28 e
example : tests check_8c4887704ab6_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850cf2e108e
原文节选
第十六条（节选）　历史文化名城城市规划区内的土地利用和各项建设必须符合历史文化名城保护规划。
规划方案核对
-/
def check_053fc9e6f8cb_16 : Rule := ⟨.planning, "历史文化名城城市规划区内的土地利用和各项建设", "符合", "历史文化名城保护规划", []⟩
theorem rule_053fc9e6f8cb_16 (e : Evidence) :
    review check_053fc9e6f8cb_16 e = .unmet ↔ gap check_053fc9e6f8cb_16 e :=
  gap_iff check_053fc9e6f8cb_16 e
example : tests check_053fc9e6f8cb_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850cf2e108e
原文节选
第十八条（节选）　历史文化名城的新区建设和旧城改造，应当符合保护规划要求，
规划方案核对
-/
def check_053fc9e6f8cb_18 : Rule := ⟨.planning, "历史文化名城的新区建设和旧城改造，", "符合", "保护规划要求", []⟩
theorem rule_053fc9e6f8cb_18 (e : Evidence) :
    review check_053fc9e6f8cb_18 e = .unmet ↔ gap check_053fc9e6f8cb_18 e :=
  gap_iff check_053fc9e6f8cb_18 e
example : tests check_053fc9e6f8cb_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第十七条（节选）　司法鉴定机构从事司法鉴定活动必须遵守法律、法规以及部门规章、行业技术规范。
标准规范核对
-/
def check_d3a4547c00b5_17 : Rule := ⟨.technical, "司法鉴定机构从事司法鉴定活动", "遵守", "法律、法规以及部门规章、行业技术规范", []⟩
theorem rule_d3a4547c00b5_17 (e : Evidence) :
    review check_d3a4547c00b5_17 e = .unmet ↔ gap check_d3a4547c00b5_17 e :=
  gap_iff check_d3a4547c00b5_17 e
example : tests check_d3a4547c00b5_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第二十三条（节选）　贮存工业固体废物的防护措施和建设工业固体废物贮存、处置的设施、场所，应当符合国家生态环境保护标准。
标准规范核对
-/
def check_044d9136fc0b_23 : Rule := ⟨.technical, "贮存工业固体废物的防护措施和建设工业固体废物贮存、处置的设施、场所，", "符合", "国家生态环境保护标准", []⟩
theorem rule_044d9136fc0b_23 (e : Evidence) :
    review check_044d9136fc0b_23 e = .unmet ↔ gap check_044d9136fc0b_23 e :=
  gap_iff check_044d9136fc0b_23 e
example : tests check_044d9136fc0b_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第三十六条（节选）　在地质遗迹保护区、地质公园内开展旅游活动，应当遵守地质遗迹保护区、地质公园的管理规定。
规定要求核对
-/
def check_c9dd69faef50_36 : Rule := ⟨.provisions, "在地质遗迹保护区、地质公园内开展旅游活动，", "遵守", "地质遗迹保护区、地质公园的管理规定", []⟩
theorem rule_c9dd69faef50_36 (e : Evidence) :
    review check_c9dd69faef50_36 e = .unmet ↔ gap check_c9dd69faef50_36 e :=
  gap_iff check_c9dd69faef50_36 e
example : tests check_c9dd69faef50_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第二十八条（节选）　计算商品房面积，应当执行国家房产测量规范标准。
标准规范核对
-/
def check_05959a896a9e_28 : Rule := ⟨.technical, "计算商品房面积，", "执行", "国家房产测量规范标准", []⟩
theorem rule_05959a896a9e_28 (e : Evidence) :
    review check_05959a896a9e_28 e = .unmet ↔ gap check_05959a896a9e_28 e :=
  gap_iff check_05959a896a9e_28 e
example : tests check_05959a896a9e_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第三条（节选）　土地使用者开发、利用、经营土地的活动，应当遵守法律、法规的规定，
规定要求核对
-/
def check_169e13b00238_3 : Rule := ⟨.provisions, "土地使用者开发、利用、经营土地的活动，", "遵守", "法律、法规的规定", []⟩
theorem rule_169e13b00238_3 (e : Evidence) :
    review check_169e13b00238_3 e = .unmet ↔ gap check_169e13b00238_3 e :=
  gap_iff check_169e13b00238_3 e
example : tests check_169e13b00238_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第三条（节选）　城镇排水与污水处理应当遵循尊重自然、统筹规划，
规划方案核对
-/
def check_3cca5c803ff5_3 : Rule := ⟨.planning, "城镇排水与污水处理", "遵循", "尊重自然、统筹规划", []⟩
theorem rule_3cca5c803ff5_3 (e : Evidence) :
    review check_3cca5c803ff5_3 e = .unmet ↔ gap check_3cca5c803ff5_3 e :=
  gap_iff check_3cca5c803ff5_3 e
example : tests check_3cca5c803ff5_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第四十一条（节选）　再生水利用设施的设计、施工、竣工验收，应当符合国家和本省有关标准和规范。
规定要求核对
-/
def check_3cca5c803ff5_41 : Rule := ⟨.provisions, "再生水利用设施的设计、施工、竣工验收，", "符合", "国家和本省有关标准和规范", []⟩
theorem rule_3cca5c803ff5_41 (e : Evidence) :
    review check_3cca5c803ff5_41 e = .unmet ↔ gap check_3cca5c803ff5_41 e :=
  gap_iff check_3cca5c803ff5_41 e
example : tests check_3cca5c803ff5_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第四十六条（节选）　污泥运输车辆应当符合密封、防水、防渗漏和防遗撒的标准。
标准规范核对
-/
def check_3cca5c803ff5_46 : Rule := ⟨.technical, "污泥运输车辆", "符合", "密封、防水、防渗漏和防遗撒的标准", []⟩
theorem rule_3cca5c803ff5_46 (e : Evidence) :
    review check_3cca5c803ff5_46 e = .unmet ↔ gap check_3cca5c803ff5_46 e :=
  gap_iff check_3cca5c803ff5_46 e
example : tests check_3cca5c803ff5_46 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第三十九条（节选）　在本省生产、进口、销售、办理注册登记的机动车、非道路移动机械及其发动机应当符合本省执行的污染物排放标准。
标准规范核对
-/
def check_770015c23e98_39 : Rule := ⟨.technical, "在本省生产、进口、销售、办理注册登记的机动车、非道路移动机械及其发动机", "符合", "本省执行的污染物排放标准", []⟩
theorem rule_770015c23e98_39 (e : Evidence) :
    review check_770015c23e98_39 e = .unmet ↔ gap check_770015c23e98_39 e :=
  gap_iff check_770015c23e98_39 e
example : tests check_770015c23e98_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文节选
第三条（节选）　安阳殷墟保护工作应当遵循统筹规划、分级负责、属地管理、有效保护、科学研究、合理利用的原则，
并列原则核对
-/
def check_76fb7f13717f_3 : Rule := ⟨.principles, "安阳殷墟保护工作", "遵循", "统筹规划", ["分级负责", "属地管理", "有效保护", "科学研究", "合理利用"]⟩
theorem rule_76fb7f13717f_3 (e : Evidence) :
    review check_76fb7f13717f_3 e = .unmet ↔ gap check_76fb7f13717f_3 e :=
  gap_iff check_76fb7f13717f_3 e
example : tests check_76fb7f13717f_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文节选
第二十三条（节选）　农产品生产企业、农民专业合作经济组织应当执行农产品质量安全标准，
标准规范核对
-/
def check_b94ffa642ef2_23 : Rule := ⟨.technical, "农产品生产企业、农民专业合作经济组织", "执行", "农产品质量安全标准", []⟩
theorem rule_b94ffa642ef2_23 (e : Evidence) :
    review check_b94ffa642ef2_23 e = .unmet ↔ gap check_b94ffa642ef2_23 e :=
  gap_iff check_b94ffa642ef2_23 e
example : tests check_b94ffa642ef2_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文节选
第二十九条（节选）　包装农产品的材料和使用的保鲜剂、防腐剂、添加剂等物质必须符合国家强制性技术规范要求。
规定要求核对
-/
def check_b94ffa642ef2_29 : Rule := ⟨.provisions, "包装农产品的材料和使用的保鲜剂、防腐剂、添加剂等物质", "符合", "国家强制性技术规范要求", []⟩
theorem rule_b94ffa642ef2_29 (e : Evidence) :
    review check_b94ffa642ef2_29 e = .unmet ↔ gap check_b94ffa642ef2_29 e :=
  gap_iff check_b94ffa642ef2_29 e
example : tests check_b94ffa642ef2_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第三十二条（节选）　未利用地转为建设用地，应当符合国土空间规划，
规划方案核对
-/
def check_c587b7d92cc5_32 : Rule := ⟨.planning, "未利用地转为建设用地，", "符合", "国土空间规划", []⟩
theorem rule_c587b7d92cc5_32 (e : Evidence) :
    review check_c587b7d92cc5_32 e = .unmet ↔ gap check_c587b7d92cc5_32 e :=
  gap_iff check_c587b7d92cc5_32 e
example : tests check_c587b7d92cc5_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第五十五条（节选）　农村村民建住宅，应当符合乡镇国土空间规划、村庄规划，
规划方案核对
-/
def check_c587b7d92cc5_55 : Rule := ⟨.planning, "农村村民建住宅，", "符合", "乡镇国土空间规划、村庄规划", []⟩
theorem rule_c587b7d92cc5_55 (e : Evidence) :
    review check_c587b7d92cc5_55 e = .unmet ↔ gap check_c587b7d92cc5_55 e :=
  gap_iff check_c587b7d92cc5_55 e
example : tests check_c587b7d92cc5_55 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第三条（节选）　制定和实施城乡规划，应当坚持城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则，
并列原则核对
-/
def check_dfa23be1148e_3 : Rule := ⟨.principles, "制定和实施城乡规划，", "坚持", "城乡统筹", ["合理布局", "节约土地", "集约发展和先规划后建设"]⟩
theorem rule_dfa23be1148e_3 (e : Evidence) :
    review check_dfa23be1148e_3 e = .unmet ↔ gap check_dfa23be1148e_3 e :=
  gap_iff check_dfa23be1148e_3 e
example : tests check_dfa23be1148e_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第十一条（节选）　制定城乡规划，应当遵守国家和本省的技术标准和规范，
规定要求核对
-/
def check_dfa23be1148e_11 : Rule := ⟨.provisions, "制定城乡规划，", "遵守", "国家和本省的技术标准和规范", []⟩
theorem rule_dfa23be1148e_11 (e : Evidence) :
    review check_dfa23be1148e_11 e = .unmet ↔ gap check_dfa23be1148e_11 e :=
  gap_iff check_dfa23be1148e_11 e
example : tests check_dfa23be1148e_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第二十一条（节选）　控制性详细规划必须符合城市、镇总体规划，
规划方案核对
-/
def check_dfa23be1148e_21 : Rule := ⟨.planning, "控制性详细规划", "符合", "城市、镇总体规划", []⟩
theorem rule_dfa23be1148e_21 (e : Evidence) :
    review check_dfa23be1148e_21 e = .unmet ↔ gap check_dfa23be1148e_21 e :=
  gap_iff check_dfa23be1148e_21 e
example : tests check_dfa23be1148e_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第三十条（节选）　旧城区改建应当遵循有利维护、合理利用、调整布局、逐步改善的原则，
并列原则核对
-/
def check_dfa23be1148e_30 : Rule := ⟨.principles, "旧城区改建", "遵循", "有利维护", ["合理利用", "调整布局", "逐步改善"]⟩
theorem rule_dfa23be1148e_30 (e : Evidence) :
    review check_dfa23be1148e_30 e = .unmet ↔ gap check_dfa23be1148e_30 e :=
  gap_iff check_dfa23be1148e_30 e
example : tests check_dfa23be1148e_30 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第三十五条（节选）　各项建设用地和建设工程应当符合城乡规划，
规划方案核对
-/
def check_dfa23be1148e_35 : Rule := ⟨.planning, "各项建设用地和建设工程", "符合", "城乡规划", []⟩
theorem rule_dfa23be1148e_35 (e : Evidence) :
    review check_dfa23be1148e_35 e = .unmet ↔ gap check_dfa23be1148e_35 e :=
  gap_iff check_dfa23be1148e_35 e
example : tests check_dfa23be1148e_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第三条（节选）　招标投标活动应当遵循公开、公平、公正和诚实信用的原则。
并列原则核对
-/
def check_25a91bd07b24_3 : Rule := ⟨.principles, "招标投标活动", "遵循", "公开", ["公平", "公正和诚实信用"]⟩
theorem rule_25a91bd07b24_3 (e : Evidence) :
    review check_25a91bd07b24_3 e = .unmet ↔ gap check_25a91bd07b24_3 e :=
  gap_iff check_25a91bd07b24_3 e
example : tests check_25a91bd07b24_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第十三条（节选）　在历史文化名城和历史文化街区、名镇、名村内进行工程建设应当符合保护规划的要求，
规划方案核对
-/
def check_25ba3f7da0ea_13 : Rule := ⟨.planning, "在历史文化名城和历史文化街区、名镇、名村内进行工程建设", "符合", "保护规划的要求", []⟩
theorem rule_25ba3f7da0ea_13 (e : Evidence) :
    review check_25ba3f7da0ea_13 e = .unmet ↔ gap check_25ba3f7da0ea_13 e :=
  gap_iff check_25ba3f7da0ea_13 e
example : tests check_25ba3f7da0ea_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第二十八条（节选）　植树造林必须遵守国家造林技术规程，
标准规范核对
-/
def check_e22dfacb51db_28 : Rule := ⟨.technical, "植树造林", "遵守", "国家造林技术规程", []⟩
theorem rule_e22dfacb51db_28 (e : Evidence) :
    review check_e22dfacb51db_28 e = .unmet ↔ gap check_e22dfacb51db_28 e :=
  gap_iff check_e22dfacb51db_28 e
example : tests check_e22dfacb51db_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第二十九条（节选）　税务部门应当执行国家有关减免税的规定；
规定要求核对
-/
def check_69a281abd2c7_29 : Rule := ⟨.provisions, "税务部门", "执行", "国家有关减免税的规定", []⟩
theorem rule_69a281abd2c7_29 (e : Evidence) :
    review check_69a281abd2c7_29 e = .unmet ↔ gap check_69a281abd2c7_29 e :=
  gap_iff check_69a281abd2c7_29 e
example : tests check_69a281abd2c7_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第十一条（节选）　建设水工程必须符合流域综合规划。
规划方案核对
-/
def check_3241d34b8d9a_11 : Rule := ⟨.planning, "建设水工程", "符合", "流域综合规划", []⟩
theorem rule_3241d34b8d9a_11 (e : Evidence) :
    review check_3241d34b8d9a_11 e = .unmet ↔ gap check_3241d34b8d9a_11 e :=
  gap_iff check_3241d34b8d9a_11 e
example : tests check_3241d34b8d9a_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第十条（节选）　矿山建设工程的设计文件，必须符合矿山安全规程和行业技术规范。
标准规范核对
-/
def check_6ecc53321c72_10 : Rule := ⟨.technical, "矿山建设工程的设计文件，", "符合", "矿山安全规程和行业技术规范", []⟩
theorem rule_6ecc53321c72_10 (e : Evidence) :
    review check_6ecc53321c72_10 e = .unmet ↔ gap check_6ecc53321c72_10 e :=
  gap_iff check_6ecc53321c72_10 e
example : tests check_6ecc53321c72_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第十六条（节选）　作业场所中有毒有害物质、井下空气含氧量以及温度、噪声等，必须符合国家标准或行业标准。
标准规范核对
-/
def check_6ecc53321c72_16 : Rule := ⟨.technical, "作业场所中有毒有害物质、井下空气含氧量以及温度、噪声等，", "符合", "国家标准或行业标准", []⟩
theorem rule_6ecc53321c72_16 (e : Evidence) :
    review check_6ecc53321c72_16 e = .unmet ↔ gap check_6ecc53321c72_16 e :=
  gap_iff check_6ecc53321c72_16 e
example : tests check_6ecc53321c72_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第七十八条（节选）　黄河文化保护传承弘扬应当坚持系统保护、活化传承、转化利用、协同推进、造福于民的原则，
并列原则核对
-/
def check_4cc19201a494_78 : Rule := ⟨.principles, "黄河文化保护传承弘扬", "坚持", "系统保护", ["活化传承", "转化利用", "协同推进", "造福于民"]⟩
theorem rule_4cc19201a494_78 (e : Evidence) :
    review check_4cc19201a494_78 e = .unmet ↔ gap check_4cc19201a494_78 e :=
  gap_iff check_4cc19201a494_78 e
example : tests check_4cc19201a494_78 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第十九条（节选）　设立广播电视发射台、转播台、差转台、微波台（站）应当遵守国家无线电管理的规定，
规定要求核对
-/
def check_ea0cb3dc4372_19 : Rule := ⟨.provisions, "设立广播电视发射台、转播台、差转台、微波台（站）", "遵守", "国家无线电管理的规定", []⟩
theorem rule_ea0cb3dc4372_19 (e : Evidence) :
    review check_ea0cb3dc4372_19 e = .unmet ↔ gap check_ea0cb3dc4372_19 e :=
  gap_iff check_ea0cb3dc4372_19 e
example : tests check_ea0cb3dc4372_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第二十三条（节选）　广播电视网的工程建设和使用的技术设备必须符合国家标准和行业标准。
标准规范核对
-/
def check_ea0cb3dc4372_23 : Rule := ⟨.technical, "广播电视网的工程建设和使用的技术设备", "符合", "国家标准和行业标准", []⟩
theorem rule_ea0cb3dc4372_23 (e : Evidence) :
    review check_ea0cb3dc4372_23 e = .unmet ↔ gap check_ea0cb3dc4372_23 e :=
  gap_iff check_ea0cb3dc4372_23 e
example : tests check_ea0cb3dc4372_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第三条（节选）　建筑市场管理应当坚持统一开放、公开公正、智慧高效、优化服务的原则。
并列原则核对
-/
def check_7e283fb819b8_3 : Rule := ⟨.principles, "建筑市场管理", "坚持", "统一开放", ["公开公正", "智慧高效", "优化服务"]⟩
theorem rule_7e283fb819b8_3 (e : Evidence) :
    review check_7e283fb819b8_3 e = .unmet ↔ gap check_7e283fb819b8_3 e :=
  gap_iff check_7e283fb819b8_3 e
example : tests check_7e283fb819b8_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第二十七条（节选）　银行、保险机构从事工程建设担保业务应当符合银行、保险机构监督管理的相关规定。
规定要求核对
-/
def check_7e283fb819b8_27 : Rule := ⟨.provisions, "银行、保险机构从事工程建设担保业务", "符合", "银行、保险机构监督管理的相关规定", []⟩
theorem rule_7e283fb819b8_27 (e : Evidence) :
    review check_7e283fb819b8_27 e = .unmet ↔ gap check_7e283fb819b8_27 e :=
  gap_iff check_7e283fb819b8_27 e
example : tests check_7e283fb819b8_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第四十一条（节选）　建筑材料、建筑构配件和设备，必须符合国家规定的质量标准，
标准规范核对
-/
def check_7e283fb819b8_41 : Rule := ⟨.technical, "建筑材料、建筑构配件和设备，", "符合", "国家规定的质量标准", []⟩
theorem rule_7e283fb819b8_41 (e : Evidence) :
    review check_7e283fb819b8_41 e = .unmet ↔ gap check_7e283fb819b8_41 e :=
  gap_iff check_7e283fb819b8_41 e
example : tests check_7e283fb819b8_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第四十四条（节选）　建设、勘察、设计、施工、工程监理及其他与建设工程安全生产、消防安全有关的单位，应当遵守安全生产、消防安全法律、法规的规定，
规定要求核对
-/
def check_7e283fb819b8_44 : Rule := ⟨.provisions, "建设、勘察、设计、施工、工程监理及其他与建设工程安全生产、消防安全有关的单位，", "遵守", "安全生产、消防安全法律、法规的规定", []⟩
theorem rule_7e283fb819b8_44 (e : Evidence) :
    review check_7e283fb819b8_44 e = .unmet ↔ gap check_7e283fb819b8_44 e :=
  gap_iff check_7e283fb819b8_44 e
example : tests check_7e283fb819b8_44 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第十条（节选）　工程质量监督机构在监督工作中应当坚持科学、客观、公正的原则，
并列原则核对
-/
def check_904001405ac8_10 : Rule := ⟨.principles, "工程质量监督机构在监督工作中", "坚持", "科学", ["客观", "公正"]⟩
theorem rule_904001405ac8_10 (e : Evidence) :
    review check_904001405ac8_10 e = .unmet ↔ gap check_904001405ac8_10 e :=
  gap_iff check_904001405ac8_10 e
example : tests check_904001405ac8_10 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省开封城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87942176f
原文节选
第十七条（节选）　在开封城墙建设控制地带内进行的建设工程，应当符合开封城墙保护规划，
规划方案核对
-/
def check_56719b7be624_17 : Rule := ⟨.planning, "在开封城墙建设控制地带内进行的建设工程，", "符合", "开封城墙保护规划", []⟩
theorem rule_56719b7be624_17 (e : Evidence) :
    review check_56719b7be624_17 e = .unmet ↔ gap check_56719b7be624_17 e :=
  gap_iff check_56719b7be624_17 e
example : tests check_56719b7be624_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第九条（节选）　扶贫对象的识别和退出，应当坚持客观公正、程序规范、群众认可、社会认同、精准识别、精准退出的原则。
并列原则核对
-/
def check_67d22869f36d_9 : Rule := ⟨.principles, "扶贫对象的识别和退出，", "坚持", "客观公正", ["程序规范", "群众认可", "社会认同", "精准识别", "精准退出"]⟩
theorem rule_67d22869f36d_9 (e : Evidence) :
    review check_67d22869f36d_9 e = .unmet ↔ gap check_67d22869f36d_9 e :=
  gap_iff check_67d22869f36d_9 e
example : tests check_67d22869f36d_9 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第五条（节选）　政府非税收入管理应当坚持依法、公开、高效和便民的原则。
并列原则核对
-/
def check_f9862573d194_5 : Rule := ⟨.principles, "政府非税收入管理", "坚持", "依法", ["公开", "高效和便民"]⟩
theorem rule_f9862573d194_5 (e : Evidence) :
    review check_f9862573d194_5 e = .unmet ↔ gap check_f9862573d194_5 e :=
  gap_iff check_f9862573d194_5 e
example : tests check_f9862573d194_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第三条（节选）　发展数字经济应当遵循统筹规划、市场主导、创新引领、共建共享、包容审慎、数据安全的原则。
并列原则核对
-/
def check_377cd21f679c_3 : Rule := ⟨.principles, "发展数字经济", "遵循", "统筹规划", ["市场主导", "创新引领", "共建共享", "包容审慎", "数据安全"]⟩
theorem rule_377cd21f679c_3 (e : Evidence) :
    review check_377cd21f679c_3 e = .unmet ↔ gap check_377cd21f679c_3 e :=
  gap_iff check_377cd21f679c_3 e
example : tests check_377cd21f679c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第十一条（节选）　数字基础设施建设应当遵循安全可靠、自主可控的原则。
并列原则核对
-/
def check_377cd21f679c_11 : Rule := ⟨.principles, "数字基础设施建设", "遵循", "安全可靠", ["自主可控"]⟩
theorem rule_377cd21f679c_11 (e : Evidence) :
    review check_377cd21f679c_11 e = .unmet ↔ gap check_377cd21f679c_11 e :=
  gap_iff check_377cd21f679c_11 e
example : tests check_377cd21f679c_11 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第四条（节选）　开发利用旅游资源，应当遵循规划先行、保护优先、有序开发、永续利用的原则。
并列原则核对
-/
def check_3a12a0ee0679_4 : Rule := ⟨.principles, "开发利用旅游资源，", "遵循", "规划先行", ["保护优先", "有序开发", "永续利用"]⟩
theorem rule_3a12a0ee0679_4 (e : Evidence) :
    review check_3a12a0ee0679_4 e = .unmet ↔ gap check_3a12a0ee0679_4 e :=
  gap_iff check_3a12a0ee0679_4 e
example : tests check_3a12a0ee0679_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第二十六条（节选）　开发利用旅游资源应当符合旅游发展规划，
规划方案核对
-/
def check_3a12a0ee0679_26 : Rule := ⟨.planning, "开发利用旅游资源", "符合", "旅游发展规划", []⟩
theorem rule_3a12a0ee0679_26 (e : Evidence) :
    review check_3a12a0ee0679_26 e = .unmet ↔ gap check_3a12a0ee0679_26 e :=
  gap_iff check_3a12a0ee0679_26 e
example : tests check_3a12a0ee0679_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第二十九条（节选）　国有旅游资源经营权依法出让的，应当遵循公开、公平和公正的原则，
并列原则核对
-/
def check_3a12a0ee0679_29 : Rule := ⟨.principles, "国有旅游资源经营权依法出让的，", "遵循", "公开", ["公平和公正"]⟩
theorem rule_3a12a0ee0679_29 (e : Evidence) :
    review check_3a12a0ee0679_29 e = .unmet ↔ gap check_3a12a0ee0679_29 e :=
  gap_iff check_3a12a0ee0679_29 e
example : tests check_3a12a0ee0679_29 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第七十二条（节选）　设置景区导识标志，应当符合国家相关规范标准。
标准规范核对
-/
def check_3a12a0ee0679_72 : Rule := ⟨.technical, "设置景区导识标志，", "符合", "国家相关规范标准", []⟩
theorem rule_3a12a0ee0679_72 (e : Evidence) :
    review check_3a12a0ee0679_72 e = .unmet ↔ gap check_3a12a0ee0679_72 e :=
  gap_iff check_3a12a0ee0679_72 e
example : tests check_3a12a0ee0679_72 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文节选
第四条（节选）　机关运行保障工作应当坚持服务为本、依法保障、厉行节约、安全有序、务实高效、公开透明的原则。
并列原则核对
-/
def check_adac27b83a11_4 : Rule := ⟨.principles, "机关运行保障工作", "坚持", "服务为本", ["依法保障", "厉行节约", "安全有序", "务实高效", "公开透明"]⟩
theorem rule_adac27b83a11_4 (e : Evidence) :
    review check_adac27b83a11_4 e = .unmet ↔ gap check_adac27b83a11_4 e :=
  gap_iff check_adac27b83a11_4 e
example : tests check_adac27b83a11_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第十八条（节选）　制定团体标准，应当遵循开放、透明、公平的原则，
并列原则核对
-/
def check_e1751eec006a_18 : Rule := ⟨.principles, "制定团体标准，", "遵循", "开放", ["透明", "公平"]⟩
theorem rule_e1751eec006a_18 (e : Evidence) :
    review check_e1751eec006a_18 e = .unmet ↔ gap check_e1751eec006a_18 e :=
  gap_iff check_e1751eec006a_18 e
example : tests check_e1751eec006a_18 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第十三条（节选）　各级各类档案馆的设置和管理应当符合国家有关规定。
规定要求核对
-/
def check_072672fd3846_13 : Rule := ⟨.provisions, "各级各类档案馆的设置和管理", "符合", "国家有关规定", []⟩
theorem rule_072672fd3846_13 (e : Evidence) :
    review check_072672fd3846_13 e = .unmet ↔ gap check_072672fd3846_13 e :=
  gap_iff check_072672fd3846_13 e
example : tests check_072672fd3846_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第五条（节选）　机场管理应当遵循统一、安全、高效、规范的原则。
并列原则核对
-/
def check_4f52c375c26f_5 : Rule := ⟨.principles, "机场管理", "遵循", "统一", ["安全", "高效", "规范"]⟩
theorem rule_4f52c375c26f_5 (e : Evidence) :
    review check_4f52c375c26f_5 e = .unmet ↔ gap check_4f52c375c26f_5 e :=
  gap_iff check_4f52c375c26f_5 e
example : tests check_4f52c375c26f_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第七条（节选）　在机场总体规划范围内新建、改建、扩建工程项目，应当符合机场总体规划，
规划方案核对
-/
def check_4f52c375c26f_7 : Rule := ⟨.planning, "在机场总体规划范围内新建、改建、扩建工程项目，", "符合", "机场总体规划", []⟩
theorem rule_4f52c375c26f_7 (e : Evidence) :
    review check_4f52c375c26f_7 e = .unmet ↔ gap check_4f52c375c26f_7 e :=
  gap_iff check_4f52c375c26f_7 e
example : tests check_4f52c375c26f_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第八条（节选）　在机场范围内设置广告设施，应当符合机场广告设置规划。
规划方案核对
-/
def check_4f52c375c26f_8 : Rule := ⟨.planning, "在机场范围内设置广告设施，", "符合", "机场广告设置规划", []⟩
theorem rule_4f52c375c26f_8 (e : Evidence) :
    review check_4f52c375c26f_8 e = .unmet ↔ gap check_4f52c375c26f_8 e :=
  gap_iff check_4f52c375c26f_8 e
example : tests check_4f52c375c26f_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省气候资源保护与开发利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164d43074736f9e
原文节选
第十三条（节选）　气候资源探测应当执行国家气象探测标准和规范，
规定要求核对
-/
def check_aa763e748043_13 : Rule := ⟨.provisions, "气候资源探测", "执行", "国家气象探测标准和规范", []⟩
theorem rule_aa763e748043_13 (e : Evidence) :
    review check_aa763e748043_13 e = .unmet ↔ gap check_aa763e748043_13 e :=
  gap_iff check_aa763e748043_13 e
example : tests check_aa763e748043_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省气候资源保护与开发利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164d43074736f9e
原文节选
第十五条（节选）　气候资源探测资料的收集、审核、处理、存储、传输应当遵守国家有关技术规范、安全和保密规定。
规定要求核对
-/
def check_aa763e748043_15 : Rule := ⟨.provisions, "气候资源探测资料的收集、审核、处理、存储、传输", "遵守", "国家有关技术规范、安全和保密规定", []⟩
theorem rule_aa763e748043_15 (e : Evidence) :
    review check_aa763e748043_15 e = .unmet ↔ gap check_aa763e748043_15 e :=
  gap_iff check_aa763e748043_15 e
example : tests check_aa763e748043_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第九条（节选）　水利工程建设规划应当符合国土空间规划、区域和流域相关规划，
规划方案核对
-/
def check_f39e607db339_9 : Rule := ⟨.planning, "水利工程建设规划", "符合", "国土空间规划、区域和流域相关规划", []⟩
theorem rule_f39e607db339_9 (e : Evidence) :
    review check_f39e607db339_9 e = .unmet ↔ gap check_f39e607db339_9 e :=
  gap_iff check_f39e607db339_9 e
example : tests check_f39e607db339_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第十二条（节选）　水利工程设计、建设应当符合建筑安全规程和相关技术规范，
标准规范核对
-/
def check_f39e607db339_12 : Rule := ⟨.technical, "水利工程设计、建设", "符合", "建筑安全规程和相关技术规范", []⟩
theorem rule_f39e607db339_12 (e : Evidence) :
    review check_f39e607db339_12 e = .unmet ↔ gap check_f39e607db339_12 e :=
  gap_iff check_f39e607db339_12 e
example : tests check_f39e607db339_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第三十四条（节选）　确需利用坝顶、堤顶兼做公路的，应当满足水利工程安全运行要求，
规定要求核对
-/
def check_f39e607db339_34 : Rule := ⟨.provisions, "确需利用坝顶、堤顶兼做公路的，", "满足", "水利工程安全运行要求", []⟩
theorem rule_f39e607db339_34 (e : Evidence) :
    review check_f39e607db339_34 e = .unmet ↔ gap check_f39e607db339_34 e :=
  gap_iff check_f39e607db339_34 e
example : tests check_f39e607db339_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第三十八条（节选）　地图的编制、出版、展示、登载以及更新应当遵守国家有关地图编制标准、地图内容表示、地图审核的规定。
规定要求核对
-/
def check_8d56befcd458_38 : Rule := ⟨.provisions, "地图的编制、出版、展示、登载以及更新", "遵守", "国家有关地图编制标准、地图内容表示、地图审核的规定", []⟩
theorem rule_8d56befcd458_38 (e : Evidence) :
    review check_8d56befcd458_38 e = .unmet ↔ gap check_8d56befcd458_38 e :=
  gap_iff check_8d56befcd458_38 e
example : tests check_8d56befcd458_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第十三条（节选）　提供消费环境和场所的经营者，其经营场地、服务设施、店堂装饰、商品陈列等，应当符合保障消费者人身、财产安全的要求。
规定要求核对
-/
def check_c45a9b0f604d_13 : Rule := ⟨.provisions, "提供消费环境和场所的经营者，其经营场地、服务设施、店堂装饰、商品陈列等，", "符合", "保障消费者人身、财产安全的要求", []⟩
theorem rule_c45a9b0f604d_13 (e : Evidence) :
    review check_c45a9b0f604d_13 e = .unmet ↔ gap check_c45a9b0f604d_13 e :=
  gap_iff check_c45a9b0f604d_13 e
example : tests check_c45a9b0f604d_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第十八条（节选）　价格认定工作应当坚持依法、公正、科学、高效的原则。
并列原则核对
-/
def check_7a7a9e3bc31f_18 : Rule := ⟨.principles, "价格认定工作", "坚持", "依法", ["公正", "科学", "高效"]⟩
theorem rule_7a7a9e3bc31f_18 (e : Evidence) :
    review check_7a7a9e3bc31f_18 e = .unmet ↔ gap check_7a7a9e3bc31f_18 e :=
  gap_iff check_7a7a9e3bc31f_18 e
example : tests check_7a7a9e3bc31f_18 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第三十五条（节选）　涉案财物先行处置应当坚持公平、公正、公开的原则。
并列原则核对
-/
def check_7a7a9e3bc31f_35 : Rule := ⟨.principles, "涉案财物先行处置", "坚持", "公平", ["公正", "公开"]⟩
theorem rule_7a7a9e3bc31f_35 (e : Evidence) :
    review check_7a7a9e3bc31f_35 e = .unmet ↔ gap check_7a7a9e3bc31f_35 e :=
  gap_iff check_7a7a9e3bc31f_35 e
example : tests check_7a7a9e3bc31f_35 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第四条（节选）　湿地保护应当坚持保护优先、严格管理、系统治理、科学修复、合理利用的原则，
并列原则核对
-/
def check_759913f3cad4_4 : Rule := ⟨.principles, "湿地保护", "坚持", "保护优先", ["严格管理", "系统治理", "科学修复", "合理利用"]⟩
theorem rule_759913f3cad4_4 (e : Evidence) :
    review check_759913f3cad4_4 e = .unmet ↔ gap check_759913f3cad4_4 e :=
  gap_iff check_759913f3cad4_4 e
example : tests check_759913f3cad4_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第二十六条（节选）　利用列入名录的湿地从事科研、旅游等活动，应当符合湿地保护规划，
规划方案核对
-/
def check_759913f3cad4_26 : Rule := ⟨.planning, "利用列入名录的湿地从事科研、旅游等活动，", "符合", "湿地保护规划", []⟩
theorem rule_759913f3cad4_26 (e : Evidence) :
    review check_759913f3cad4_26 e = .unmet ↔ gap check_759913f3cad4_26 e :=
  gap_iff check_759913f3cad4_26 e
example : tests check_759913f3cad4_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第二十一条（节选）　管道燃气特许经营应当遵循公开、公平、公正和公共利益优先的原则。
并列原则核对
-/
def check_1132a22bf4fd_21 : Rule := ⟨.principles, "管道燃气特许经营", "遵循", "公开", ["公平", "公正和公共利益优先"]⟩
theorem rule_1132a22bf4fd_21 (e : Evidence) :
    review check_1132a22bf4fd_21 e = .unmet ↔ gap check_1132a22bf4fd_21 e :=
  gap_iff check_1132a22bf4fd_21 e
example : tests check_1132a22bf4fd_21 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第三十九条（节选）　生产、销售的燃气燃烧器具应当符合国家强制性标准，
标准规范核对
-/
def check_1132a22bf4fd_39 : Rule := ⟨.technical, "生产、销售的燃气燃烧器具", "符合", "国家强制性标准", []⟩
theorem rule_1132a22bf4fd_39 (e : Evidence) :
    review check_1132a22bf4fd_39 e = .unmet ↔ gap check_1132a22bf4fd_39 e :=
  gap_iff check_1132a22bf4fd_39 e
example : tests check_1132a22bf4fd_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第四十条（节选）　燃气燃烧器具的安装、维修应当符合国家有关标准。
标准规范核对
-/
def check_1132a22bf4fd_40 : Rule := ⟨.technical, "燃气燃烧器具的安装、维修", "符合", "国家有关标准", []⟩
theorem rule_1132a22bf4fd_40 (e : Evidence) :
    review check_1132a22bf4fd_40 e = .unmet ↔ gap check_1132a22bf4fd_40 e :=
  gap_iff check_1132a22bf4fd_40 e
example : tests check_1132a22bf4fd_40 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第四十四条（节选）　改动方案应当符合燃气发展规划，
规划方案核对
-/
def check_1132a22bf4fd_44 : Rule := ⟨.planning, "改动方案", "符合", "燃气发展规划", []⟩
theorem rule_1132a22bf4fd_44 (e : Evidence) :
    review check_1132a22bf4fd_44 e = .unmet ↔ gap check_1132a22bf4fd_44 e :=
  gap_iff check_1132a22bf4fd_44 e
example : tests check_1132a22bf4fd_44 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第十五条（节选）　新建物业管理区域内的供水、供电、供气、供热等专业经营设施设备及其安装，应当符合国家技术标准和专业技术规范。
标准规范核对
-/
def check_f97e84ca3def_15 : Rule := ⟨.technical, "新建物业管理区域内的供水、供电、供气、供热等专业经营设施设备及其安装，", "符合", "国家技术标准和专业技术规范", []⟩
theorem rule_f97e84ca3def_15 (e : Evidence) :
    review check_f97e84ca3def_15 e = .unmet ↔ gap check_f97e84ca3def_15 e :=
  gap_iff check_f97e84ca3def_15 e
example : tests check_f97e84ca3def_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第三条（节选）　本省电信业的发展应当遵循统筹规划、合理布局、共建共享、公平竞争、权益保障、畅通安全和便捷普惠的原则。
并列原则核对
-/
def check_c2668f00ea28_3 : Rule := ⟨.principles, "本省电信业的发展", "遵循", "统筹规划", ["合理布局", "共建共享", "公平竞争", "权益保障", "畅通安全和便捷普惠"]⟩
theorem rule_c2668f00ea28_3 (e : Evidence) :
    review check_c2668f00ea28_3 e = .unmet ↔ gap check_c2668f00ea28_3 e :=
  gap_iff check_c2668f00ea28_3 e
example : tests check_c2668f00ea28_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第十七条（节选）　新建、改建、扩建电信基础设施，应当符合国土空间规划，
规划方案核对
-/
def check_c2668f00ea28_17 : Rule := ⟨.planning, "新建、改建、扩建电信基础设施，", "符合", "国土空间规划", []⟩
theorem rule_c2668f00ea28_17 (e : Evidence) :
    review check_c2668f00ea28_17 e = .unmet ↔ gap check_c2668f00ea28_17 e :=
  gap_iff check_c2668f00ea28_17 e
example : tests check_c2668f00ea28_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第三十五条（节选）　电信业务经营者和互联网信息服务提供者收集、使用电信用户个人信息，应当遵循合法、正当、必要的原则，
并列原则核对
-/
def check_c2668f00ea28_35 : Rule := ⟨.principles, "电信业务经营者和互联网信息服务提供者收集、使用电信用户个人信息，", "遵循", "合法", ["正当", "必要"]⟩
theorem rule_c2668f00ea28_35 (e : Evidence) :
    review check_c2668f00ea28_35 e = .unmet ↔ gap check_c2668f00ea28_35 e :=
  gap_iff check_c2668f00ea28_35 e
example : tests check_c2668f00ea28_35 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第十三条（节选）　盐产品的包装及标识应当符合国家有关规定。
规定要求核对
-/
def check_8dffd0848354_13 : Rule := ⟨.provisions, "盐产品的包装及标识", "符合", "国家有关规定", []⟩
theorem rule_8dffd0848354_13 (e : Evidence) :
    review check_8dffd0848354_13 e = .unmet ↔ gap check_8dffd0848354_13 e :=
  gap_iff check_8dffd0848354_13 e
example : tests check_8dffd0848354_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第四条（节选）　社会信用建设应当坚持政府推动、社会共建、统筹规划、信息共享、奖惩结合的原则。
并列原则核对
-/
def check_d26d6050f7b1_4 : Rule := ⟨.principles, "社会信用建设", "坚持", "政府推动", ["社会共建", "统筹规划", "信息共享", "奖惩结合"]⟩
theorem rule_d26d6050f7b1_4 (e : Evidence) :
    review check_d26d6050f7b1_4 e = .unmet ↔ gap check_d26d6050f7b1_4 e :=
  gap_iff check_d26d6050f7b1_4 e
example : tests check_d26d6050f7b1_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第三十九条（节选）　省、省辖市信用信息共享平台应当符合国家网络安全及网络安全等级保护要求，
规定要求核对
-/
def check_d26d6050f7b1_39 : Rule := ⟨.provisions, "省、省辖市信用信息共享平台", "符合", "国家网络安全及网络安全等级保护要求", []⟩
theorem rule_d26d6050f7b1_39 (e : Evidence) :
    review check_d26d6050f7b1_39 e = .unmet ↔ gap check_d26d6050f7b1_39 e :=
  gap_iff check_d26d6050f7b1_39 e
example : tests check_d26d6050f7b1_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第五十条（节选）　信用服务机构收集、整理社会信用信息、提供信用产品应当遵循客观、公正、审慎的原则，
并列原则核对
-/
def check_d26d6050f7b1_50 : Rule := ⟨.principles, "信用服务机构收集、整理社会信用信息、提供信用产品", "遵循", "客观", ["公正", "审慎"]⟩
theorem rule_d26d6050f7b1_50 (e : Evidence) :
    review check_d26d6050f7b1_50 e = .unmet ↔ gap check_d26d6050f7b1_50 e :=
  gap_iff check_d26d6050f7b1_50 e
example : tests check_d26d6050f7b1_50 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第九条（节选）　绿色建筑发展专项规划应当符合国土空间总体规划，
规划方案核对
-/
def check_9e22f5844bb1_9 : Rule := ⟨.planning, "绿色建筑发展专项规划", "符合", "国土空间总体规划", []⟩
theorem rule_9e22f5844bb1_9 (e : Evidence) :
    review check_9e22f5844bb1_9 e = .unmet ↔ gap check_9e22f5844bb1_9 e :=
  gap_iff check_9e22f5844bb1_9 e
example : tests check_9e22f5844bb1_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省职业培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af9de6dee
原文节选
第三条（节选）　职业培训应当坚持城乡统筹、就业导向、技能为本、终身培训的原则，
并列原则核对
-/
def check_04015588d653_3 : Rule := ⟨.principles, "职业培训", "坚持", "城乡统筹", ["就业导向", "技能为本", "终身培训"]⟩
theorem rule_04015588d653_3 (e : Evidence) :
    review check_04015588d653_3 e = .unmet ↔ gap check_04015588d653_3 e :=
  gap_iff check_04015588d653_3 e
example : tests check_04015588d653_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dc5a4e9016c
原文节选
第三十八条（节选）　职业学校学生应当遵守法律、法规和学生行为规范，
规定要求核对
-/
def check_c0c90a627d25_38 : Rule := ⟨.provisions, "职业学校学生", "遵守", "法律、法规和学生行为规范", []⟩
theorem rule_c0c90a627d25_38 (e : Evidence) :
    review check_c0c90a627d25_38 e = .unmet ↔ gap check_c0c90a627d25_38 e :=
  gap_iff check_c0c90a627d25_38 e
example : tests check_c0c90a627d25_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文节选
第十三条（节选）　涉及有害作业的新建、改建、扩建、技术改造和技术引进等建设项目的选址、设计和施工必须符合国家卫生标准和有关规定，
规定要求核对
-/
def check_4b98b7353f48_13 : Rule := ⟨.provisions, "涉及有害作业的新建、改建、扩建、技术改造和技术引进等建设项目的选址、设计和施工", "符合", "国家卫生标准和有关规定", []⟩
theorem rule_4b98b7353f48_13 (e : Evidence) :
    review check_4b98b7353f48_13 e = .unmet ↔ gap check_4b98b7353f48_13 e :=
  gap_iff check_4b98b7353f48_13 e
example : tests check_4b98b7353f48_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第三条（节选）　节约用水工作应当坚持节水优先、人水和谐、统筹规划、科学配置、总量控制、高效利用、因地制宜、分类指导的原则，
并列原则核对
-/
def check_4e4c26197269_3 : Rule := ⟨.principles, "节约用水工作", "坚持", "节水优先", ["人水和谐", "统筹规划", "科学配置", "总量控制", "高效利用", "因地制宜", "分类指导"]⟩
theorem rule_4e4c26197269_3 (e : Evidence) :
    review check_4e4c26197269_3 e = .unmet ↔ gap check_4e4c26197269_3 e :=
  gap_iff check_4e4c26197269_3 e
example : tests check_4e4c26197269_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第二十六条（节选）　政府投资的国家机关、学校、医院、博物馆、科技馆、体育馆、保障性住房等建筑，以及单体建筑面积超过两万平方米的机场、车站、宾馆、饭店、商场、写字楼等大型公共建筑，应当执行绿色建筑标准。
标准规范核对
-/
def check_2c3736ee30c7_26 : Rule := ⟨.technical, "政府投资的国家机关、学校、医院、博物馆、科技馆、体育馆、保障性住房等建筑，以及单体建筑面积超过两万平方米的机场、车站、宾馆、饭店、商场、写字楼等大型公共建筑，", "执行", "绿色建筑标准", []⟩
theorem rule_2c3736ee30c7_26 (e : Evidence) :
    review check_2c3736ee30c7_26 e = .unmet ↔ gap check_2c3736ee30c7_26 e :=
  gap_iff check_2c3736ee30c7_26 e
example : tests check_2c3736ee30c7_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第十七条（节选）　其净含量标注方法和计量偏差必须符合国家和省有关规定。
规定要求核对
-/
def check_12406aee531a_17 : Rule := ⟨.provisions, "其净含量标注方法和计量偏差", "符合", "国家和省有关规定", []⟩
theorem rule_12406aee531a_17 (e : Evidence) :
    review check_12406aee531a_17 e = .unmet ↔ gap check_12406aee531a_17 e :=
  gap_iff check_12406aee531a_17 e
example : tests check_12406aee531a_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第二十五条（节选）　经营快递业务的企业及其从业人员应当遵守快递业务操作规范，
标准规范核对
-/
def check_4bce119aadf3_25 : Rule := ⟨.technical, "经营快递业务的企业及其从业人员", "遵守", "快递业务操作规范", []⟩
theorem rule_4bce119aadf3_25 (e : Evidence) :
    review check_4bce119aadf3_25 e = .unmet ↔ gap check_4bce119aadf3_25 e :=
  gap_iff check_4bce119aadf3_25 e
example : tests check_4bce119aadf3_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文节选
第三条（节选）　促进革命老区振兴发展应当坚持统筹规划、重点扶持、精准施策、分类推进的原则。
并列原则核对
-/
def check_55b46a71c163_3 : Rule := ⟨.principles, "促进革命老区振兴发展", "坚持", "统筹规划", ["重点扶持", "精准施策", "分类推进"]⟩
theorem rule_55b46a71c163_3 (e : Evidence) :
    review check_55b46a71c163_3 e = .unmet ↔ gap check_55b46a71c163_3 e :=
  gap_iff check_55b46a71c163_3 e
example : tests check_55b46a71c163_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第三十条（节选）　高标准粮田施用的肥料和作为肥料的垃圾、污泥应当符合国家有关标准。
标准规范核对
-/
def check_5a858afb2679_30 : Rule := ⟨.technical, "高标准粮田施用的肥料和作为肥料的垃圾、污泥", "符合", "国家有关标准", []⟩
theorem rule_5a858afb2679_30 (e : Evidence) :
    review check_5a858afb2679_30 e = .unmet ↔ gap check_5a858afb2679_30 e :=
  gap_iff check_5a858afb2679_30 e
example : tests check_5a858afb2679_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第八条（节选）　编制高速公路规划应当符合国土空间规划，
规划方案核对
-/
def check_36a9e4726305_8 : Rule := ⟨.planning, "编制高速公路规划", "符合", "国土空间规划", []⟩
theorem rule_36a9e4726305_8 (e : Evidence) :
    review check_36a9e4726305_8 e = .unmet ↔ gap check_36a9e4726305_8 e :=
  gap_iff check_36a9e4726305_8 e
example : tests check_36a9e4726305_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文节选
第三条（节选）　黄河工程管理，应当坚持统一规划、分级管理、精简高效的原则，
并列原则核对
-/
def check_c05832e41427_3 : Rule := ⟨.principles, "黄河工程管理，", "坚持", "统一规划", ["分级管理", "精简高效"]⟩
theorem rule_c05832e41427_3 (e : Evidence) :
    review check_c05832e41427_3 e = .unmet ↔ gap check_c05832e41427_3 e :=
  gap_iff check_c05832e41427_3 e
example : tests check_c05832e41427_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第十七条（节选）　黄河河道的整治与建设，应当符合国家规定的防洪标准、通航标准和其他有关技术规范，
标准规范核对
-/
def check_af5bc69ebd3e_17 : Rule := ⟨.technical, "黄河河道的整治与建设，", "符合", "国家规定的防洪标准、通航标准和其他有关技术规范", []⟩
theorem rule_af5bc69ebd3e_17 (e : Evidence) :
    review check_af5bc69ebd3e_17 e = .unmet ↔ gap check_af5bc69ebd3e_17 e :=
  gap_iff check_af5bc69ebd3e_17 e
example : tests check_af5bc69ebd3e_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第二十四条（节选）　其工程建设方案以及应急防护措施必须符合防洪标准和有关技术要求。
标准规范核对
-/
def check_ae42efeacc0d_24 : Rule := ⟨.technical, "其工程建设方案以及应急防护措施", "符合", "防洪标准和有关技术要求", []⟩
theorem rule_ae42efeacc0d_24 (e : Evidence) :
    review check_ae42efeacc0d_24 e = .unmet ↔ gap check_ae42efeacc0d_24 e :=
  gap_iff check_ae42efeacc0d_24 e
example : tests check_ae42efeacc0d_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《漯河市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f446153205cb6
原文节选
第十六条（节选）　居民住宅区地下车位（库）安装充电设施，应当遵守消防安全管理相关规定。
规定要求核对
-/
def check_0c1eaaead68c_16 : Rule := ⟨.provisions, "居民住宅区地下车位（库）安装充电设施，", "遵守", "消防安全管理相关规定", []⟩
theorem rule_0c1eaaead68c_16 (e : Evidence) :
    review check_0c1eaaead68c_16 e = .unmet ↔ gap check_0c1eaaead68c_16 e :=
  gap_iff check_0c1eaaead68c_16 e
example : tests check_0c1eaaead68c_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《漯河市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f446153205cb6
原文节选
第十七条（节选）　装饰装修所用建筑材料、建筑构配件和设备的防火性能以及选用的消防产品，必须符合国家现行有关标准的规定。
规定要求核对
-/
def check_0c1eaaead68c_17 : Rule := ⟨.provisions, "装饰装修所用建筑材料、建筑构配件和设备的防火性能以及选用的消防产品，", "符合", "国家现行有关标准的规定", []⟩
theorem rule_0c1eaaead68c_17 (e : Evidence) :
    review check_0c1eaaead68c_17 e = .unmet ↔ gap check_0c1eaaead68c_17 e :=
  gap_iff check_0c1eaaead68c_17 e
example : tests check_0c1eaaead68c_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第十三条（节选）　实验区内的建设项目应当符合实验区分区规划和控制性详细规划。
规划方案核对
-/
def check_06a9b1e47c9b_13 : Rule := ⟨.planning, "实验区内的建设项目", "符合", "实验区分区规划和控制性详细规划", []⟩
theorem rule_06a9b1e47c9b_13 (e : Evidence) :
    review check_06a9b1e47c9b_13 e = .unmet ↔ gap check_06a9b1e47c9b_13 e :=
  gap_iff check_06a9b1e47c9b_13 e
example : tests check_06a9b1e47c9b_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
