import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《哈尔滨市东北抗联文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48
原文节选
第十八条（节选）　征集应当遵循自愿、公平的原则。
并列原则核对
-/
def check_99afa30fb275_18 : Rule := ⟨.principles, "征集", "遵循", "自愿", ["公平"]⟩
theorem rule_99afa30fb275_18 (e : Evidence) :
    review check_99afa30fb275_18 e = .unmet ↔ gap check_99afa30fb275_18 e :=
  gap_iff check_99afa30fb275_18 e
example : tests check_99afa30fb275_18 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2c7a26c319c
原文节选
第三条（节选）　中小学校用地保护应当坚持政府主导、统筹规划、合理布局、依法保护的原则。
并列原则核对
-/
def check_88fd3e1c00e3_3 : Rule := ⟨.principles, "中小学校用地保护", "坚持", "政府主导", ["统筹规划", "合理布局", "依法保护"]⟩
theorem rule_88fd3e1c00e3_3 (e : Evidence) :
    review check_88fd3e1c00e3_3 e = .unmet ↔ gap check_88fd3e1c00e3_3 e :=
  gap_iff check_88fd3e1c00e3_3 e
example : tests check_88fd3e1c00e3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
原文节选
第十八条（节选）　改建、扩建公共体育设施，应当符合本市公共体育设施发展规划和国家规定的技术指标及安全、卫生标准，
标准规范核对
-/
def check_9caed8fef630_18 : Rule := ⟨.technical, "改建、扩建公共体育设施，", "符合", "本市公共体育设施发展规划和国家规定的技术指标及安全、卫生标准", []⟩
theorem rule_9caed8fef630_18 (e : Evidence) :
    review check_9caed8fef630_18 e = .unmet ↔ gap check_9caed8fef630_18 e :=
  gap_iff check_9caed8fef630_18 e
example : tests check_9caed8fef630_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第三条（节选）　历史文化名城保护工作，应当遵循科学规划、分类管理、严格保护、永续利用的原则，
并列原则核对
-/
def check_826390397154_3 : Rule := ⟨.principles, "历史文化名城保护工作，", "遵循", "科学规划", ["分类管理", "严格保护", "永续利用"]⟩
theorem rule_826390397154_3 (e : Evidence) :
    review check_826390397154_3 e = .unmet ↔ gap check_826390397154_3 e :=
  gap_iff check_826390397154_3 e
example : tests check_826390397154_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第二十五条（节选）　各项建设用地和建设工程，应当符合城乡规划和规划管理的技术规定，
规定要求核对
-/
def check_74a9f6ad62ef_25 : Rule := ⟨.provisions, "各项建设用地和建设工程，", "符合", "城乡规划和规划管理的技术规定", []⟩
theorem rule_74a9f6ad62ef_25 (e : Evidence) :
    review check_74a9f6ad62ef_25 e = .unmet ↔ gap check_74a9f6ad62ef_25 e :=
  gap_iff check_74a9f6ad62ef_25 e
example : tests check_74a9f6ad62ef_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第四十四条（节选）　沿用地界线布置的建筑物、构筑物退让地界的距离应当符合消防、防空、抗震、防洪、卫生等法律、法规的规定和国家标准、技术规范，
标准规范核对
-/
def check_74a9f6ad62ef_44 : Rule := ⟨.technical, "沿用地界线布置的建筑物、构筑物退让地界的距离", "符合", "消防、防空、抗震、防洪、卫生等法律、法规的规定和国家标准、技术规范", []⟩
theorem rule_74a9f6ad62ef_44 (e : Evidence) :
    review check_74a9f6ad62ef_44 e = .unmet ↔ gap check_74a9f6ad62ef_44 e :=
  gap_iff check_74a9f6ad62ef_44 e
example : tests check_74a9f6ad62ef_44 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第四条（节选）　城市公共汽车、电车和轮渡船客运管理应当遵循统筹规划、政策扶持、规模发展、规范运营、服务公众的原则。
并列原则核对
-/
def check_b5fb1aad4ce3_4 : Rule := ⟨.principles, "城市公共汽车、电车和轮渡船客运管理", "遵循", "统筹规划", ["政策扶持", "规模发展", "规范运营", "服务公众"]⟩
theorem rule_b5fb1aad4ce3_4 (e : Evidence) :
    review check_b5fb1aad4ce3_4 e = .unmet ↔ gap check_b5fb1aad4ce3_4 e :=
  gap_iff check_b5fb1aad4ce3_4 e
example : tests check_b5fb1aad4ce3_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第二十六条（节选）　公交企业在营运中应当执行载客定员标准。
标准规范核对
-/
def check_b5fb1aad4ce3_26 : Rule := ⟨.technical, "公交企业在营运中", "执行", "载客定员标准", []⟩
theorem rule_b5fb1aad4ce3_26 (e : Evidence) :
    review check_b5fb1aad4ce3_26 e = .unmet ↔ gap check_b5fb1aad4ce3_26 e :=
  gap_iff check_b5fb1aad4ce3_26 e
