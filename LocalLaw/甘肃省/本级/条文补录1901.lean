import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第十四条（节选）　鼓励高等院校设置知识产权专业，培养知识产权专业人才。
政策表述与事项
-/
def check_a8fc664d59d5_14 : Rule := ⟨"", [.encourage], .none, "高等院校设置知识产权专业，培养知识产权专业人才"⟩
theorem rule_a8fc664d59d5_14 (e : Evidence) (cs : List Claim) :
    review check_a8fc664d59d5_14 e cs = .matchesText ↔ applies check_a8fc664d59d5_14 e cs :=
  matches_iff check_a8fc664d59d5_14 e cs
example : tests check_a8fc664d59d5_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第二十八条（节选）　支持企业开发中医特色诊疗设备、中医健身器械、中药兽药等新产品，推进中医药产业创新升级。
政策表述与事项
-/
def check_67c369af68a3_28 : Rule := ⟨"", [.support], .none, "企业开发中医特色诊疗设备、中医健身器械、中药兽药等新产品，推进中医药产业创新升级"⟩
theorem rule_67c369af68a3_28 (e : Evidence) (cs : List Claim) :
    review check_67c369af68a3_28 e cs = .matchesText ↔ applies check_67c369af68a3_28 e cs :=
  matches_iff check_67c369af68a3_28 e cs
example : tests check_67c369af68a3_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第二十九条（节选）　支持中医药养生旅游产业、大健康产业、文化产业等中医药相关产业发展，推动中医药与养生保健、养老、文化、旅游、互联网等产业的融合。
政策表述与事项
-/
def check_67c369af68a3_29 : Rule := ⟨"", [.support], .none, "中医药养生旅游产业、大健康产业、文化产业等中医药相关产业发展，推动中医药与养生保健、养老、文化、旅游、互联网等产业的融合"⟩
theorem rule_67c369af68a3_29 (e : Evidence) (cs : List Claim) :
    review check_67c369af68a3_29 e cs = .matchesText ↔ applies check_67c369af68a3_29 e cs :=
  matches_iff check_67c369af68a3_29 e cs
example : tests check_67c369af68a3_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第三十四条（节选）　鼓励临床医学专业毕业生攻读中医专业学位，培养高层次的中西医结合人才。
政策表述与事项
-/
def check_67c369af68a3_34 : Rule := ⟨"", [.encourage], .none, "临床医学专业毕业生攻读中医专业学位，培养高层次的中西医结合人才"⟩
theorem rule_67c369af68a3_34 (e : Evidence) (cs : List Claim) :
    review check_67c369af68a3_34 e cs = .matchesText ↔ applies check_67c369af68a3_34 e cs :=
  matches_iff check_67c369af68a3_34 e cs
example : tests check_67c369af68a3_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第四十五条（节选）　鼓励有条件的组织和个人按照有关规定在国（境）外开展中医药合作项目，开办中医中心、中医医院、诊所和中医药养生保健机构。
政策表述与资格
-/
def check_67c369af68a3_45 : Rule := ⟨"", [.encourage], .qualification "有条件的", "组织和个人按照有关规定在国（境）外开展中医药合作项目，开办中医中心、中医医院、诊所和中医药养生保健机构"⟩
theorem rule_67c369af68a3_45 (e : Evidence) (cs : List Claim) :
    review check_67c369af68a3_45 e cs = .matchesText ↔ applies check_67c369af68a3_45 e cs :=
  matches_iff check_67c369af68a3_45 e cs
example : tests check_67c369af68a3_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第六十条（节选）　鼓励社会资本积极投资农业农村现代种养业、现代种业、乡村富民产业、农产品加工流通业、乡村新型服务业、农业农村绿色发展、农业科技创新、农业农村人才培养、农业农村基础设施建设、数字乡村和智慧农业、农村创业创新、农村人居环境整治等重点产业和领域，促进乡村振兴可持续、高质量发展。
政策表述与事项
-/
def check_27fb002d2d23_60 : Rule := ⟨"", [.encourage], .none, "社会资本积极投资农业农村现代种养业、现代种业、乡村富民产业、农产品加工流通业、乡村新型服务业、农业农村绿色发展、农业科技创新、农业农村人才培养、农业农村基础设施建设、数字乡村和智慧农业、农村创业创新、农村人居环境整治等重点产业和领域，促进乡村振兴可持续、高质量发展"⟩
theorem rule_27fb002d2d23_60 (e : Evidence) (cs : List Claim) :
    review check_27fb002d2d23_60 e cs = .matchesText ↔ applies check_27fb002d2d23_60 e cs :=
  matches_iff check_27fb002d2d23_60 e cs
example : tests check_27fb002d2d23_60 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第七条（节选）　鼓励和支持乡镇人民代表大会及其主席团推广和运用信息技术，提高会议效率和工作质量，为代表履职提供便利和服务。
政策表述与事项
-/
def check_1c91a4cc3275_7 : Rule := ⟨"", [.encourage, .support], .none, "乡镇人民代表大会及其主席团推广和运用信息技术，提高会议效率和工作质量，为代表履职提供便利和服务"⟩
theorem rule_1c91a4cc3275_7 (e : Evidence) (cs : List Claim) :
    review check_1c91a4cc3275_7 e cs = .matchesText ↔ applies check_1c91a4cc3275_7 e cs :=
  matches_iff check_1c91a4cc3275_7 e cs
example : tests check_1c91a4cc3275_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第二十一条（节选）　支持园区设立一站式企业服务受理点，提供企业开办、项目建设、人才服务等政策咨询和代办服务。
政策表述与事项
-/
def check_b04f1925291a_21 : Rule := ⟨"", [.support], .none, "园区设立一站式企业服务受理点，提供企业开办、项目建设、人才服务等政策咨询和代办服务"⟩
theorem rule_b04f1925291a_21 (e : Evidence) (cs : List Claim) :
    review check_b04f1925291a_21 e cs = .matchesText ↔ applies check_b04f1925291a_21 e cs :=
  matches_iff check_b04f1925291a_21 e cs
example : tests check_b04f1925291a_21 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第十二条（节选）　鼓励各类金融机构开发和提供适合中小企业特点的金融产品，对市场前景好、经营诚信但暂时有困难的中小企业，不盲目停贷、压贷、抽贷、断贷。
政策表述与事项
-/
def check_8feb23118829_12 : Rule := ⟨"", [.encourage], .none, "各类金融机构开发和提供适合中小企业特点的金融产品，对市场前景好、经营诚信但暂时有困难的中小企业，不盲目停贷、压贷、抽贷、断贷"⟩
theorem rule_8feb23118829_12 (e : Evidence) (cs : List Claim) :
    review check_8feb23118829_12 e cs = .matchesText ↔ applies check_8feb23118829_12 e cs :=
  matches_iff check_8feb23118829_12 e cs
example : tests check_8feb23118829_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第十八条（节选）　鼓励保险机构推广适应中小企业分散风险、补偿损失等需求的保险产品，提高小型微型企业信用保险和贷款保证保险覆盖率，提升中小企业贷款保证保险和信用保险服务能力和水平。
政策表述与事项
-/
def check_8feb23118829_18 : Rule := ⟨"", [.encourage], .none, "保险机构推广适应中小企业分散风险、补偿损失等需求的保险产品，提高小型微型企业信用保险和贷款保证保险覆盖率，提升中小企业贷款保证保险和信用保险服务能力和水平"⟩
theorem rule_8feb23118829_18 (e : Evidence) (cs : List Claim) :
    review check_8feb23118829_18 e cs = .matchesText ↔ applies check_8feb23118829_18 e cs :=
  matches_iff check_8feb23118829_18 e cs
example : tests check_8feb23118829_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第三十九条（节选）　鼓励社会资本投资建立区域性商品交易中心和行业性产品购销中心，为中小企业的产品交易提供服务。
政策表述与事项
-/
def check_8feb23118829_39 : Rule := ⟨"", [.encourage], .none, "社会资本投资建立区域性商品交易中心和行业性产品购销中心，为中小企业的产品交易提供服务"⟩
theorem rule_8feb23118829_39 (e : Evidence) (cs : List Claim) :
    review check_8feb23118829_39 e cs = .matchesText ↔ applies check_8feb23118829_39 e cs :=
  matches_iff check_8feb23118829_39 e cs
example : tests check_8feb23118829_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286be7922a5b
原文节选
第七条（节选）　鼓励研究开发机构、高等院校和技术转移服务机构利用其国际科技合作资源，促进与国外研究开发机构、高等院校和企业开展产学研合作。
政策表述与事项
-/
def check_b231509666f4_7 : Rule := ⟨"", [.encourage], .none, "研究开发机构、高等院校和技术转移服务机构利用其国际科技合作资源，促进与国外研究开发机构、高等院校和企业开展产学研合作"⟩
theorem rule_b231509666f4_7 (e : Evidence) (cs : List Claim) :
    review check_b231509666f4_7 e cs = .matchesText ↔ applies check_b231509666f4_7 e cs :=
  matches_iff check_b231509666f4_7 e cs
example : tests check_b231509666f4_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第八条（节选）　鼓励自然人、法人和非法人组织为全民健身事业提供捐赠和赞助，举办全民健身活动，投资兴建公共体育场地设施。
政策表述与事项
-/
def check_646e60b1800d_8 : Rule := ⟨"", [.encourage], .none, "自然人、法人和非法人组织为全民健身事业提供捐赠和赞助，举办全民健身活动，投资兴建公共体育场地设施"⟩
theorem rule_646e60b1800d_8 (e : Evidence) (cs : List Claim) :
    review check_646e60b1800d_8 e cs = .matchesText ↔ applies check_646e60b1800d_8 e cs :=
  matches_iff check_646e60b1800d_8 e cs
example : tests check_646e60b1800d_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第九条（节选）　鼓励支持科研机构、高等院校等开展体育健身科学研究，推广科学的体育健身新项目、新器材、新方法。
政策表述与事项
-/
def check_646e60b1800d_9 : Rule := ⟨"", [.encourage, .support], .none, "科研机构、高等院校等开展体育健身科学研究，推广科学的体育健身新项目、新器材、新方法"⟩
theorem rule_646e60b1800d_9 (e : Evidence) (cs : List Claim) :
    review check_646e60b1800d_9 e cs = .matchesText ↔ applies check_646e60b1800d_9 e cs :=
  matches_iff check_646e60b1800d_9 e cs
example : tests check_646e60b1800d_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第三十三条（节选）　鼓励社会力量以投资捐助设施设备、兴办实体、资助项目活动、提供产品和服务等方式参与全民阅读，发展新型文化业态，扩大服务覆盖面。
政策表述与事项
-/
def check_096982c4a34c_33 : Rule := ⟨"", [.encourage], .none, "社会力量以投资捐助设施设备、兴办实体、资助项目活动、提供产品和服务等方式参与全民阅读，发展新型文化业态，扩大服务覆盖面"⟩
theorem rule_096982c4a34c_33 (e : Evidence) (cs : List Claim) :
    review check_096982c4a34c_33 e cs = .matchesText ↔ applies check_096982c4a34c_33 e cs :=
  matches_iff check_096982c4a34c_33 e cs
example : tests check_096982c4a34c_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第四十一条（节选）　鼓励国有企业图书馆、学校图书馆、科研机构图书馆以及其他类型图书馆向社会公众开放，提供公益性服务。
政策表述与事项
-/
def check_096982c4a34c_41 : Rule := ⟨"", [.encourage], .none, "国有企业图书馆、学校图书馆、科研机构图书馆以及其他类型图书馆向社会公众开放，提供公益性服务"⟩
theorem rule_096982c4a34c_41 (e : Evidence) (cs : List Claim) :
    review check_096982c4a34c_41 e cs = .matchesText ↔ applies check_096982c4a34c_41 e cs :=
  matches_iff check_096982c4a34c_41 e cs
example : tests check_096982c4a34c_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第九条（节选）　鼓励和支持公共文化服务与教育、科技、旅游、体育等融合发展，发挥重大品牌节庆活动和体育赛事的引领作用，促进资源共享，提升公共文化服务的影响力。
政策表述与事项
-/
def check_099eb5788a1e_9 : Rule := ⟨"", [.encourage, .support], .none, "公共文化服务与教育、科技、旅游、体育等融合发展，发挥重大品牌节庆活动和体育赛事的引领作用，促进资源共享，提升公共文化服务的影响力"⟩
theorem rule_099eb5788a1e_9 (e : Evidence) (cs : List Claim) :
    review check_099eb5788a1e_9 e cs = .matchesText ↔ applies check_099eb5788a1e_9 e cs :=
  matches_iff check_099eb5788a1e_9 e cs
example : tests check_099eb5788a1e_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第二十八条（节选）　鼓励和支持公民、法人和其他组织通过兴办实体、资助项目、赞助活动、提供设施、捐赠产品等方式，参与提供公共文化服务。
政策表述与事项
-/
def check_099eb5788a1e_28 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织通过兴办实体、资助项目、赞助活动、提供设施、捐赠产品等方式，参与提供公共文化服务"⟩
theorem rule_099eb5788a1e_28 (e : Evidence) (cs : List Claim) :
    review check_099eb5788a1e_28 e cs = .matchesText ↔ applies check_099eb5788a1e_28 e cs :=
  matches_iff check_099eb5788a1e_28 e cs
example : tests check_099eb5788a1e_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第三十五条（节选）　鼓励和支持公共文化设施管理单位、高等院校、科研院所、高科技企业等合作开展各类关键技术研究，强化公共文化服务与科技融合示范，促进科技成果在公共文化服务领域的运用。
政策表述与事项
-/
def check_099eb5788a1e_35 : Rule := ⟨"", [.encourage, .support], .none, "公共文化设施管理单位、高等院校、科研院所、高科技企业等合作开展各类关键技术研究，强化公共文化服务与科技融合示范，促进科技成果在公共文化服务领域的运用"⟩
theorem rule_099eb5788a1e_35 (e : Evidence) (cs : List Claim) :
    review check_099eb5788a1e_35 e cs = .matchesText ↔ applies check_099eb5788a1e_35 e cs :=
  matches_iff check_099eb5788a1e_35 e cs
example : tests check_099eb5788a1e_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第十四条（节选）　鼓励企业、高等院校和科研机构在兰白自创区创建自主创新平台，加大研发投入，积极开展基础研究、共性技术研究和应用研究，提高自主创新能力。
政策表述与事项
-/
def check_32685eeb93e6_14 : Rule := ⟨"", [.encourage], .none, "企业、高等院校和科研机构在兰白自创区创建自主创新平台，加大研发投入，积极开展基础研究、共性技术研究和应用研究，提高自主创新能力"⟩
theorem rule_32685eeb93e6_14 (e : Evidence) (cs : List Claim) :
    review check_32685eeb93e6_14 e cs = .matchesText ↔ applies check_32685eeb93e6_14 e cs :=
  matches_iff check_32685eeb93e6_14 e cs
example : tests check_32685eeb93e6_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第十六条（节选）　鼓励兰白自创区内企业与高等院校、科研机构通过合作开发、委托研发、技术入股等方式开展产学研合作，共同开展技术研发。
政策表述与事项
-/
def check_32685eeb93e6_16 : Rule := ⟨"", [.encourage], .none, "兰白自创区内企业与高等院校、科研机构通过合作开发、委托研发、技术入股等方式开展产学研合作，共同开展技术研发"⟩
theorem rule_32685eeb93e6_16 (e : Evidence) (cs : List Claim) :
    review check_32685eeb93e6_16 e cs = .matchesText ↔ applies check_32685eeb93e6_16 e cs :=
  matches_iff check_32685eeb93e6_16 e cs
example : tests check_32685eeb93e6_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第二十条（节选）　鼓励高等院校、科研机构采取转让、作价投资等方式向兰白自创区内的企业或者其他组织转移科技成果，或者在兰白自创区内自行实施科技成果转化。
政策表述与事项
-/
def check_32685eeb93e6_20 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构采取转让、作价投资等方式向兰白自创区内的企业或者其他组织转移科技成果，或者在兰白自创区内自行实施科技成果转化"⟩
theorem rule_32685eeb93e6_20 (e : Evidence) (cs : List Claim) :
    review check_32685eeb93e6_20 e cs = .matchesText ↔ applies check_32685eeb93e6_20 e cs :=
  matches_iff check_32685eeb93e6_20 e cs
example : tests check_32685eeb93e6_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第二十七条（节选）　支持银行业金融机构在兰白自创区内设立科技金融专营机构，开展知识产权质押、股权质押等信贷业务。
政策表述与事项
-/
def check_32685eeb93e6_27 : Rule := ⟨"", [.support], .none, "银行业金融机构在兰白自创区内设立科技金融专营机构，开展知识产权质押、股权质押等信贷业务"⟩
theorem rule_32685eeb93e6_27 (e : Evidence) (cs : List Claim) :
    review check_32685eeb93e6_27 e cs = .matchesText ↔ applies check_32685eeb93e6_27 e cs :=
  matches_iff check_32685eeb93e6_27 e cs
example : tests check_32685eeb93e6_27 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第二十九条（节选）　支持创业投资机构、银行业金融机构、小额贷款公司、商业保险机构、信用担保机构等在兰白自创区内开展金融服务创新，进行科技金融合作，为兰白自创区内初创期创新型企业提供综合性金融服务。
政策表述与事项
-/
def check_32685eeb93e6_29 : Rule := ⟨"", [.support], .none, "创业投资机构、银行业金融机构、小额贷款公司、商业保险机构、信用担保机构等在兰白自创区内开展金融服务创新，进行科技金融合作，为兰白自创区内初创期创新型企业提供综合性金融服务"⟩
theorem rule_32685eeb93e6_29 (e : Evidence) (cs : List Claim) :
    review check_32685eeb93e6_29 e cs = .matchesText ↔ applies check_32685eeb93e6_29 e cs :=
  matches_iff check_32685eeb93e6_29 e cs
example : tests check_32685eeb93e6_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第三十九条（节选）　支持兰白自创区与其他国家和地区的科技园区、跨国公司交流合作，建设离岸创新创业及人才基地，推动人才交流、协同创新和产业合作。
政策表述与事项
-/
def check_32685eeb93e6_39 : Rule := ⟨"", [.support], .none, "兰白自创区与其他国家和地区的科技园区、跨国公司交流合作，建设离岸创新创业及人才基地，推动人才交流、协同创新和产业合作"⟩
theorem rule_32685eeb93e6_39 (e : Evidence) (cs : List Claim) :
    review check_32685eeb93e6_39 e cs = .matchesText ↔ applies check_32685eeb93e6_39 e cs :=
  matches_iff check_32685eeb93e6_39 e cs
example : tests check_32685eeb93e6_39 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第四十条（节选）　支持兰白自创区内企业通过申请国际专利、注册国际商标、境外参展和产品国际认证等途径，提高企业创新能力和国际竞争力。
政策表述与事项
-/
def check_32685eeb93e6_40 : Rule := ⟨"", [.support], .none, "兰白自创区内企业通过申请国际专利、注册国际商标、境外参展和产品国际认证等途径，提高企业创新能力和国际竞争力"⟩
theorem rule_32685eeb93e6_40 (e : Evidence) (cs : List Claim) :
    review check_32685eeb93e6_40 e cs = .matchesText ↔ applies check_32685eeb93e6_40 e cs :=
  matches_iff check_32685eeb93e6_40 e cs
example : tests check_32685eeb93e6_40 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第四十一条（节选）　鼓励兰州、白银高新区管委会采取市场化模式，整合或者托管区位相邻、产业互补的省级高新区或者各类工业园区等，打造集中连片、协同互补、联合发展的创新共同体，增强兰白自创区辐射带动能力。
政策表述与事项
-/
def check_32685eeb93e6_41 : Rule := ⟨"", [.encourage], .none, "兰州、白银高新区管委会采取市场化模式，整合或者托管区位相邻、产业互补的省级高新区或者各类工业园区等，打造集中连片、协同互补、联合发展的创新共同体，增强兰白自创区辐射带动能力"⟩
theorem rule_32685eeb93e6_41 (e : Evidence) (cs : List Claim) :
    review check_32685eeb93e6_41 e cs = .matchesText ↔ applies check_32685eeb93e6_41 e cs :=
  matches_iff check_32685eeb93e6_41 e cs