example : tests check_b5fb1aad4ce3_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第四十四条（节选）　在公共汽车、电车和轮渡船设置广告,应当符合有关法律、法规的规定，
规定要求核对
-/
def check_b5fb1aad4ce3_44 : Rule := ⟨.provisions, "在公共汽车、电车和轮渡船设置广告,", "符合", "有关法律、法规的规定", []⟩
theorem rule_b5fb1aad4ce3_44 (e : Evidence) :
    review check_b5fb1aad4ce3_44 e = .unmet ↔ gap check_b5fb1aad4ce3_44 e :=
  gap_iff check_b5fb1aad4ce3_44 e
example : tests check_b5fb1aad4ce3_44 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第二十四条（节选）　排水户向城市排水设施排放的污水，应当符合国家有关标准；
标准规范核对
-/
def check_36aa82c3d685_24 : Rule := ⟨.technical, "排水户向城市排水设施排放的污水，", "符合", "国家有关标准", []⟩
theorem rule_36aa82c3d685_24 (e : Evidence) :
    review check_36aa82c3d685_24 e = .unmet ↔ gap check_36aa82c3d685_24 e :=
  gap_iff check_36aa82c3d685_24 e
example : tests check_36aa82c3d685_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第三十条（节选）　污泥运输车辆应当符合密封、防水、防渗漏和防遗撒的标准。
标准规范核对
-/
def check_36aa82c3d685_30 : Rule := ⟨.technical, "污泥运输车辆", "符合", "密封、防水、防渗漏和防遗撒的标准", []⟩
theorem rule_36aa82c3d685_30 (e : Evidence) :
    review check_36aa82c3d685_30 e = .unmet ↔ gap check_36aa82c3d685_30 e :=
  gap_iff check_36aa82c3d685_30 e
example : tests check_36aa82c3d685_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第九条（节选）　城市轨道交通规划应当符合国民经济和社会发展规划，
规划方案核对
-/
def check_8bb90a4ad258_9 : Rule := ⟨.planning, "城市轨道交通规划", "符合", "国民经济和社会发展规划", []⟩
theorem rule_8bb90a4ad258_9 (e : Evidence) :
    review check_8bb90a4ad258_9 e = .unmet ↔ gap check_8bb90a4ad258_9 e :=
  gap_iff check_8bb90a4ad258_9 e
example : tests check_8bb90a4ad258_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第十条（节选）　城市道路的勘察、设计、施工和监理活动，应当符合国家和省的技术标准、规范和规程的规定。
规定要求核对
-/
def check_764f5b15458f_10 : Rule := ⟨.provisions, "城市道路的勘察、设计、施工和监理活动，", "符合", "国家和省的技术标准、规范和规程的规定", []⟩
theorem rule_764f5b15458f_10 (e : Evidence) :
    review check_764f5b15458f_10 e = .unmet ↔ gap check_764f5b15458f_10 e :=
  gap_iff check_764f5b15458f_10 e
example : tests check_764f5b15458f_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文节选
第三条（节选）　客运出租汽车管理应当坚持科学规划、适度发展、动态调整、安全便民的原则。
并列原则核对
-/
def check_cde91cab2cd8_3 : Rule := ⟨.principles, "客运出租汽车管理", "坚持", "科学规划", ["适度发展", "动态调整", "安全便民"]⟩
theorem rule_cde91cab2cd8_3 (e : Evidence) :
    review check_cde91cab2cd8_3 e = .unmet ↔ gap check_cde91cab2cd8_3 e :=
  gap_iff check_cde91cab2cd8_3 e
example : tests check_cde91cab2cd8_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第四条（节选）　从事建筑市场活动应当遵循公平竞争、诚实信用和依法交易的原则；
并列原则核对
-/
def check_8b7cb6ae18ec_4 : Rule := ⟨.principles, "从事建筑市场活动", "遵循", "公平竞争", ["诚实信用和依法交易"]⟩
theorem rule_8b7cb6ae18ec_4 (e : Evidence) :
    review check_8b7cb6ae18ec_4 e = .unmet ↔ gap check_8b7cb6ae18ec_4 e :=
  gap_iff check_8b7cb6ae18ec_4 e
example : tests check_8b7cb6ae18ec_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第二十六条（节选）　中介服务机构及其从业人员从事建筑活动，应当遵守国家法律法规、工程建设强制性标准，
标准规范核对
-/
def check_8b7cb6ae18ec_26 : Rule := ⟨.technical, "中介服务机构及其从业人员从事建筑活动，", "遵守", "国家法律法规、工程建设强制性标准", []⟩
theorem rule_8b7cb6ae18ec_26 (e : Evidence) :
    review check_8b7cb6ae18ec_26 e = .unmet ↔ gap check_8b7cb6ae18ec_26 e :=
  gap_iff check_8b7cb6ae18ec_26 e
example : tests check_8b7cb6ae18ec_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第四条（节选）　停车场设置、管理应当遵循科学规划、合理布局、配套建设、方便群众、规范使用的原则。
并列原则核对
-/
def check_5bb1250bb6e6_4 : Rule := ⟨.principles, "停车场设置、管理", "遵循", "科学规划", ["合理布局", "配套建设", "方便群众", "规范使用"]⟩
theorem rule_5bb1250bb6e6_4 (e : Evidence) :
    review check_5bb1250bb6e6_4 e = .unmet ↔ gap check_5bb1250bb6e6_4 e :=
  gap_iff check_5bb1250bb6e6_4 e