example : tests check_32685eeb93e6_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第十九条（节选）　鼓励社会力量提供高质量的居家社区养老服务，为居家的老年人提供餐饮家政、紧急救援、医疗护理、精神慰藉、心理咨询等多种形式的服务。
政策表述与事项
-/
def check_cc23b9ca1c1b_19 : Rule := ⟨"", [.encourage], .none, "社会力量提供高质量的居家社区养老服务，为居家的老年人提供餐饮家政、紧急救援、医疗护理、精神慰藉、心理咨询等多种形式的服务"⟩
theorem rule_cc23b9ca1c1b_19 (e : Evidence) (cs : List Claim) :
    review check_cc23b9ca1c1b_19 e cs = .matchesText ↔ applies check_cc23b9ca1c1b_19 e cs :=
  matches_iff check_cc23b9ca1c1b_19 e cs
example : tests check_cc23b9ca1c1b_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第二十六条（节选）　鼓励支持社会组织、企业和个人兴办养老机构，满足老年人多样化、多层次养老服务需求。
政策表述与事项
-/
def check_cc23b9ca1c1b_26 : Rule := ⟨"", [.encourage, .support], .none, "社会组织、企业和个人兴办养老机构，满足老年人多样化、多层次养老服务需求"⟩
theorem rule_cc23b9ca1c1b_26 (e : Evidence) (cs : List Claim) :
    review check_cc23b9ca1c1b_26 e cs = .matchesText ↔ applies check_cc23b9ca1c1b_26 e cs :=
  matches_iff check_cc23b9ca1c1b_26 e cs
example : tests check_cc23b9ca1c1b_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第四十二条（节选）　鼓励院校特别是职业院校（含技工院校）设置养老服务相关专业或者开设相关课程，在普通高校开设健康服务与管理、中医养生学、中医康复学等相关专业，并按规定落实学生资助政策。
政策表述与事项
-/
def check_cc23b9ca1c1b_42 : Rule := ⟨"", [.encourage], .none, "院校特别是职业院校（含技工院校）设置养老服务相关专业或者开设相关课程，在普通高校开设健康服务与管理、中医养生学、中医康复学等相关专业，并按规定落实学生资助政策"⟩
theorem rule_cc23b9ca1c1b_42 (e : Evidence) (cs : List Claim) :
    review check_cc23b9ca1c1b_42 e cs = .matchesText ↔ applies check_cc23b9ca1c1b_42 e cs :=
  matches_iff check_cc23b9ca1c1b_42 e cs
example : tests check_cc23b9ca1c1b_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第五十四条（节选）　鼓励教育机构通过多种形式举办或者参与老年教育，优先发展社区老年教育，方便老年人就近学习。
政策表述与事项
-/
def check_cc23b9ca1c1b_54 : Rule := ⟨"", [.encourage], .none, "教育机构通过多种形式举办或者参与老年教育，优先发展社区老年教育，方便老年人就近学习"⟩
theorem rule_cc23b9ca1c1b_54 (e : Evidence) (cs : List Claim) :
    review check_cc23b9ca1c1b_54 e cs = .matchesText ↔ applies check_cc23b9ca1c1b_54 e cs :=
  matches_iff check_cc23b9ca1c1b_54 e cs
example : tests check_cc23b9ca1c1b_54 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第三十二条（节选）　鼓励农产品生产经营者采用信息化手段采集、留存生产经营信息，建立农产品质量安全信息化追溯体系。
政策表述与事项
-/
def check_f553e5b81196_32 : Rule := ⟨"", [.encourage], .none, "农产品生产经营者采用信息化手段采集、留存生产经营信息，建立农产品质量安全信息化追溯体系"⟩
theorem rule_f553e5b81196_32 (e : Evidence) (cs : List Claim) :
    review check_f553e5b81196_32 e cs = .matchesText ↔ applies check_f553e5b81196_32 e cs :=
  matches_iff check_f553e5b81196_32 e cs
example : tests check_f553e5b81196_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0650014690ad1
原文节选
第二十条（节选）　鼓励利用生化技术、焚烧发电等方式，综合处理农村生活垃圾。
政策表述与事项
-/
def check_fb350007d8fa_20 : Rule := ⟨"", [.encourage], .none, "利用生化技术、焚烧发电等方式，综合处理农村生活垃圾"⟩
theorem rule_fb350007d8fa_20 (e : Evidence) (cs : List Claim) :
    review check_fb350007d8fa_20 e cs = .matchesText ↔ applies check_fb350007d8fa_20 e cs :=
  matches_iff check_fb350007d8fa_20 e cs
example : tests check_fb350007d8fa_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
原文节选
第二十四条（节选）　鼓励企业事业单位、社会团体、其他社会组织以及个人结合岗位要求和工作需要，组织务工农民参加技能培训、职业教育、职业技能竞赛。
政策表述与事项
-/
def check_5eb2087f7e16_24 : Rule := ⟨"", [.encourage], .none, "企业事业单位、社会团体、其他社会组织以及个人结合岗位要求和工作需要，组织务工农民参加技能培训、职业教育、职业技能竞赛"⟩
theorem rule_5eb2087f7e16_24 (e : Evidence) (cs : List Claim) :
    review check_5eb2087f7e16_24 e cs = .matchesText ↔ applies check_5eb2087f7e16_24 e cs :=
  matches_iff check_5eb2087f7e16_24 e cs
example : tests check_5eb2087f7e16_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文节选
第十四条（节选）　支持有条件的银行、保险等金融机构开展资金存管、银行保函、履约保证保险等业务，有效保障预付资金安全。
政策表述与资格
-/
def check_15dd48d27e6a_14 : Rule := ⟨"", [.support], .qualification "有条件的", "银行、保险等金融机构开展资金存管、银行保函、履约保证保险等业务，有效保障预付资金安全"⟩
theorem rule_15dd48d27e6a_14 (e : Evidence) (cs : List Claim) :
    review check_15dd48d27e6a_14 e cs = .matchesText ↔ applies check_15dd48d27e6a_14 e cs :=
  matches_iff check_15dd48d27e6a_14 e cs
example : tests check_15dd48d27e6a_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第二十二条（节选）　鼓励单位和个人向公安机关等部门报告家庭暴力行为。
政策表述与事项
-/
def check_861fa29a8974_22 : Rule := ⟨"", [.encourage], .none, "单位和个人向公安机关等部门报告家庭暴力行为"⟩
theorem rule_861fa29a8974_22 (e : Evidence) (cs : List Claim) :
    review check_861fa29a8974_22 e cs = .matchesText ↔ applies check_861fa29a8974_22 e cs :=
  matches_iff check_861fa29a8974_22 e cs
example : tests check_861fa29a8974_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第二十条（节选）　鼓励餐饮服务经营者和超市、商场等食品经营者在保证食品安全和质量的前提下，将临近保质期的食品通过打折、特价、买赠等方式销售或者进行捐赠。
政策表述与事项
-/
def check_6576b4bf35c6_20 : Rule := ⟨"", [.encourage], .none, "餐饮服务经营者和超市、商场等食品经营者在保证食品安全和质量的前提下，将临近保质期的食品通过打折、特价、买赠等方式销售或者进行捐赠"⟩
theorem rule_6576b4bf35c6_20 (e : Evidence) (cs : List Claim) :
    review check_6576b4bf35c6_20 e cs = .matchesText ↔ applies check_6576b4bf35c6_20 e cs :=
  matches_iff check_6576b4bf35c6_20 e cs
example : tests check_6576b4bf35c6_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fe95854f24
原文节选
第六条（节选）　鼓励业主委员会、物业服务人、业主通过制定管理规约或者其他形式，约定本物业管理区域内噪声污染防治要求，共同维护生活环境和谐安宁。
政策表述与事项
-/
def check_cf53ef22d39b_6 : Rule := ⟨"", [.encourage], .none, "业主委员会、物业服务人、业主通过制定管理规约或者其他形式，约定本物业管理区域内噪声污染防治要求，共同维护生活环境和谐安宁"⟩
theorem rule_cf53ef22d39b_6 (e : Evidence) (cs : List Claim) :
    review check_cf53ef22d39b_6 e cs = .matchesText ↔ applies check_cf53ef22d39b_6 e cs :=
  matches_iff check_cf53ef22d39b_6 e cs
example : tests check_cf53ef22d39b_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fe95854f24
原文节选
第十条（节选）　鼓励有条件的施工工地在封闭的机械棚内使用搅拌机、电锯、电镐、砂轮机、钢筋加工机械等易产生高噪声的机械，或者进行全封闭施工，减少噪声排放。
政策表述与资格
-/
def check_cf53ef22d39b_10 : Rule := ⟨"", [.encourage], .qualification "有条件的", "施工工地在封闭的机械棚内使用搅拌机、电锯、电镐、砂轮机、钢筋加工机械等易产生高噪声的机械，或者进行全封闭施工，减少噪声排放"⟩
theorem rule_cf53ef22d39b_10 (e : Evidence) (cs : List Claim) :
    review check_cf53ef22d39b_10 e cs = .matchesText ↔ applies check_cf53ef22d39b_10 e cs :=
  matches_iff check_cf53ef22d39b_10 e cs
example : tests check_cf53ef22d39b_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d5848a0bdd
原文节选
第十条（节选）　鼓励县级以上人民政府组织制定地震小区划图，为建设工程抗震设防要求、一般建设工程抗震设计和国土空间规划提供基础资料。
政策表述与事项
-/
def check_d934c067feff_10 : Rule := ⟨"", [.encourage], .none, "县级以上人民政府组织制定地震小区划图，为建设工程抗震设防要求、一般建设工程抗震设计和国土空间规划提供基础资料"⟩
theorem rule_d934c067feff_10 (e : Evidence) (cs : List Claim) :
    review check_d934c067feff_10 e cs = .matchesText ↔ applies check_d934c067feff_10 e cs :=
  matches_iff check_d934c067feff_10 e cs
example : tests check_d934c067feff_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第六十条（节选）　鼓励和支持生产经营单位和其他社会力量建立提供社会化救援服务的应急救援队伍，配备相应的应急救援装备和物资，定期开展应急救援演练，提高应急救援的专业化水平。
政策表述与事项
-/
def check_2c9bd9d35166_60 : Rule := ⟨"", [.encourage, .support], .none, "生产经营单位和其他社会力量建立提供社会化救援服务的应急救援队伍，配备相应的应急救援装备和物资，定期开展应急救援演练，提高应急救援的专业化水平"⟩
theorem rule_2c9bd9d35166_60 (e : Evidence) (cs : List Claim) :
    review check_2c9bd9d35166_60 e cs = .matchesText ↔ applies check_2c9bd9d35166_60 e cs :=
  matches_iff check_2c9bd9d35166_60 e cs
example : tests check_2c9bd9d35166_60 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184644bb0095a64
原文节选
第二十五条（节选）　各级人民政府鼓励、支持开展业余体育训练，合理设置训练项目，培养和输送优秀竞技体育后备人才。
政策表述与事项
-/
def check_a6347e270ec6_25 : Rule := ⟨"各级人民政府", [.encourage, .support], .none, "开展业余体育训练，合理设置训练项目，培养和输送优秀竞技体育后备人才"⟩
theorem rule_a6347e270ec6_25 (e : Evidence) (cs : List Claim) :
    review check_a6347e270ec6_25 e cs = .matchesText ↔ applies check_a6347e270ec6_25 e cs :=
  matches_iff check_a6347e270ec6_25 e cs
example : tests check_a6347e270ec6_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184644bb0095a64
原文节选
第三十二条（节选）　鼓励、支持发展足球、冰雪、山地户外、水上、汽车摩托车、航空、赛马等以资源禀赋为依托的运动项目，推动具有区域特色的体育产业发展。
政策表述与事项
-/
def check_a6347e270ec6_32 : Rule := ⟨"", [.encourage, .support], .none, "发展足球、冰雪、山地户外、水上、汽车摩托车、航空、赛马等以资源禀赋为依托的运动项目，推动具有区域特色的体育产业发展"⟩
theorem rule_a6347e270ec6_32 (e : Evidence) (cs : List Claim) :
    review check_a6347e270ec6_32 e cs = .matchesText ↔ applies check_a6347e270ec6_32 e cs :=
  matches_iff check_a6347e270ec6_32 e cs
example : tests check_a6347e270ec6_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第九条（节选）　鼓励归侨、侨眷积极引进资金、人才、技术等，为我省经济、社会建设服务。
政策表述与事项
-/
def check_0bada2df6129_9 : Rule := ⟨"", [.encourage], .none, "归侨、侨眷积极引进资金、人才、技术等，为我省经济、社会建设服务"⟩
theorem rule_0bada2df6129_9 (e : Evidence) (cs : List Claim) :
    review check_0bada2df6129_9 e cs = .matchesText ↔ applies check_0bada2df6129_9 e cs :=
  matches_iff check_0bada2df6129_9 e cs
example : tests check_0bada2df6129_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第三十三条（节选）　鼓励、支持和引导人民团体、企业事业单位、社会组织以及其他组织和个人，开展有利于未成年人健康成长的社会活动和服务。
政策表述与事项
-/
def check_48f5db816f89_33 : Rule := ⟨"", [.encourage, .support, .guide], .none, "人民团体、企业事业单位、社会组织以及其他组织和个人，开展有利于未成年人健康成长的社会活动和服务"⟩
theorem rule_48f5db816f89_33 (e : Evidence) (cs : List Claim) :
    review check_48f5db816f89_33 e cs = .matchesText ↔ applies check_48f5db816f89_33 e cs :=
  matches_iff check_48f5db816f89_33 e cs
example : tests check_48f5db816f89_33 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第七十四条（节选）　鼓励和支持人民团体、企业事业单位、社会组织参与建设未成年人保护服务平台、服务热线、服务站点，提供未成年人保护方面的咨询、帮助。
政策表述与事项
-/
def check_48f5db816f89_74 : Rule := ⟨"", [.encourage, .support], .none, "人民团体、企业事业单位、社会组织参与建设未成年人保护服务平台、服务热线、服务站点，提供未成年人保护方面的咨询、帮助"⟩
theorem rule_48f5db816f89_74 (e : Evidence) (cs : List Claim) :
    review check_48f5db816f89_74 e cs = .matchesText ↔ applies check_48f5db816f89_74 e cs :=
  matches_iff check_48f5db816f89_74 e cs
example : tests check_48f5db816f89_74 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第五十二条（节选）　鼓励和支持森林经营单位和个人积极参加森林保险，建立定损专家库和理赔工作机制，加强林业、财政、自然资源、农业农村、金融保险等部门协调联动，提升森林风险预警、识别、管控能力。
政策表述与事项
-/
def check_f705b04fed9c_52 : Rule := ⟨"", [.encourage, .support], .none, "森林经营单位和个人积极参加森林保险，建立定损专家库和理赔工作机制，加强林业、财政、自然资源、农业农村、金融保险等部门协调联动，提升森林风险预警、识别、管控能力"⟩
theorem rule_f705b04fed9c_52 (e : Evidence) (cs : List Claim) :
    review check_f705b04fed9c_52 e cs = .matchesText ↔ applies check_f705b04fed9c_52 e cs :=
  matches_iff check_f705b04fed9c_52 e cs
example : tests check_f705b04fed9c_52 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b50472c5e4fbd
原文节选
第八条（节选）　支持银行业金融机构提升民营经济组织贷款占比，优化民营经济组织授信评价机制，简化贷款审批条件和程序。
政策表述与事项
-/
def check_81029a0064d7_8 : Rule := ⟨"", [.support], .none, "银行业金融机构提升民营经济组织贷款占比，优化民营经济组织授信评价机制，简化贷款审批条件和程序"⟩
theorem rule_81029a0064d7_8 (e : Evidence) (cs : List Claim) :
    review check_81029a0064d7_8 e cs = .matchesText ↔ applies check_81029a0064d7_8 e cs :=
  matches_iff check_81029a0064d7_8 e cs
example : tests check_81029a0064d7_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第三十八条（节选）　鼓励企业和有关单位接收高等院校和职业培训机构学生实习，并提供实习场所和实习指导教师。
政策表述与事项
-/
def check_dfe0c77d9a1e_38 : Rule := ⟨"", [.encourage], .none, "企业和有关单位接收高等院校和职业培训机构学生实习，并提供实习场所和实习指导教师"⟩
theorem rule_dfe0c77d9a1e_38 (e : Evidence) (cs : List Claim) :
    review check_dfe0c77d9a1e_38 e cs = .matchesText ↔ applies check_dfe0c77d9a1e_38 e cs :=
  matches_iff check_dfe0c77d9a1e_38 e cs
example : tests check_dfe0c77d9a1e_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第四十四条（节选）　鼓励企业依托自办培训机构，或者采取与各类职业教育培训机构联合办学、委托培养等方式，开展在职培训。
政策表述与事项
-/
def check_dfe0c77d9a1e_44 : Rule := ⟨"", [.encourage], .none, "企业依托自办培训机构，或者采取与各类职业教育培训机构联合办学、委托培养等方式，开展在职培训"⟩
theorem rule_dfe0c77d9a1e_44 (e : Evidence) (cs : List Claim) :
    review check_dfe0c77d9a1e_44 e cs = .matchesText ↔ applies check_dfe0c77d9a1e_44 e cs :=
  matches_iff check_dfe0c77d9a1e_44 e cs
example : tests check_dfe0c77d9a1e_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省废旧农膜回收利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0420ab3d05bf9
原文节选
第十二条（节选）　鼓励农膜生产者、销售者及其他组织和个人设立废旧农膜回收网点，开展废旧农膜回收与资源化利用。
政策表述与事项
-/
def check_ca489e241d4b_12 : Rule := ⟨"", [.encourage], .none, "农膜生产者、销售者及其他组织和个人设立废旧农膜回收网点，开展废旧农膜回收与资源化利用"⟩
theorem rule_ca489e241d4b_12 (e : Evidence) (cs : List Claim) :
    review check_ca489e241d4b_12 e cs = .matchesText ↔ applies check_ca489e241d4b_12 e cs :=
  matches_iff check_ca489e241d4b_12 e cs
example : tests check_ca489e241d4b_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文节选
第九条（节选）　鼓励企业编制反映本企业技术及管理水平的企业定额，用于投标报价和成本核算，通过建设工程造价信息化平台发布各自的人工、材料、机械台班等市场价格信息。
政策表述与事项
-/
def check_e2086a87a87f_9 : Rule := ⟨"", [.encourage], .none, "企业编制反映本企业技术及管理水平的企业定额，用于投标报价和成本核算，通过建设工程造价信息化平台发布各自的人工、材料、机械台班等市场价格信息"⟩
theorem rule_e2086a87a87f_9 (e : Evidence) (cs : List Claim) :
    review check_e2086a87a87f_9 e cs = .matchesText ↔ applies check_e2086a87a87f_9 e cs :=
  matches_iff check_e2086a87a87f_9 e cs
example : tests check_e2086a87a87f_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第六条（节选）　鼓励开发区在政务服务、科技成果转化权益分配、招商引资和其他领域开展先行先试改革，积极借鉴国家级新区、经济特区、自由贸易试验区等功能区的先进经验和做法。
政策表述与事项
-/
def check_a2f21c192f35_6 : Rule := ⟨"", [.encourage], .none, "开发区在政务服务、科技成果转化权益分配、招商引资和其他领域开展先行先试改革，积极借鉴国家级新区、经济特区、自由贸易试验区等功能区的先进经验和做法"⟩
theorem rule_a2f21c192f35_6 (e : Evidence) (cs : List Claim) :
    review check_a2f21c192f35_6 e cs = .matchesText ↔ applies check_a2f21c192f35_6 e cs :=
  matches_iff check_a2f21c192f35_6 e cs