example : tests check_5bb1250bb6e6_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文节选
第八条（节选）　松花江新发饮用水水源保护区的划定和调整方案，应当执行有关法律法规和技术规范。
标准规范核对
-/
def check_56d712278cb2_8 : Rule := ⟨.technical, "松花江新发饮用水水源保护区的划定和调整方案，", "执行", "有关法律法规和技术规范", []⟩
theorem rule_56d712278cb2_8 (e : Evidence) :
    review check_56d712278cb2_8 e = .unmet ↔ gap check_56d712278cb2_8 e :=
  gap_iff check_56d712278cb2_8 e
example : tests check_56d712278cb2_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第三条（节选）　民营企业促进工作应当坚持平等保护、政策引导、优化服务、权益保障的原则。
并列原则核对
-/
def check_afde33c0db01_3 : Rule := ⟨.principles, "民营企业促进工作", "坚持", "平等保护", ["政策引导", "优化服务", "权益保障"]⟩
theorem rule_afde33c0db01_3 (e : Evidence) :
    review check_afde33c0db01_3 e = .unmet ↔ gap check_afde33c0db01_3 e :=
  gap_iff check_afde33c0db01_3 e
example : tests check_afde33c0db01_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第七条（节选）　河道整治规划应当符合流域综合规划和国家规定的防洪、排涝、环境保护、通航标准以及有关技术规定，
规定要求核对
-/
def check_1011717703fe_7 : Rule := ⟨.provisions, "河道整治规划", "符合", "流域综合规划和国家规定的防洪、排涝、环境保护、通航标准以及有关技术规定", []⟩
theorem rule_1011717703fe_7 (e : Evidence) :
    review check_1011717703fe_7 e = .unmet ↔ gap check_1011717703fe_7 e :=
  gap_iff check_1011717703fe_7 e
example : tests check_1011717703fe_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第三十条（节选）　河道采砂规划应当符合流域综合规划和流域防洪、河道整治及航道整治等专业规划，
规划方案核对
-/
def check_1011717703fe_30 : Rule := ⟨.planning, "河道采砂规划", "符合", "流域综合规划和流域防洪、河道整治及航道整治等专业规划", []⟩
theorem rule_1011717703fe_30 (e : Evidence) :
    review check_1011717703fe_30 e = .unmet ↔ gap check_1011717703fe_30 e :=
  gap_iff check_1011717703fe_30 e
example : tests check_1011717703fe_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第二十六条（节选）　学校应当执行国家体育锻炼标准，
标准规范核对
-/
def check_1f3345a79058_26 : Rule := ⟨.technical, "学校", "执行", "国家体育锻炼标准", []⟩
theorem rule_1f3345a79058_26 (e : Evidence) :
    review check_1f3345a79058_26 e = .unmet ↔ gap check_1f3345a79058_26 e :=
  gap_iff check_1f3345a79058_26 e
example : tests check_1f3345a79058_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第八条（节选）　需要设置电梯的建设项目，电梯选型、数量配置、供电电源及安全设施应当符合国家、省的相关规定和标准。
标准规范核对
-/
def check_7772e4cc1411_8 : Rule := ⟨.technical, "需要设置电梯的建设项目，电梯选型、数量配置、供电电源及安全设施", "符合", "国家、省的相关规定和标准", []⟩
theorem rule_7772e4cc1411_8 (e : Evidence) :
    review check_7772e4cc1411_8 e = .unmet ↔ gap check_7772e4cc1411_8 e :=
  gap_iff check_7772e4cc1411_8 e
example : tests check_7772e4cc1411_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文节选
第七条（节选）　任何组织和个人都应当遵守经依法批准并公布的城乡规划，
规划方案核对
-/
def check_348b32b5451e_7 : Rule := ⟨.planning, "任何组织和个人都", "遵守", "经依法批准并公布的城乡规划", []⟩
theorem rule_348b32b5451e_7 (e : Evidence) :
    review check_348b32b5451e_7 e = .unmet ↔ gap check_348b32b5451e_7 e :=
  gap_iff check_348b32b5451e_7 e
example : tests check_348b32b5451e_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a32afc6824fb
原文节选
第四条（节选）　院前医疗急救是公共卫生事业的重要组成部分，其建设管理应当遵循统筹规划、整合资源、挖掘潜力、分步实施、提高效能的原则。
并列原则核对
-/
def check_f83d7fcb1036_4 : Rule := ⟨.principles, "院前医疗急救是公共卫生事业的重要组成部分，其建设管理", "遵循", "统筹规划", ["整合资源", "挖掘潜力", "分步实施", "提高效能"]⟩
theorem rule_f83d7fcb1036_4 (e : Evidence) :
    review check_f83d7fcb1036_4 e = .unmet ↔ gap check_f83d7fcb1036_4 e :=
  gap_iff check_f83d7fcb1036_4 e
example : tests check_f83d7fcb1036_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