example : tests check_a2f21c192f35_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第二十三条（节选）　支持开发区引进和培育科技咨询、工业设计、检验检测认证、资产评估、现代物流、知识产权保护、信息技术服务、产业金融服务、人力资源服务、法律服务、商务会展服务等生产性服务业，为企业生产经营和创新创业活动提供高水平服务。
政策表述与事项
-/
def check_a2f21c192f35_23 : Rule := ⟨"", [.support], .none, "开发区引进和培育科技咨询、工业设计、检验检测认证、资产评估、现代物流、知识产权保护、信息技术服务、产业金融服务、人力资源服务、法律服务、商务会展服务等生产性服务业，为企业生产经营和创新创业活动提供高水平服务"⟩
theorem rule_a2f21c192f35_23 (e : Evidence) (cs : List Claim) :
    review check_a2f21c192f35_23 e cs = .matchesText ↔ applies check_a2f21c192f35_23 e cs :=
  matches_iff check_a2f21c192f35_23 e cs
example : tests check_a2f21c192f35_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第二十六条（节选）　鼓励开发区内企业智能化改造、数字化转型、网络化联接，建设工业互联网平台、智能工厂、数字车间等，推动产业数字化、网络化、智能化发展。
政策表述与事项
-/
def check_a2f21c192f35_26 : Rule := ⟨"", [.encourage], .none, "开发区内企业智能化改造、数字化转型、网络化联接，建设工业互联网平台、智能工厂、数字车间等，推动产业数字化、网络化、智能化发展"⟩
theorem rule_a2f21c192f35_26 (e : Evidence) (cs : List Claim) :
    review check_a2f21c192f35_26 e cs = .matchesText ↔ applies check_a2f21c192f35_26 e cs :=
  matches_iff check_a2f21c192f35_26 e cs
example : tests check_a2f21c192f35_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第七条（节选）　鼓励和引导公民合理消费，使用节能、节水、节材和有利于保护环境的产品及再生产品，减少废弃物的产生量和排放量。
政策表述与事项
-/
def check_4a43c0af6082_7 : Rule := ⟨"", [.encourage, .guide], .none, "公民合理消费，使用节能、节水、节材和有利于保护环境的产品及再生产品，减少废弃物的产生量和排放量"⟩
theorem rule_4a43c0af6082_7 (e : Evidence) (cs : List Claim) :
    review check_4a43c0af6082_7 e cs = .matchesText ↔ applies check_4a43c0af6082_7 e cs :=
  matches_iff check_4a43c0af6082_7 e cs
example : tests check_4a43c0af6082_7 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第十一条（节选）　鼓励高等院校、科研机构与企业开展多种形式的产学研联合，开发减量化、再利用、资源化等方面的技术，提高循环经济技术支撑能力和科技创新能力。
政策表述与事项
-/
def check_4a43c0af6082_11 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构与企业开展多种形式的产学研联合，开发减量化、再利用、资源化等方面的技术，提高循环经济技术支撑能力和科技创新能力"⟩
theorem rule_4a43c0af6082_11 (e : Evidence) (cs : List Claim) :
    review check_4a43c0af6082_11 e cs = .matchesText ↔ applies check_4a43c0af6082_11 e cs :=
  matches_iff check_4a43c0af6082_11 e cs
example : tests check_4a43c0af6082_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第十九条（节选）　鼓励企业发展深加工、精加工产品，延长产业发展链条，合理有效利用和循环利用资源。
政策表述与事项
-/
def check_4a43c0af6082_19 : Rule := ⟨"", [.encourage], .none, "企业发展深加工、精加工产品，延长产业发展链条，合理有效利用和循环利用资源"⟩
theorem rule_4a43c0af6082_19 (e : Evidence) (cs : List Claim) :
    review check_4a43c0af6082_19 e cs = .matchesText ↔ applies check_4a43c0af6082_19 e cs :=
  matches_iff check_4a43c0af6082_19 e cs
example : tests check_4a43c0af6082_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第二十九条（节选）　鼓励建设单位提供产业化装修一次到位的成品房，提高建筑资源利用效率。
政策表述与事项
-/
def check_4a43c0af6082_29 : Rule := ⟨"", [.encourage], .none, "建设单位提供产业化装修一次到位的成品房，提高建筑资源利用效率"⟩
theorem rule_4a43c0af6082_29 (e : Evidence) (cs : List Claim) :
    review check_4a43c0af6082_29 e cs = .matchesText ↔ applies check_4a43c0af6082_29 e cs :=
  matches_iff check_4a43c0af6082_29 e cs
example : tests check_4a43c0af6082_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第三十八条（节选）　鼓励和支持种植、养殖和农产品加工之间的互补循环，发展特色农产品的有机生产加工和销售。
政策表述与事项
-/
def check_4a43c0af6082_38 : Rule := ⟨"", [.encourage, .support], .none, "种植、养殖和农产品加工之间的互补循环，发展特色农产品的有机生产加工和销售"⟩
theorem rule_4a43c0af6082_38 (e : Evidence) (cs : List Claim) :
    review check_4a43c0af6082_38 e cs = .matchesText ↔ applies check_4a43c0af6082_38 e cs :=
  matches_iff check_4a43c0af6082_38 e cs
example : tests check_4a43c0af6082_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第四十条（节选）　鼓励利用荒山、荒坡、荒滩及盐碱地等土地资源，试验推广能源作物。
政策表述与事项
-/
def check_4a43c0af6082_40 : Rule := ⟨"", [.encourage], .none, "利用荒山、荒坡、荒滩及盐碱地等土地资源，试验推广能源作物"⟩
theorem rule_4a43c0af6082_40 (e : Evidence) (cs : List Claim) :
    review check_4a43c0af6082_40 e cs = .matchesText ↔ applies check_4a43c0af6082_40 e cs :=
  matches_iff check_4a43c0af6082_40 e cs
example : tests check_4a43c0af6082_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第四十五条（节选）　鼓励引导城乡居民对不再使用的家具、家电以及电子产品等物品，学生对不再使用或者富余的教材、学习用品进行公益捐赠或者交换交易。
政策表述与事项
-/
def check_4a43c0af6082_45 : Rule := ⟨"", [.encourage, .guide], .none, "城乡居民对不再使用的家具、家电以及电子产品等物品，学生对不再使用或者富余的教材、学习用品进行公益捐赠或者交换交易"⟩
theorem rule_4a43c0af6082_45 (e : Evidence) (cs : List Claim) :
    review check_4a43c0af6082_45 e cs = .matchesText ↔ applies check_4a43c0af6082_45 e cs :=
  matches_iff check_4a43c0af6082_45 e cs
example : tests check_4a43c0af6082_45 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddfd889882657
原文节选
第九条（节选）　鼓励从事专业技术工作的技术经纪人员参加职称评审，拓展专业化技术转移人才职业发展空间。
政策表述与事项
-/
def check_ee87960ac23f_9 : Rule := ⟨"", [.encourage], .none, "从事专业技术工作的技术经纪人员参加职称评审，拓展专业化技术转移人才职业发展空间"⟩
theorem rule_ee87960ac23f_9 (e : Evidence) (cs : List Claim) :
    review check_ee87960ac23f_9 e cs = .matchesText ↔ applies check_ee87960ac23f_9 e cs :=
  matches_iff check_ee87960ac23f_9 e cs
example : tests check_ee87960ac23f_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第十七条（节选）　鼓励在保护个人信息权益的前提下，加强个人信息相关数据开发利用。
政策表述与事项
-/
def check_178da1c14f8d_17 : Rule := ⟨"", [.encourage], .none, "在保护个人信息权益的前提下，加强个人信息相关数据开发利用"⟩
theorem rule_178da1c14f8d_17 (e : Evidence) (cs : List Claim) :
    review check_178da1c14f8d_17 e cs = .matchesText ↔ applies check_178da1c14f8d_17 e cs :=
  matches_iff check_178da1c14f8d_17 e cs
example : tests check_178da1c14f8d_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第二十四条（节选）　支持企业等经营主体进行数据加工处理，开发数据产品和服务，促进数据高效流通使用。
政策表述与事项
-/
def check_178da1c14f8d_24 : Rule := ⟨"", [.support], .none, "企业等经营主体进行数据加工处理，开发数据产品和服务，促进数据高效流通使用"⟩
theorem rule_178da1c14f8d_24 (e : Evidence) (cs : List Claim) :
    review check_178da1c14f8d_24 e cs = .matchesText ↔ applies check_178da1c14f8d_24 e cs :=
  matches_iff check_178da1c14f8d_24 e cs
example : tests check_178da1c14f8d_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第二十四条（节选）　倡导鼓励全社会弘扬中华民族传统美德，开展中华优秀传统文化、红色文化、社会主义先进文化的传播和普及活动，提升文明素养。
政策表述与事项
-/
def check_7b990d1ddba2_24 : Rule := ⟨"", [.advocate, .encourage], .none, "全社会弘扬中华民族传统美德，开展中华优秀传统文化、红色文化、社会主义先进文化的传播和普及活动，提升文明素养"⟩
theorem rule_7b990d1ddba2_24 (e : Evidence) (cs : List Claim) :
    review check_7b990d1ddba2_24 e cs = .matchesText ↔ applies check_7b990d1ddba2_24 e cs :=
  matches_iff check_7b990d1ddba2_24 e cs
example : tests check_7b990d1ddba2_24 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第二十五条（节选）　倡导尊老爱幼，尊师重教，团结友爱，互帮互助。
政策表述与事项
-/
def check_7b990d1ddba2_25 : Rule := ⟨"", [.advocate], .none, "尊老爱幼，尊师重教，团结友爱，互帮互助"⟩
theorem rule_7b990d1ddba2_25 (e : Evidence) (cs : List Claim) :
    review check_7b990d1ddba2_25 e cs = .matchesText ↔ applies check_7b990d1ddba2_25 e cs :=
  matches_iff check_7b990d1ddba2_25 e cs
example : tests check_7b990d1ddba2_25 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第二十六条（节选）　倡导鼓励单位和个人积极参与志愿服务活动，建立志愿服务组织，拓宽志愿服务领域，创新志愿服务方式。
政策表述与事项
-/
def check_7b990d1ddba2_26 : Rule := ⟨"", [.advocate, .encourage], .none, "单位和个人积极参与志愿服务活动，建立志愿服务组织，拓宽志愿服务领域，创新志愿服务方式"⟩
theorem rule_7b990d1ddba2_26 (e : Evidence) (cs : List Claim) :
    review check_7b990d1ddba2_26 e cs = .matchesText ↔ applies check_7b990d1ddba2_26 e cs :=
  matches_iff check_7b990d1ddba2_26 e cs
example : tests check_7b990d1ddba2_26 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第二十七条（节选）　鼓励和支持见义勇为行为，保护和奖励见义勇为人员。
政策表述与事项
-/
def check_7b990d1ddba2_27 : Rule := ⟨"", [.encourage, .support], .none, "见义勇为行为，保护和奖励见义勇为人员"⟩
theorem rule_7b990d1ddba2_27 (e : Evidence) (cs : List Claim) :
    review check_7b990d1ddba2_27 e cs = .matchesText ↔ applies check_7b990d1ddba2_27 e cs :=
  matches_iff check_7b990d1ddba2_27 e cs
example : tests check_7b990d1ddba2_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第二十九条（节选）　倡导孝老爱亲、家庭和睦、勤俭持家，树立良好家风。
政策表述与事项
-/
def check_7b990d1ddba2_29 : Rule := ⟨"", [.advocate], .none, "孝老爱亲、家庭和睦、勤俭持家，树立良好家风"⟩
theorem rule_7b990d1ddba2_29 (e : Evidence) (cs : List Claim) :
    review check_7b990d1ddba2_29 e cs = .matchesText ↔ applies check_7b990d1ddba2_29 e cs :=
  matches_iff check_7b990d1ddba2_29 e cs
example : tests check_7b990d1ddba2_29 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第三十一条（节选）　倡导鼓励单位和个人从事拥军优属、崇尚英烈等活动，积极参与扶贫、济困、助学、助残、救孤等慈善公益活动。
政策表述与事项
-/
def check_7b990d1ddba2_31 : Rule := ⟨"", [.advocate, .encourage], .none, "单位和个人从事拥军优属、崇尚英烈等活动，积极参与扶贫、济困、助学、助残、救孤等慈善公益活动"⟩
theorem rule_7b990d1ddba2_31 (e : Evidence) (cs : List Claim) :
    review check_7b990d1ddba2_31 e cs = .matchesText ↔ applies check_7b990d1ddba2_31 e cs :=
  matches_iff check_7b990d1ddba2_31 e cs
example : tests check_7b990d1ddba2_31 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第十条（节选）　鼓励种子企业充分利用公益性研究成果，培育具有自主知识产权的优良品种；
政策表述与事项
-/
def check_72699bfb0296_10 : Rule := ⟨"", [.encourage], .none, "种子企业充分利用公益性研究成果，培育具有自主知识产权的优良品种"⟩
theorem rule_72699bfb0296_10 (e : Evidence) (cs : List Claim) :
    review check_72699bfb0296_10 e cs = .matchesText ↔ applies check_72699bfb0296_10 e cs :=
  matches_iff check_72699bfb0296_10 e cs
example : tests check_72699bfb0296_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199084f8d83270a
原文节选
第三十八条（节选）　鼓励支持保险机构开发气候资源相关保险产品和服务，提升社会气象灾害救助能力和抗风险能力。
政策表述与事项
-/
def check_b51748c5ba90_38 : Rule := ⟨"", [.encourage, .support], .none, "保险机构开发气候资源相关保险产品和服务，提升社会气象灾害救助能力和抗风险能力"⟩
theorem rule_b51748c5ba90_38 (e : Evidence) (cs : List Claim) :
    review check_b51748c5ba90_38 e cs = .matchesText ↔ applies check_b51748c5ba90_38 e cs :=
  matches_iff check_b51748c5ba90_38 e cs
example : tests check_b51748c5ba90_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省气象条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5
原文节选
第九条（节选）　鼓励组织和个人依法以资助、投资和技术转让等方式参与地方气象事业建设，其合法权益受法律保护。
政策表述与事项
-/
def check_5b1655f14cd9_9 : Rule := ⟨"", [.encourage], .none, "组织和个人依法以资助、投资和技术转让等方式参与地方气象事业建设，其合法权益受法律保护"⟩
theorem rule_5b1655f14cd9_9 (e : Evidence) (cs : List Claim) :
    review check_5b1655f14cd9_9 e cs = .matchesText ↔ applies check_5b1655f14cd9_9 e cs :=
  matches_iff check_5b1655f14cd9_9 e cs
example : tests check_5b1655f14cd9_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b
原文节选
第五条（节选）　鼓励和支持群团组织、事业单位、社会组织在司法行政部门的指导下，依法提供法律援助。
政策表述与事项
-/
def check_a6b504e9dcdb_5 : Rule := ⟨"", [.encourage, .support], .none, "群团组织、事业单位、社会组织在司法行政部门的指导下，依法提供法律援助"⟩
theorem rule_a6b504e9dcdb_5 (e : Evidence) (cs : List Claim) :
    review check_a6b504e9dcdb_5 e cs = .matchesText ↔ applies check_a6b504e9dcdb_5 e cs :=
  matches_iff check_a6b504e9dcdb_5 e cs
example : tests check_a6b504e9dcdb_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第十二条（节选）　鼓励省内调解组织、公证机构、律师事务所和仲裁机构参与涉外矛盾纠纷多元预防化解工作，建立专家咨询机制，加强与国际商事调解组织、仲裁机构之间的合作交流。
政策表述与事项
-/
def check_0a64da2d4846_12 : Rule := ⟨"", [.encourage], .none, "省内调解组织、公证机构、律师事务所和仲裁机构参与涉外矛盾纠纷多元预防化解工作，建立专家咨询机制，加强与国际商事调解组织、仲裁机构之间的合作交流"⟩
theorem rule_0a64da2d4846_12 (e : Evidence) (cs : List Claim) :
    review check_0a64da2d4846_12 e cs = .matchesText ↔ applies check_0a64da2d4846_12 e cs :=
  matches_iff check_0a64da2d4846_12 e cs
example : tests check_0a64da2d4846_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第九条（节选）　鼓励和支持企业、高等院校、科研机构等加强新领域新业态以及特色产业的知识产权创造和储备，增加高价值知识产权拥有量，提升知识产权运用效益，促进知识产权与科技创新和产业发展的深度融合，为新质生产力发展提供支撑。
政策表述与事项
-/
def check_564b468649c5_9 : Rule := ⟨"", [.encourage, .support], .none, "企业、高等院校、科研机构等加强新领域新业态以及特色产业的知识产权创造和储备，增加高价值知识产权拥有量，提升知识产权运用效益，促进知识产权与科技创新和产业发展的深度融合，为新质生产力发展提供支撑"⟩
theorem rule_564b468649c5_9 (e : Evidence) (cs : List Claim) :
    review check_564b468649c5_9 e cs = .matchesText ↔ applies check_564b468649c5_9 e cs :=
  matches_iff check_564b468649c5_9 e cs
example : tests check_564b468649c5_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第二十一条（节选）　支持企业、高等院校、科研机构和知识产权服务机构聚焦本省重点产业链，依法组建产业知识产权联盟，开展资源共享、协作运用和联合维权；
政策表述与事项
-/
def check_564b468649c5_21 : Rule := ⟨"", [.support], .none, "企业、高等院校、科研机构和知识产权服务机构聚焦本省重点产业链，依法组建产业知识产权联盟，开展资源共享、协作运用和联合维权"⟩
theorem rule_564b468649c5_21 (e : Evidence) (cs : List Claim) :
    review check_564b468649c5_21 e cs = .matchesText ↔ applies check_564b468649c5_21 e cs :=
  matches_iff check_564b468649c5_21 e cs
example : tests check_564b468649c5_21 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第三十九条（节选）　鼓励集中交易某一类或者多类商品的专业市场举办者制定市场内知识产权保护规则，开展相关宣传培训，通过与场内经营者签订知识产权保护协议等方式，明确知识产权保护的权利和义务。
政策表述与事项
-/
def check_564b468649c5_39 : Rule := ⟨"", [.encourage], .none, "集中交易某一类或者多类商品的专业市场举办者制定市场内知识产权保护规则，开展相关宣传培训，通过与场内经营者签订知识产权保护协议等方式，明确知识产权保护的权利和义务"⟩
theorem rule_564b468649c5_39 (e : Evidence) (cs : List Claim) :
    review check_564b468649c5_39 e cs = .matchesText ↔ applies check_564b468649c5_39 e cs :=
  matches_iff check_564b468649c5_39 e cs
example : tests check_564b468649c5_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第四十六条（节选）　鼓励支持单位和个人将具有自主知识产权的创新成果转化为标准，实现知识产权与技术标准有效融合。
政策表述与事项
-/
def check_564b468649c5_46 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人将具有自主知识产权的创新成果转化为标准，实现知识产权与技术标准有效融合"⟩
theorem rule_564b468649c5_46 (e : Evidence) (cs : List Claim) :
    review check_564b468649c5_46 e cs = .matchesText ↔ applies check_564b468649c5_46 e cs :=
  matches_iff check_564b468649c5_46 e cs
example : tests check_564b468649c5_46 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第十七条（节选）　鼓励信用主体以声明、自愿注册、自主申报、社会承诺等形式，向省、市（州）信用信息共享平台、信用服务机构、行业协会、商会等提供自身市场信用信息，并保证信息合法、真实、准确、完整。
政策表述与事项
-/
def check_8569de9331d4_17 : Rule := ⟨"", [.encourage], .none, "信用主体以声明、自愿注册、自主申报、社会承诺等形式，向省、市（州）信用信息共享平台、信用服务机构、行业协会、商会等提供自身市场信用信息，并保证信息合法、真实、准确、完整"⟩
theorem rule_8569de9331d4_17 (e : Evidence) (cs : List Claim) :
    review check_8569de9331d4_17 e cs = .matchesText ↔ applies check_8569de9331d4_17 e cs :=
  matches_iff check_8569de9331d4_17 e cs
example : tests check_8569de9331d4_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第四十条（节选）　鼓励市场主体在经济活动中根据信用主体的信用状况，对守信主体采取优惠便利、增加交易机会等降低市场交易成本的措施；
政策表述与事项
-/
def check_8569de9331d4_40 : Rule := ⟨"", [.encourage], .none, "市场主体在经济活动中根据信用主体的信用状况，对守信主体采取优惠便利、增加交易机会等降低市场交易成本的措施"⟩
theorem rule_8569de9331d4_40 (e : Evidence) (cs : List Claim) :
    review check_8569de9331d4_40 e cs = .matchesText ↔ applies check_8569de9331d4_40 e cs :=
  matches_iff check_8569de9331d4_40 e cs
example : tests check_8569de9331d4_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第五十三条（节选）　鼓励、支持在重点行业引入信用服务机构参与信用监管，为行业信用档案建设、备案、资质准入提供社会信用信息查询和核查服务，提供行业信用状况监测报告、行业信用分析报告等。
政策表述与事项
-/
def check_8569de9331d4_53 : Rule := ⟨"", [.encourage, .support], .none, "在重点行业引入信用服务机构参与信用监管，为行业信用档案建设、备案、资质准入提供社会信用信息查询和核查服务，提供行业信用状况监测报告、行业信用分析报告等"⟩
theorem rule_8569de9331d4_53 (e : Evidence) (cs : List Claim) :
    review check_8569de9331d4_53 e cs = .matchesText ↔ applies check_8569de9331d4_53 e cs :=
  matches_iff check_8569de9331d4_53 e cs
example : tests check_8569de9331d4_53 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第五十九条（节选）　鼓励市场主体主动向社会公开作出信用承诺，信用承诺纳入市场主体信用记录，接受社会监督。
政策表述与事项
-/
def check_8569de9331d4_59 : Rule := ⟨"", [.encourage], .none, "市场主体主动向社会公开作出信用承诺，信用承诺纳入市场主体信用记录，接受社会监督"⟩
theorem rule_8569de9331d4_59 (e : Evidence) (cs : List Claim) :
    review check_8569de9331d4_59 e cs = .matchesText ↔ applies check_8569de9331d4_59 e cs :=
  matches_iff check_8569de9331d4_59 e cs
example : tests check_8569de9331d4_59 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第三十七条（节选）　鼓励村集体经济组织出资新建住房、收购改建空置住房，提供给农村住房救助对象居住。
政策表述与事项
-/
def check_341d47226214_37 : Rule := ⟨"", [.encourage], .none, "村集体经济组织出资新建住房、收购改建空置住房，提供给农村住房救助对象居住"⟩
theorem rule_341d47226214_37 (e : Evidence) (cs : List Claim) :
    review check_341d47226214_37 e cs = .matchesText ↔ applies check_341d47226214_37 e cs :=
  matches_iff check_341d47226214_37 e cs
example : tests check_341d47226214_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第五十四条（节选）　鼓励公民、法人和其他组织通过捐赠、设立帮扶项目、创办服务机构、提供志愿服务等方式，参与社会救助。
政策表述与事项
-/
def check_341d47226214_54 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织通过捐赠、设立帮扶项目、创办服务机构、提供志愿服务等方式，参与社会救助"⟩
theorem rule_341d47226214_54 (e : Evidence) (cs : List Claim) :
    review check_341d47226214_54 e cs = .matchesText ↔ applies check_341d47226214_54 e cs :=
  matches_iff check_341d47226214_54 e cs
example : tests check_341d47226214_54 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第三十二条（节选）　鼓励和支持科普创作和科普研究，实行科普创作补助政策。
政策表述与事项
-/
def check_2745e50a0608_32 : Rule := ⟨"", [.encourage, .support], .none, "科普创作和科普研究，实行科普创作补助政策"⟩
theorem rule_2745e50a0608_32 (e : Evidence) (cs : List Claim) :
    review check_2745e50a0608_32 e cs = .matchesText ↔ applies check_2745e50a0608_32 e cs :=
  matches_iff check_2745e50a0608_32 e cs
example : tests check_2745e50a0608_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第八条（节选）　鼓励有条件的单位向公众开放普及科学技术的场所，开展科学技术普及活动。
政策表述与资格
-/
def check_f2dfcc3c08bb_8 : Rule := ⟨"", [.encourage], .qualification "有条件的", "单位向公众开放普及科学技术的场所，开展科学技术普及活动"⟩
theorem rule_f2dfcc3c08bb_8 (e : Evidence) (cs : List Claim) :
    review check_f2dfcc3c08bb_8 e cs = .matchesText ↔ applies check_f2dfcc3c08bb_8 e cs :=
  matches_iff check_f2dfcc3c08bb_8 e cs
example : tests check_f2dfcc3c08bb_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecf4642cac
原文节选
第二十七条（节选）　鼓励和支持符合条件的医学院校设置精神卫生专业，培养精神卫生专业人才。
政策表述与资格
-/
def check_306315bf40c7_27 : Rule := ⟨"", [.encourage, .support], .qualification "符合条件的", "医学院校设置精神卫生专业，培养精神卫生专业人才"⟩
theorem rule_306315bf40c7_27 (e : Evidence) (cs : List Claim) :
    review check_306315bf40c7_27 e cs = .matchesText ↔ applies check_306315bf40c7_27 e cs :=
  matches_iff check_306315bf40c7_27 e cs
example : tests check_306315bf40c7_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省职业教育发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d0de44d88
原文节选
第五条（节选）　鼓励按照政府主导、自愿合作、专业相近、资源共享、优势互补的原则，组建职业教育集团。
政策表述与事项
-/
def check_19d7ba6ff740_5 : Rule := ⟨"", [.encourage], .none, "按照政府主导、自愿合作、专业相近、资源共享、优势互补的原则，组建职业教育集团"⟩
theorem rule_19d7ba6ff740_5 (e : Evidence) (cs : List Claim) :
    review check_19d7ba6ff740_5 e cs = .matchesText ↔ applies check_19d7ba6ff740_5 e cs :=
  matches_iff check_19d7ba6ff740_5 e cs
example : tests check_19d7ba6ff740_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第三十五条（节选）　鼓励已经建成的工业集聚区开展以节水为重点内容的绿色高质量转型升级和循环化改造，加快节水及水循环利用设施建设。
政策表述与事项
-/
def check_6a8723e49c97_35 : Rule := ⟨"", [.encourage], .none, "已经建成的工业集聚区开展以节水为重点内容的绿色高质量转型升级和循环化改造，加快节水及水循环利用设施建设"⟩
theorem rule_6a8723e49c97_35 (e : Evidence) (cs : List Claim) :
    review check_6a8723e49c97_35 e cs = .matchesText ↔ applies check_6a8723e49c97_35 e cs :=
  matches_iff check_6a8723e49c97_35 e cs
example : tests check_6a8723e49c97_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c7104668
原文节选
第十七条（节选）　鼓励、支持用能单位与节能服务机构采用合同能源管理方式实施节约能源改造，为用能单位提供节约能源分析评价、融资、技术改造等服务，并按照合同约定与用能单位分享节约能源效益。
政策表述与事项
-/
def check_458f84237c09_17 : Rule := ⟨"", [.encourage, .support], .none, "用能单位与节能服务机构采用合同能源管理方式实施节约能源改造，为用能单位提供节约能源分析评价、融资、技术改造等服务，并按照合同约定与用能单位分享节约能源效益"⟩
theorem rule_458f84237c09_17 (e : Evidence) (cs : List Claim) :
    review check_458f84237c09_17 e cs = .matchesText ↔ applies check_458f84237c09_17 e cs :=
  matches_iff check_458f84237c09_17 e cs
example : tests check_458f84237c09_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c7104668
原文节选
第二十条（节选）　鼓励民用建筑推广应用能源多元化系统，使用节能保暖材料，对供热热能建立科学完善的评估体系。
政策表述与事项
-/
def check_458f84237c09_20 : Rule := ⟨"", [.encourage], .none, "民用建筑推广应用能源多元化系统，使用节能保暖材料，对供热热能建立科学完善的评估体系"⟩
theorem rule_458f84237c09_20 (e : Evidence) (cs : List Claim) :
    review check_458f84237c09_20 e cs = .matchesText ↔ applies check_458f84237c09_20 e cs :=
  matches_iff check_458f84237c09_20 e cs
example : tests check_458f84237c09_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第三十七条（节选）　鼓励采用集装箱车辆、封闭厢式车辆、多轴重型车辆从事道路货物运输经营，应用多式联运、甩挂运输和共同配送等运输组织模式，实现规模化、集约化、网络化运输生产。
政策表述与事项
-/
def check_1e792596ecdc_37 : Rule := ⟨"", [.encourage], .none, "采用集装箱车辆、封闭厢式车辆、多轴重型车辆从事道路货物运输经营，应用多式联运、甩挂运输和共同配送等运输组织模式，实现规模化、集约化、网络化运输生产"⟩
theorem rule_1e792596ecdc_37 (e : Evidence) (cs : List Claim) :
    review check_1e792596ecdc_37 e cs = .matchesText ↔ applies check_1e792596ecdc_37 e cs :=
  matches_iff check_1e792596ecdc_37 e cs
example : tests check_1e792596ecdc_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第十二条（节选）　鼓励多个经营快递业务的企业共享末端服务设施，为用户提供便捷的快递末端服务。
政策表述与事项
-/
def check_8bdce6e75612_12 : Rule := ⟨"", [.encourage], .none, "多个经营快递业务的企业共享末端服务设施，为用户提供便捷的快递末端服务"⟩
theorem rule_8bdce6e75612_12 (e : Evidence) (cs : List Claim) :
    review check_8bdce6e75612_12 e cs = .matchesText ↔ applies check_8bdce6e75612_12 e cs :=
  matches_iff check_8bdce6e75612_12 e cs
example : tests check_8bdce6e75612_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第十七条（节选）　支持邮政企业、快递企业与制造业、农业、商贸流通业等相关企业加强信息沟通，共享设施和网络资源，推动邮政、快递与电子商务融合发展。
政策表述与事项
-/
def check_8bdce6e75612_17 : Rule := ⟨"", [.support], .none, "邮政企业、快递企业与制造业、农业、商贸流通业等相关企业加强信息沟通，共享设施和网络资源，推动邮政、快递与电子商务融合发展"⟩
theorem rule_8bdce6e75612_17 (e : Evidence) (cs : List Claim) :
    review check_8bdce6e75612_17 e cs = .matchesText ↔ applies check_8bdce6e75612_17 e cs :=
  matches_iff check_8bdce6e75612_17 e cs
example : tests check_8bdce6e75612_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第七条（节选）　鼓励、引导社会组织和个人开展地震群测群防，参加抗震救灾志愿服务。
政策表述与事项
-/
def check_6f8d478bc6cb_7 : Rule := ⟨"", [.encourage, .guide], .none, "社会组织和个人开展地震群测群防，参加抗震救灾志愿服务"⟩
theorem rule_6f8d478bc6cb_7 (e : Evidence) (cs : List Claim) :
    review check_6f8d478bc6cb_7 e cs = .matchesText ↔ applies check_6f8d478bc6cb_7 e cs :=
  matches_iff check_6f8d478bc6cb_7 e cs
example : tests check_6f8d478bc6cb_7 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第三十四条（节选）　鼓励县级以上人民政府组织编制地震小区划图，作为确定当地建设工程抗震设防要求的依据。
政策表述与事项
-/
def check_6f8d478bc6cb_34 : Rule := ⟨"", [.encourage], .none, "县级以上人民政府组织编制地震小区划图，作为确定当地建设工程抗震设防要求的依据"⟩
theorem rule_6f8d478bc6cb_34 (e : Evidence) (cs : List Claim) :
    review check_6f8d478bc6cb_34 e cs = .matchesText ↔ applies check_6f8d478bc6cb_34 e cs :=
  matches_iff check_6f8d478bc6cb_34 e cs
example : tests check_6f8d478bc6cb_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第三十五条（节选）　鼓励县级以上人民政府所在地城市和大型厂矿企业组织开展震害预测工作，依据震害预测结果，健全完善防震减灾措施和抗震救灾对策。
政策表述与事项
-/
def check_6f8d478bc6cb_35 : Rule := ⟨"", [.encourage], .none, "县级以上人民政府所在地城市和大型厂矿企业组织开展震害预测工作，依据震害预测结果，健全完善防震减灾措施和抗震救灾对策"⟩
theorem rule_6f8d478bc6cb_35 (e : Evidence) (cs : List Claim) :
    review check_6f8d478bc6cb_35 e cs = .matchesText ↔ applies check_6f8d478bc6cb_35 e cs :=
  matches_iff check_6f8d478bc6cb_35 e cs
example : tests check_6f8d478bc6cb_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省陇剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378
原文节选
第十二条（节选）　鼓励公民、法人和其他组织依法设立民营陇剧院团，建设陇剧展示、传习场所，开展陇剧演出展示、传承普及等活动。
政策表述与事项
-/
def check_41afca0ff24d_12 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织依法设立民营陇剧院团，建设陇剧展示、传习场所，开展陇剧演出展示、传承普及等活动"⟩
theorem rule_41afca0ff24d_12 (e : Evidence) (cs : List Claim) :
    review check_41afca0ff24d_12 e cs = .matchesText ↔ applies check_41afca0ff24d_12 e cs :=
  matches_iff check_41afca0ff24d_12 e cs
example : tests check_41afca0ff24d_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省陇剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378
原文节选
第十三条（节选）　鼓励和支持省陇剧院指导基层陇剧院团（演出团体）及群众性陇剧团队加强艺术创作项目规划，开展陇剧剧目生产选题论证评估，创排优秀陇剧剧目，提高演出质量和经营管理水平。
政策表述与事项
-/
def check_41afca0ff24d_13 : Rule := ⟨"", [.encourage, .support], .none, "省陇剧院指导基层陇剧院团（演出团体）及群众性陇剧团队加强艺术创作项目规划，开展陇剧剧目生产选题论证评估，创排优秀陇剧剧目，提高演出质量和经营管理水平"⟩
theorem rule_41afca0ff24d_13 (e : Evidence) (cs : List Claim) :
    review check_41afca0ff24d_13 e cs = .matchesText ↔ applies check_41afca0ff24d_13 e cs :=
  matches_iff check_41afca0ff24d_13 e cs
example : tests check_41afca0ff24d_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省陇剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378
原文节选
第十六条（节选）　鼓励具备条件的高等学校、职业学校开设陇剧相关专业或者课程，加大陇剧师资、教材编写、剧目创作等专业人才的培养力度。
政策表述与资格
-/
def check_41afca0ff24d_16 : Rule := ⟨"", [.encourage], .qualification "具备条件的", "高等学校、职业学校开设陇剧相关专业或者课程，加大陇剧师资、教材编写、剧目创作等专业人才的培养力度"⟩
theorem rule_41afca0ff24d_16 (e : Evidence) (cs : List Claim) :
    review check_41afca0ff24d_16 e cs = .matchesText ↔ applies check_41afca0ff24d_16 e cs :=
  matches_iff check_41afca0ff24d_16 e cs
example : tests check_41afca0ff24d_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《甘肃省陇剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378
原文节选
第十八条（节选）　鼓励陇剧代表性传承人、艺术名家收徒传艺，采取传帮带等方式传授陇剧；
政策表述与事项
-/
def check_41afca0ff24d_18 : Rule := ⟨"", [.encourage], .none, "陇剧代表性传承人、艺术名家收徒传艺，采取传帮带等方式传授陇剧"⟩
theorem rule_41afca0ff24d_18 (e : Evidence) (cs : List Claim) :
    review check_41afca0ff24d_18 e cs = .matchesText ↔ applies check_41afca0ff24d_18 e cs :=
  matches_iff check_41afca0ff24d_18 e cs
example : tests check_41afca0ff24d_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省陇剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378
原文节选
第二十条（节选）　鼓励和支持推出具有陇剧特色的文化旅游演艺项目，培育陇剧体验基地，合理利用陇剧资源开发文化创意产品。
政策表述与事项
-/
def check_41afca0ff24d_20 : Rule := ⟨"", [.encourage, .support], .none, "推出具有陇剧特色的文化旅游演艺项目，培育陇剧体验基地，合理利用陇剧资源开发文化创意产品"⟩
theorem rule_41afca0ff24d_20 (e : Evidence) (cs : List Claim) :
    review check_41afca0ff24d_20 e cs = .matchesText ↔ applies check_41afca0ff24d_20 e cs :=
  matches_iff check_41afca0ff24d_20 e cs
example : tests check_41afca0ff24d_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省陇剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378
原文节选
第二十四条（节选）　鼓励和引导公民、法人和其他组织通过兴办实体、资助项目、赞助活动、捐赠实物资料、提供场地设施设备、建立专项基金等形式参与陇剧保护传承，形成政府扶持、院团筹措、社会融资、市场运作的多元化发展格局。
政策表述与事项
-/
def check_41afca0ff24d_24 : Rule := ⟨"", [.encourage, .guide], .none, "公民、法人和其他组织通过兴办实体、资助项目、赞助活动、捐赠实物资料、提供场地设施设备、建立专项基金等形式参与陇剧保护传承，形成政府扶持、院团筹措、社会融资、市场运作的多元化发展格局"⟩
theorem rule_41afca0ff24d_24 (e : Evidence) (cs : List Claim) :
    review check_41afca0ff24d_24 e cs = .matchesText ↔ applies check_41afca0ff24d_24 e cs :=
  matches_iff check_41afca0ff24d_24 e cs
example : tests check_41afca0ff24d_24 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第三十五条（节选）　鼓励公民、法人和其他组织将其所有的非物质文化遗产资料和实物捐赠给公共文化机构收藏，或者委托公共文化机构保管、展出。
政策表述与事项
-/
def check_3ff8b573fae6_35 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织将其所有的非物质文化遗产资料和实物捐赠给公共文化机构收藏，或者委托公共文化机构保管、展出"⟩
theorem rule_3ff8b573fae6_35 (e : Evidence) (cs : List Claim) :
    review check_3ff8b573fae6_35 e cs = .matchesText ↔ applies check_3ff8b573fae6_35 e cs :=
  matches_iff check_3ff8b573fae6_35 e cs
example : tests check_3ff8b573fae6_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第四十三条（节选）　鼓励、支持公民、法人和其他组织运用数字化采集、处理、存储等技术对非物质文化遗产进行保护，推动文化产品和服务的数字化体验，实现非物质文化遗产有效诠释、展示、传播与开发利用。
政策表述与事项
-/
def check_3ff8b573fae6_43 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织运用数字化采集、处理、存储等技术对非物质文化遗产进行保护，推动文化产品和服务的数字化体验，实现非物质文化遗产有效诠释、展示、传播与开发利用"⟩
theorem rule_3ff8b573fae6_43 (e : Evidence) (cs : List Claim) :
    review check_3ff8b573fae6_43 e cs = .matchesText ↔ applies check_3ff8b573fae6_43 e cs :=
  matches_iff check_3ff8b573fae6_43 e cs
example : tests check_3ff8b573fae6_43 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第四十四条（节选）　鼓励、支持公民、法人和其他组织在有效保护的基础上，合理利用非物质文化遗产资源，挖掘非物质文化遗产文化价值和经济价值，开发具有地方特色的传统文化产品、服务和旅游项目，打造特色鲜明的文化品牌。
政策表述与事项
-/
def check_3ff8b573fae6_44 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织在有效保护的基础上，合理利用非物质文化遗产资源，挖掘非物质文化遗产文化价值和经济价值，开发具有地方特色的传统文化产品、服务和旅游项目，打造特色鲜明的文化品牌"⟩
theorem rule_3ff8b573fae6_44 (e : Evidence) (cs : List Claim) :
    review check_3ff8b573fae6_44 e cs = .matchesText ↔ applies check_3ff8b573fae6_44 e cs :=
  matches_iff check_3ff8b573fae6_44 e cs
example : tests check_3ff8b573fae6_44 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第四十五条（节选）　鼓励、支持项目保护单位、代表性传承人与高等院校、研究机构、企业等建立产学研合作平台，推动非物质文化遗产与教育、科技、文化创意、康养、旅游等产业融合发展。
政策表述与事项
-/
def check_3ff8b573fae6_45 : Rule := ⟨"", [.encourage, .support], .none, "项目保护单位、代表性传承人与高等院校、研究机构、企业等建立产学研合作平台，推动非物质文化遗产与教育、科技、文化创意、康养、旅游等产业融合发展"⟩
theorem rule_3ff8b573fae6_45 (e : Evidence) (cs : List Claim) :
    review check_3ff8b573fae6_45 e cs = .matchesText ↔ applies check_3ff8b573fae6_45 e cs :=
  matches_iff check_3ff8b573fae6_45 e cs
example : tests check_3ff8b573fae6_45 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
