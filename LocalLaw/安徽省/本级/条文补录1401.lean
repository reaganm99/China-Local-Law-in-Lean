import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第八条（节选）　自贸试验区建设应当符合国土空间规划，
规划方案核对
-/
def check_9698b9dfea35_8 : Rule := ⟨.planning, "自贸试验区建设", "符合", "国土空间规划", []⟩
theorem rule_9698b9dfea35_8 (e : Evidence) :
    review check_9698b9dfea35_8 e = .unmet ↔ gap check_9698b9dfea35_8 e :=
  gap_iff check_9698b9dfea35_8 e
example : tests check_9698b9dfea35_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第四条（节选）　风景区管理应当坚持严格保护、统一规划、统一管理、合理开发、永续利用的原则。
并列原则核对
-/
def check_e398a73395eb_4 : Rule := ⟨.principles, "风景区管理", "坚持", "严格保护", ["统一规划", "统一管理", "合理开发", "永续利用"]⟩
theorem rule_e398a73395eb_4 (e : Evidence) :
    review check_e398a73395eb_4 e = .unmet ↔ gap check_e398a73395eb_4 e :=
  gap_iff check_e398a73395eb_4 e
example : tests check_e398a73395eb_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第七条（节选）　风景区内的单位、居民、僧尼和游客都应当遵守风景区的管理规定，
规定要求核对
-/
def check_e398a73395eb_7 : Rule := ⟨.provisions, "风景区内的单位、居民、僧尼和游客都", "遵守", "风景区的管理规定", []⟩
theorem rule_e398a73395eb_7 (e : Evidence) :
    review check_e398a73395eb_7 e = .unmet ↔ gap check_e398a73395eb_7 e :=
  gap_iff check_e398a73395eb_7 e
example : tests check_e398a73395eb_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第二十四条（节选）　专利标识的标注形式，应当符合国家有关规定。
规定要求核对
-/
def check_f5980266d9bc_24 : Rule := ⟨.provisions, "专利标识的标注形式，", "符合", "国家有关规定", []⟩
theorem rule_f5980266d9bc_24 (e : Evidence) :
    review check_f5980266d9bc_24 e = .unmet ↔ gap check_f5980266d9bc_24 e :=
  gap_iff check_f5980266d9bc_24 e
example : tests check_f5980266d9bc_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第三条（节选）　人力资源市场活动应当遵循合法、公平、诚信的原则。
并列原则核对
-/
def check_9979e6132a52_3 : Rule := ⟨.principles, "人力资源市场活动", "遵循", "合法", ["公平", "诚信"]⟩
theorem rule_9979e6132a52_3 (e : Evidence) :
    review check_9979e6132a52_3 e = .unmet ↔ gap check_9979e6132a52_3 e :=
  gap_iff check_9979e6132a52_3 e
example : tests check_9979e6132a52_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第三十四条（节选）　人力资源流动，应当遵守法律、法规对服务期、从业限制、保密、个人信息保护等方面的有关规定。
规定要求核对
-/
def check_9979e6132a52_34 : Rule := ⟨.provisions, "人力资源流动，", "遵守", "法律、法规对服务期、从业限制、保密、个人信息保护等方面的有关规定", []⟩
theorem rule_9979e6132a52_34 (e : Evidence) :
    review check_9979e6132a52_34 e = .unmet ↔ gap check_9979e6132a52_34 e :=
  gap_iff check_9979e6132a52_34 e
example : tests check_9979e6132a52_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df26841dfe
原文节选
第三条（节选）　听取和审议专项工作报告及满意度测评应当遵循法律法规规定，
规定要求核对
-/
def check_00c214b84e8b_3 : Rule := ⟨.provisions, "听取和审议专项工作报告及满意度测评", "遵循", "法律法规规定", []⟩
theorem rule_00c214b84e8b_3 (e : Evidence) :
    review check_00c214b84e8b_3 e = .unmet ↔ gap check_00c214b84e8b_3 e :=
  gap_iff check_00c214b84e8b_3 e
example : tests check_00c214b84e8b_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第三条（节选）　价格监督检查应当遵循合法、公正、公开的原则，
并列原则核对
-/
def check_5ab207dc2548_3 : Rule := ⟨.principles, "价格监督检查", "遵循", "合法", ["公正", "公开"]⟩
theorem rule_5ab207dc2548_3 (e : Evidence) :
    review check_5ab207dc2548_3 e = .unmet ↔ gap check_5ab207dc2548_3 e :=
  gap_iff check_5ab207dc2548_3 e
example : tests check_5ab207dc2548_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd58140d75
原文节选
第六条（节选）　企业和企业经营管理者从事生产经营活动，应当遵守法律、法规和规章，
规定要求核对
-/
def check_7a3bfb0c86f2_6 : Rule := ⟨.provisions, "企业和企业经营管理者从事生产经营活动，", "遵守", "法律、法规和规章", []⟩
theorem rule_7a3bfb0c86f2_6 (e : Evidence) :
    review check_7a3bfb0c86f2_6 e = .unmet ↔ gap check_7a3bfb0c86f2_6 e :=
  gap_iff check_7a3bfb0c86f2_6 e
example : tests check_7a3bfb0c86f2_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第十九条（节选）　传统村落保护规划应当符合国土空间规划，
规划方案核对
-/
def check_83b51928d353_19 : Rule := ⟨.planning, "传统村落保护规划", "符合", "国土空间规划", []⟩
theorem rule_83b51928d353_19 (e : Evidence) :
    review check_83b51928d353_19 e = .unmet ↔ gap check_83b51928d353_19 e :=
  gap_iff check_83b51928d353_19 e
example : tests check_83b51928d353_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第二十三条（节选）　在传统村落保护范围内进行建设活动，应当符合村庄规划、传统村落保护规划，
规划方案核对
-/
def check_83b51928d353_23 : Rule := ⟨.planning, "在传统村落保护范围内进行建设活动，", "符合", "村庄规划、传统村落保护规划", []⟩
theorem rule_83b51928d353_23 (e : Evidence) :
    review check_83b51928d353_23 e = .unmet ↔ gap check_83b51928d353_23 e :=
  gap_iff check_83b51928d353_23 e
example : tests check_83b51928d353_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文节选
第四条（节选）　水泥的生产和使用，应当坚持限制袋装、鼓励散装的原则，
并列原则核对
-/
def check_ac211aa3058c_4 : Rule := ⟨.principles, "水泥的生产和使用，", "坚持", "限制袋装", ["鼓励散装"]⟩
theorem rule_ac211aa3058c_4 (e : Evidence) :
    review check_ac211aa3058c_4 e = .unmet ↔ gap check_ac211aa3058c_4 e :=
  gap_iff check_ac211aa3058c_4 e
example : tests check_ac211aa3058c_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文节选
第三十一条（节选）　专用车辆驾驶人应当遵守道路交通安全和道路运输法律、法规以及道路限速、限行规定，
规定要求核对
-/
def check_ac211aa3058c_31 : Rule := ⟨.provisions, "专用车辆驾驶人", "遵守", "道路交通安全和道路运输法律、法规以及道路限速、限行规定", []⟩
theorem rule_ac211aa3058c_31 (e : Evidence) :
    review check_ac211aa3058c_31 e = .unmet ↔ gap check_ac211aa3058c_31 e :=
  gap_iff check_ac211aa3058c_31 e
example : tests check_ac211aa3058c_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第十五条（节选）　茶叶生产企业、农民专业合作社应当执行法律、法规的规定和国家有关强制性标准，
标准规范核对
-/
def check_0bfba7b0e29b_15 : Rule := ⟨.technical, "茶叶生产企业、农民专业合作社", "执行", "法律、法规的规定和国家有关强制性标准", []⟩
theorem rule_0bfba7b0e29b_15 (e : Evidence) :
    review check_0bfba7b0e29b_15 e = .unmet ↔ gap check_0bfba7b0e29b_15 e :=
  gap_iff check_0bfba7b0e29b_15 e
example : tests check_0bfba7b0e29b_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第十八条（节选）　茶叶的包装材料应当执行国家有关强制性标准以及其他农产品质量安全规定。
规定要求核对
-/
def check_0bfba7b0e29b_18 : Rule := ⟨.provisions, "茶叶的包装材料", "执行", "国家有关强制性标准以及其他农产品质量安全规定", []⟩
theorem rule_0bfba7b0e29b_18 (e : Evidence) :
    review check_0bfba7b0e29b_18 e = .unmet ↔ gap check_0bfba7b0e29b_18 e :=
  gap_iff check_0bfba7b0e29b_18 e
example : tests check_0bfba7b0e29b_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第十八条（节选）　高速公路用地范围内广告标牌设施的设置，应当符合省人民政府交通运输主管部门的规划。
规划方案核对
-/
def check_1546c9175fe3_18 : Rule := ⟨.planning, "高速公路用地范围内广告标牌设施的设置，", "符合", "省人民政府交通运输主管部门的规划", []⟩
theorem rule_1546c9175fe3_18 (e : Evidence) :
    review check_1546c9175fe3_18 e = .unmet ↔ gap check_1546c9175fe3_18 e :=
  gap_iff check_1546c9175fe3_18 e
example : tests check_1546c9175fe3_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文节选
第四条（节选）　内部审计工作应当遵循依法、独立、客观、公正的原则。
并列原则核对
-/
def check_403083af73ea_4 : Rule := ⟨.principles, "内部审计工作", "遵循", "依法", ["独立", "客观", "公正"]⟩
theorem rule_403083af73ea_4 (e : Evidence) :
    review check_403083af73ea_4 e = .unmet ↔ gap check_403083af73ea_4 e :=
  gap_iff check_403083af73ea_4 e
example : tests check_403083af73ea_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文节选
第十条（节选）　农业机械作业应当执行国家、行业和省规定的强制性质量标准；
标准规范核对
-/
def check_ad99656251ee_10 : Rule := ⟨.technical, "农业机械作业", "执行", "国家、行业和省规定的强制性质量标准", []⟩
theorem rule_ad99656251ee_10 (e : Evidence) :
    review check_ad99656251ee_10 e = .unmet ↔ gap check_ad99656251ee_10 e :=
  gap_iff check_ad99656251ee_10 e
example : tests check_ad99656251ee_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第十三条（节选）　使用农药应当遵守国家有关农药安全使用的规定，
规定要求核对
-/
def check_41386f0ad75b_13 : Rule := ⟨.provisions, "使用农药", "遵守", "国家有关农药安全使用的规定", []⟩
theorem rule_41386f0ad75b_13 (e : Evidence) :
    review check_41386f0ad75b_13 e = .unmet ↔ gap check_41386f0ad75b_13 e :=
  gap_iff check_41386f0ad75b_13 e
example : tests check_41386f0ad75b_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第二十三条（节选）　发布种子广告，其内容应当符合《中华人民共和国种子法》和有关广告的法律、法规规定，
规定要求核对
-/
def check_13d312b14424_23 : Rule := ⟨.provisions, "发布种子广告，其内容", "符合", "《中华人民共和国种子法》和有关广告的法律、法规规定", []⟩
theorem rule_13d312b14424_23 (e : Evidence) :
    review check_13d312b14424_23 e = .unmet ↔ gap check_13d312b14424_23 e :=
  gap_iff check_13d312b14424_23 e
example : tests check_13d312b14424_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省凌家滩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf3e7c0f22
原文节选
第十七条（节选）　凌家滩遗址的展示利用，应当符合凌家滩遗址保护规划及专项保护方案，
规划方案核对
-/
def check_a3468dc7078a_17 : Rule := ⟨.planning, "凌家滩遗址的展示利用，", "符合", "凌家滩遗址保护规划及专项保护方案", []⟩
theorem rule_a3468dc7078a_17 (e : Evidence) :
    review check_a3468dc7078a_17 e = .unmet ↔ gap check_a3468dc7078a_17 e :=
  gap_iff check_a3468dc7078a_17 e
example : tests check_a3468dc7078a_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第二十三条（节选）　劳动安全卫生防护仪器设备和劳动防护用品的设计、制造，必须符合国家和省规定的标准。
标准规范核对
-/
def check_4c8391f57392_23 : Rule := ⟨.technical, "劳动安全卫生防护仪器设备和劳动防护用品的设计、制造，", "符合", "国家和省规定的标准", []⟩
theorem rule_4c8391f57392_23 (e : Evidence) :
    review check_4c8391f57392_23 e = .unmet ↔ gap check_4c8391f57392_23 e :=
  gap_iff check_4c8391f57392_23 e
example : tests check_4c8391f57392_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101724fe51386674f
原文节选
第三条（节选）　新型墙体材料的推广应用，应当遵循技术创新、资源综合利用、节能环保和因地制宜的原则。
并列原则核对
-/
def check_f331111242ed_3 : Rule := ⟨.principles, "新型墙体材料的推广应用，", "遵循", "技术创新", ["资源综合利用", "节能环保和因地制宜"]⟩
theorem rule_f331111242ed_3 (e : Evidence) :
    review check_f331111242ed_3 e = .unmet ↔ gap check_f331111242ed_3 e :=
  gap_iff check_f331111242ed_3 e
example : tests check_f331111242ed_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101724fe51386674f
原文节选
第十五条（节选）　新型墙体材料生产项目建设应当遵循科学规划、合理布局的原则。
并列原则核对
-/
def check_f331111242ed_15 : Rule := ⟨.principles, "新型墙体材料生产项目建设", "遵循", "科学规划", ["合理布局"]⟩
theorem rule_f331111242ed_15 (e : Evidence) :
    review check_f331111242ed_15 e = .unmet ↔ gap check_f331111242ed_15 e :=
  gap_iff check_f331111242ed_15 e
example : tests check_f331111242ed_15 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101724fe51386674f
原文节选
第二十一条（节选）　新型墙体材料应当符合产品质量标准，
标准规范核对
-/
def check_f331111242ed_21 : Rule := ⟨.technical, "新型墙体材料", "符合", "产品质量标准", []⟩
theorem rule_f331111242ed_21 (e : Evidence) :
    review check_f331111242ed_21 e = .unmet ↔ gap check_f331111242ed_21 e :=
  gap_iff check_f331111242ed_21 e
example : tests check_f331111242ed_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第七条（节选）　司法鉴定活动应当遵循客观、公正、科学的原则，
并列原则核对
-/
def check_f750bbe7913a_7 : Rule := ⟨.principles, "司法鉴定活动", "遵循", "客观", ["公正", "科学"]⟩
theorem rule_f750bbe7913a_7 (e : Evidence) :
    review check_f750bbe7913a_7 e = .unmet ↔ gap check_f750bbe7913a_7 e :=
  gap_iff check_f750bbe7913a_7 e
example : tests check_f750bbe7913a_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0d970d725b0
原文节选
第三条（节选）　地下水管理应当遵循统筹规划、节水优先、高效利用、系统治理的原则，
并列原则核对
-/
def check_49950c55d872_3 : Rule := ⟨.principles, "地下水管理", "遵循", "统筹规划", ["节水优先", "高效利用", "系统治理"]⟩
theorem rule_49950c55d872_3 (e : Evidence) :
    review check_49950c55d872_3 e = .unmet ↔ gap check_49950c55d872_3 e :=
  gap_iff check_49950c55d872_3 e
example : tests check_49950c55d872_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第三条（节选）　地方金融工作应当遵循安全审慎、规范有序、创新发展的原则，
并列原则核对
-/
def check_1397b993d278_3 : Rule := ⟨.principles, "地方金融工作", "遵循", "安全审慎", ["规范有序", "创新发展"]⟩
theorem rule_1397b993d278_3 (e : Evidence) :
    review check_1397b993d278_3 e = .unmet ↔ gap check_1397b993d278_3 e :=
  gap_iff check_1397b993d278_3 e
example : tests check_1397b993d278_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第十三条（节选）　地方金融组织的董事、监事和高级管理人员应当遵守国家和省监督管理要求，
规定要求核对
-/
def check_1397b993d278_13 : Rule := ⟨.provisions, "地方金融组织的董事、监事和高级管理人员", "遵守", "国家和省监督管理要求", []⟩
theorem rule_1397b993d278_13 (e : Evidence) :
    review check_1397b993d278_13 e = .unmet ↔ gap check_1397b993d278_13 e :=
  gap_iff check_1397b993d278_13 e
example : tests check_1397b993d278_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第二十八条（节选）　地方金融监督管理部门、协助进行现场检查的专业机构、地方金融行业自律组织及其工作人员，应当执行国家金融安全保密有关规定，
规定要求核对
-/
def check_1397b993d278_28 : Rule := ⟨.provisions, "地方金融监督管理部门、协助进行现场检查的专业机构、地方金融行业自律组织及其工作人员，", "执行", "国家金融安全保密有关规定", []⟩
theorem rule_1397b993d278_28 (e : Evidence) :
    review check_1397b993d278_28 e = .unmet ↔ gap check_1397b993d278_28 e :=
  gap_iff check_1397b993d278_28 e
example : tests check_1397b993d278_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第七条（节选）　规划区内的建设活动应当符合经依法批准的城乡规划。
规划方案核对
-/
def check_c6e0413dde15_7 : Rule := ⟨.planning, "规划区内的建设活动", "符合", "经依法批准的城乡规划", []⟩
theorem rule_c6e0413dde15_7 (e : Evidence) :
    review check_c6e0413dde15_7 e = .unmet ↔ gap check_c6e0413dde15_7 e :=
  gap_iff check_c6e0413dde15_7 e
example : tests check_c6e0413dde15_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第十一条（节选）　制定城乡规划应当遵守法律、法规和国家、省有关标准和技术规范。
标准规范核对
-/
def check_c6e0413dde15_11 : Rule := ⟨.technical, "制定城乡规划", "遵守", "法律、法规和国家、省有关标准和技术规范", []⟩
theorem rule_c6e0413dde15_11 (e : Evidence) :
    review check_c6e0413dde15_11 e = .unmet ↔ gap check_c6e0413dde15_11 e :=
  gap_iff check_c6e0413dde15_11 e
example : tests check_c6e0413dde15_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第二十一条（节选）　城市、镇的总体规划应当符合城镇体系规划，
规划方案核对
-/
def check_c6e0413dde15_21 : Rule := ⟨.planning, "城市、镇的总体规划", "符合", "城镇体系规划", []⟩
theorem rule_c6e0413dde15_21 (e : Evidence) :
    review check_c6e0413dde15_21 e = .unmet ↔ gap check_c6e0413dde15_21 e :=
  gap_iff check_c6e0413dde15_21 e
example : tests check_c6e0413dde15_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文节选
第三条（节选）　城市公共汽车客运是为公众提供基本出行服务的社会公益性事业，应当遵循政府主导、统筹规划、方便公众、安全便捷、绿色发展的原则。
并列原则核对
-/
def check_6a7ae0dcc4db_3 : Rule := ⟨.principles, "城市公共汽车客运是为公众提供基本出行服务的社会公益性事业，", "遵循", "政府主导", ["统筹规划", "方便公众", "安全便捷", "绿色发展"]⟩
theorem rule_6a7ae0dcc4db_3 (e : Evidence) :
    review check_6a7ae0dcc4db_3 e = .unmet ↔ gap check_6a7ae0dcc4db_3 e :=
  gap_iff check_6a7ae0dcc4db_3 e
example : tests check_6a7ae0dcc4db_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文节选
第十三条（节选）　从事城市公共汽车客运运营的车辆，应当符合规定的车型、相关技术标准，
标准规范核对
-/
def check_6a7ae0dcc4db_13 : Rule := ⟨.technical, "从事城市公共汽车客运运营的车辆，", "符合", "规定的车型、相关技术标准", []⟩
theorem rule_6a7ae0dcc4db_13 (e : Evidence) :
    review check_6a7ae0dcc4db_13 e = .unmet ↔ gap check_6a7ae0dcc4db_13 e :=
  gap_iff check_6a7ae0dcc4db_13 e
example : tests check_6a7ae0dcc4db_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第九条（节选）　城市中的建筑物和设施，应当符合国家规定的城市容貌标准。
标准规范核对
-/
def check_1c86b9f9bc44_9 : Rule := ⟨.technical, "城市中的建筑物和设施，", "符合", "国家规定的城市容貌标准", []⟩
theorem rule_1c86b9f9bc44_9 (e : Evidence) :
    review check_1c86b9f9bc44_9 e = .unmet ↔ gap check_1c86b9f9bc44_9 e :=
  gap_iff check_1c86b9f9bc44_9 e
example : tests check_1c86b9f9bc44_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第十三条（节选）　在城市建筑物上安装空调室外机、排气扇（管）、防盗窗（网）、遮阳篷、太阳能热水器等，应当符合城市人民政府市容环境卫生行政主管部门的规定。
规定要求核对
-/
def check_1c86b9f9bc44_13 : Rule := ⟨.provisions, "在城市建筑物上安装空调室外机、排气扇（管）、防盗窗（网）、遮阳篷、太阳能热水器等，", "符合", "城市人民政府市容环境卫生行政主管部门的规定", []⟩
theorem rule_1c86b9f9bc44_13 (e : Evidence) :
    review check_1c86b9f9bc44_13 e = .unmet ↔ gap check_1c86b9f9bc44_13 e :=
  gap_iff check_1c86b9f9bc44_13 e
example : tests check_1c86b9f9bc44_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第二十条（节选）　城市环境卫生，应当符合国家规定的城市环境卫生标准。
标准规范核对
-/
def check_1c86b9f9bc44_20 : Rule := ⟨.technical, "城市环境卫生，", "符合", "国家规定的城市环境卫生标准", []⟩
theorem rule_1c86b9f9bc44_20 (e : Evidence) :
    review check_1c86b9f9bc44_20 e = .unmet ↔ gap check_1c86b9f9bc44_20 e :=
  gap_iff check_1c86b9f9bc44_20 e
example : tests check_1c86b9f9bc44_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第七条（节选）　房地产价格评估，应当遵循公正、公平、公开的原则，
并列原则核对
-/
def check_3134aba95732_7 : Rule := ⟨.principles, "房地产价格评估，", "遵循", "公正", ["公平", "公开"]⟩
theorem rule_3134aba95732_7 (e : Evidence) :
    review check_3134aba95732_7 e = .unmet ↔ gap check_3134aba95732_7 e :=
  gap_iff check_3134aba95732_7 e
example : tests check_3134aba95732_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第三条（节选）　发展燃气事业，应当遵循统筹规划、配套建设、节能环保、智能高效的原则。
并列原则核对
-/
def check_5a97323663a8_3 : Rule := ⟨.principles, "发展燃气事业，", "遵循", "统筹规划", ["配套建设", "节能环保", "智能高效"]⟩
theorem rule_5a97323663a8_3 (e : Evidence) :
    review check_5a97323663a8_3 e = .unmet ↔ gap check_5a97323663a8_3 e :=
  gap_iff check_5a97323663a8_3 e
example : tests check_5a97323663a8_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第三十九条（节选）　燃气燃烧器具的安装、维修，应当符合国家有关标准。
标准规范核对
-/
def check_5a97323663a8_39 : Rule := ⟨.technical, "燃气燃烧器具的安装、维修，", "符合", "国家有关标准", []⟩
theorem rule_5a97323663a8_39 (e : Evidence) :
    review check_5a97323663a8_39 e = .unmet ↔ gap check_5a97323663a8_39 e :=
  gap_iff check_5a97323663a8_39 e
example : tests check_5a97323663a8_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第二十六条（节选）　接送幼儿的校车应当符合国家和省有关安全管理的规定。
规定要求核对
-/
def check_4a2203e96636_26 : Rule := ⟨.provisions, "接送幼儿的校车", "符合", "国家和省有关安全管理的规定", []⟩
theorem rule_4a2203e96636_26 (e : Evidence) :
    review check_4a2203e96636_26 e = .unmet ↔ gap check_4a2203e96636_26 e :=
  gap_iff check_4a2203e96636_26 e
example : tests check_4a2203e96636_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第三十二条（节选）　学校的建筑、设施等应当符合消防安全标准。
标准规范核对
-/
def check_1e50f183f091_32 : Rule := ⟨.technical, "学校的建筑、设施等", "符合", "消防安全标准", []⟩
theorem rule_1e50f183f091_32 (e : Evidence) :
    review check_1e50f183f091_32 e = .unmet ↔ gap check_1e50f183f091_32 e :=
  gap_iff check_1e50f183f091_32 e
example : tests check_1e50f183f091_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第五条（节选）　宗教团体、宗教院校、宗教活动场所和信教公民应当遵守宪法、法律、法规和规章，
规定要求核对
-/
def check_761811f510b9_5 : Rule := ⟨.provisions, "宗教团体、宗教院校、宗教活动场所和信教公民", "遵守", "宪法、法律、法规和规章", []⟩
theorem rule_761811f510b9_5 (e : Evidence) :
    review check_761811f510b9_5 e = .unmet ↔ gap check_761811f510b9_5 e :=
  gap_iff check_761811f510b9_5 e
example : tests check_761811f510b9_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第二十三条（节选）　宗教活动场所的常住人员和外来暂住人员，应当遵守户籍管理的规定。
规定要求核对
-/
def check_761811f510b9_23 : Rule := ⟨.provisions, "宗教活动场所的常住人员和外来暂住人员，", "遵守", "户籍管理的规定", []⟩
theorem rule_761811f510b9_23 (e : Evidence) :
    review check_761811f510b9_23 e = .unmet ↔ gap check_761811f510b9_23 e :=
  gap_iff check_761811f510b9_23 e
example : tests check_761811f510b9_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第三十九条（节选）　互联网宗教信息服务的内容应当符合有关法律、法规、规章和宗教事务管理的相关规定。
规定要求核对
-/
def check_761811f510b9_39 : Rule := ⟨.provisions, "互联网宗教信息服务的内容", "符合", "有关法律、法规、规章和宗教事务管理的相关规定", []⟩
theorem rule_761811f510b9_39 (e : Evidence) :
    review check_761811f510b9_39 e = .unmet ↔ gap check_761811f510b9_39 e :=
  gap_iff check_761811f510b9_39 e
example : tests check_761811f510b9_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第四十八条（节选）　本省宗教团体、宗教院校、宗教活动场所、宗教教职人员和信教公民与境外宗教组织进行友好往来和文化学术交流，应当坚持独立自主、互不干涉、相互尊重、平等友好的原则。
并列原则核对
-/
def check_761811f510b9_48 : Rule := ⟨.principles, "本省宗教团体、宗教院校、宗教活动场所、宗教教职人员和信教公民与境外宗教组织进行友好往来和文化学术交流，", "坚持", "独立自主", ["互不干涉", "相互尊重", "平等友好"]⟩
theorem rule_761811f510b9_48 (e : Evidence) :
    review check_761811f510b9_48 e = .unmet ↔ gap check_761811f510b9_48 e :=
  gap_iff check_761811f510b9_48 e
example : tests check_761811f510b9_48 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第七条（节选）　下级国土空间规划应当符合上级国土空间规划。
规划方案核对
-/
def check_9f8569187095_7 : Rule := ⟨.planning, "下级国土空间规划", "符合", "上级国土空间规划", []⟩
theorem rule_9f8569187095_7 (e : Evidence) :
    review check_9f8569187095_7 e = .unmet ↔ gap check_9f8569187095_7 e :=
  gap_iff check_9f8569187095_7 e
example : tests check_9f8569187095_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第二十九条（节选）　县级以上人民政府申请征收土地，应当符合《中华人民共和国土地管理法》规定的公共利益需要的情形和相关规划、计划要求，
规定要求核对
-/
def check_9f8569187095_29 : Rule := ⟨.provisions, "县级以上人民政府申请征收土地，", "符合", "《中华人民共和国土地管理法》规定的公共利益需要的情形和相关规划、计划要求", []⟩
theorem rule_9f8569187095_29 (e : Evidence) :
    review check_9f8569187095_29 e = .unmet ↔ gap check_9f8569187095_29 e :=
  gap_iff check_9f8569187095_29 e
example : tests check_9f8569187095_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第四十四条（节选）　[]{.mark}具体建设项目用地应当符合国家和省规定的建设用地标准。
标准规范核对
-/
def check_9f8569187095_44 : Rule := ⟨.technical, "[]{.mark}具体建设项目用地", "符合", "国家和省规定的建设用地标准", []⟩
theorem rule_9f8569187095_44 (e : Evidence) :
    review check_9f8569187095_44 e = .unmet ↔ gap check_9f8569187095_44 e :=
  gap_iff check_9f8569187095_44 e
example : tests check_9f8569187095_44 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172ca512f300ab2
原文节选
第二十五条（节选）　委托居民委员会办理有关事项，应当符合法律、法规的规定，
规定要求核对
-/
def check_207c37535c43_25 : Rule := ⟨.provisions, "委托居民委员会办理有关事项，", "符合", "法律、法规的规定", []⟩
theorem rule_207c37535c43_25 (e : Evidence) :
    review check_207c37535c43_25 e = .unmet ↔ gap check_207c37535c43_25 e :=
  gap_iff check_207c37535c43_25 e
example : tests check_207c37535c43_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第十五条（节选）　慈善组织按照国家规定为实现财产保值、增值进行投资的，应当遵循合法、安全、有效的原则，
并列原则核对
-/
def check_60c3ae8f77e9_15 : Rule := ⟨.principles, "慈善组织按照国家规定为实现财产保值、增值进行投资的，", "遵循", "合法", ["安全", "有效"]⟩
theorem rule_60c3ae8f77e9_15 (e : Evidence) :
    review check_60c3ae8f77e9_15 e = .unmet ↔ gap check_60c3ae8f77e9_15 e :=
  gap_iff check_60c3ae8f77e9_15 e
example : tests check_60c3ae8f77e9_15 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文节选
第二十二条（节选）　企业研制新产品、改进产品、进行技术改造、引进技术，应当符合《中华人民共和国标准化法》规定的标准化要求。
规定要求核对
-/
def check_bf4738d333a2_22 : Rule := ⟨.provisions, "企业研制新产品、改进产品、进行技术改造、引进技术，", "符合", "《中华人民共和国标准化法》规定的标准化要求", []⟩
theorem rule_bf4738d333a2_22 (e : Evidence) :
    review check_bf4738d333a2_22 e = .unmet ↔ gap check_bf4738d333a2_22 e :=
  gap_iff check_bf4738d333a2_22 e
example : tests check_bf4738d333a2_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d5116e51238
原文节选
第十九条（节选）　在湿地保护范围内进行旅游、动植物产品生产等活动，应当符合湿地保护规划，
规划方案核对
-/
def check_cfc8f1578083_19 : Rule := ⟨.planning, "在湿地保护范围内进行旅游、动植物产品生产等活动，", "符合", "湿地保护规划", []⟩
theorem rule_cfc8f1578083_19 (e : Evidence) :
    review check_cfc8f1578083_19 e = .unmet ↔ gap check_cfc8f1578083_19 e :=
  gap_iff check_cfc8f1578083_19 e
example : tests check_cfc8f1578083_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文节选
第十二条（节选）　区域评估应当符合国土空间规划，
规划方案核对
-/
def check_ae52862f7280_12 : Rule := ⟨.planning, "区域评估", "符合", "国土空间规划", []⟩
theorem rule_ae52862f7280_12 (e : Evidence) :
    review check_ae52862f7280_12 e = .unmet ↔ gap check_ae52862f7280_12 e :=
  gap_iff check_ae52862f7280_12 e
example : tests check_ae52862f7280_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第三条（节选）　电力发展应当坚持统筹规划、安全高效、清洁低碳、适度超前的原则，
并列原则核对
-/
def check_b06286f3bb1d_3 : Rule := ⟨.principles, "电力发展", "坚持", "统筹规划", ["安全高效", "清洁低碳", "适度超前"]⟩
theorem rule_b06286f3bb1d_3 (e : Evidence) :
    review check_b06286f3bb1d_3 e = .unmet ↔ gap check_b06286f3bb1d_3 e :=
  gap_iff check_b06286f3bb1d_3 e
example : tests check_b06286f3bb1d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第四十七条（节选）　供电企业、用户应当遵守电力安全管理规定，
规定要求核对
-/
def check_b06286f3bb1d_47 : Rule := ⟨.provisions, "供电企业、用户", "遵守", "电力安全管理规定", []⟩
theorem rule_b06286f3bb1d_47 (e : Evidence) :
    review check_b06286f3bb1d_47 e = .unmet ↔ gap check_b06286f3bb1d_47 e :=
  gap_iff check_b06286f3bb1d_47 e
example : tests check_b06286f3bb1d_47 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第八条（节选）　矿山设计必须符合国家有关矿山安全的法律、法规和矿山安全规程、行业技术规范。
标准规范核对
-/
def check_f641ea2e23fc_8 : Rule := ⟨.technical, "矿山设计", "符合", "国家有关矿山安全的法律、法规和矿山安全规程、行业技术规范", []⟩
theorem rule_f641ea2e23fc_8 (e : Evidence) :
    review check_f641ea2e23fc_8 e = .unmet ↔ gap check_f641ea2e23fc_8 e :=
  gap_iff check_f641ea2e23fc_8 e
example : tests check_f641ea2e23fc_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d583fe659d0
原文节选
第十六条（节选）　县级以上红十字会开展募捐活动，应当符合有关法律法规的规定。
规定要求核对
-/
def check_91d7f8d04b25_16 : Rule := ⟨.provisions, "县级以上红十字会开展募捐活动，", "符合", "有关法律法规的规定", []⟩
theorem rule_91d7f8d04b25_16 (e : Evidence) :
    review check_91d7f8d04b25_16 e = .unmet ↔ gap check_91d7f8d04b25_16 e :=
  gap_iff check_91d7f8d04b25_16 e
example : tests check_91d7f8d04b25_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文节选
第六条（节选）　航道、水利、市政、渔业、旅游、气象等工程具备联合建设条件的，应当遵循综合利用和保护水资源、保护生态环境的原则，
并列原则核对
-/
def check_b3248b2e4633_6 : Rule := ⟨.principles, "航道、水利、市政、渔业、旅游、气象等工程具备联合建设条件的，", "遵循", "综合利用和保护水资源", ["保护生态环境"]⟩
theorem rule_b3248b2e4633_6 (e : Evidence) :
    review check_b3248b2e4633_6 e = .unmet ↔ gap check_b3248b2e4633_6 e :=
  gap_iff check_b3248b2e4633_6 e
example : tests check_b3248b2e4633_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文节选
第九条（节选）　新建航道以及为改善航道通航条件而进行的航道工程建设应当符合航道规划，
规划方案核对
-/
def check_b3248b2e4633_9 : Rule := ⟨.planning, "新建航道以及为改善航道通航条件而进行的航道工程建设", "符合", "航道规划", []⟩
theorem rule_b3248b2e4633_9 (e : Evidence) :
    review check_b3248b2e4633_9 e = .unmet ↔ gap check_b3248b2e4633_9 e :=
  gap_iff check_b3248b2e4633_9 e
example : tests check_b3248b2e4633_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第十九条（节选）　教练车应当符合安全技术标准，
标准规范核对
-/
def check_aef7a980b8d3_19 : Rule := ⟨.technical, "教练车", "符合", "安全技术标准", []⟩
theorem rule_aef7a980b8d3_19 (e : Evidence) :
    review check_aef7a980b8d3_19 e = .unmet ↔ gap check_aef7a980b8d3_19 e :=
  gap_iff check_aef7a980b8d3_19 e
example : tests check_aef7a980b8d3_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第二十三条（节选）　行洪堤、江心洲圈堤和外滩圩堤的堤顶高程应当符合防洪规划和行洪要求，
规定要求核对
-/
def check_e15fc4cfeab0_23 : Rule := ⟨.provisions, "行洪堤、江心洲圈堤和外滩圩堤的堤顶高程", "符合", "防洪规划和行洪要求", []⟩
theorem rule_e15fc4cfeab0_23 (e : Evidence) :
    review check_e15fc4cfeab0_23 e = .unmet ↔ gap check_e15fc4cfeab0_23 e :=
  gap_iff check_e15fc4cfeab0_23 e
example : tests check_e15fc4cfeab0_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第九条（节选）　编制市政设施专项规划应当遵循城乡统筹、合理布局的原则，
并列原则核对
-/
def check_e721475e534e_9 : Rule := ⟨.principles, "编制市政设施专项规划", "遵循", "城乡统筹", ["合理布局"]⟩
theorem rule_e721475e534e_9 (e : Evidence) :
    review check_e721475e534e_9 e = .unmet ↔ gap check_e721475e534e_9 e :=
  gap_iff check_e721475e534e_9 e
example : tests check_e721475e534e_9 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第十二条（节选）　市政设施的规划、勘察、设计、施工、监理、检测监测，应当遵守国家和省制定的有关技术标准、技术规范。
标准规范核对
-/
def check_e721475e534e_12 : Rule := ⟨.technical, "市政设施的规划、勘察、设计、施工、监理、检测监测，", "遵守", "国家和省制定的有关技术标准、技术规范", []⟩
theorem rule_e721475e534e_12 (e : Evidence) :
    review check_e721475e534e_12 e = .unmet ↔ gap check_e721475e534e_12 e :=
  gap_iff check_e721475e534e_12 e
example : tests check_e721475e534e_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第三条（节选）　广播电视节目的采编、制作、播放以及信息网络传播视听节目服务应当遵守法律、法规和社会主义道德规范，
规定要求核对
-/
def check_a6fb4b4326b4_3 : Rule := ⟨.provisions, "广播电视节目的采编、制作、播放以及信息网络传播视听节目服务", "遵守", "法律、法规和社会主义道德规范", []⟩
theorem rule_a6fb4b4326b4_3 (e : Evidence) :
    review check_a6fb4b4326b4_3 e = .unmet ↔ gap check_a6fb4b4326b4_3 e :=
  gap_iff check_a6fb4b4326b4_3 e
example : tests check_a6fb4b4326b4_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第二十五条（节选）　广播电台、电视台、广播电视站以及依法设立的广播电视节目制作经营单位使用的语言文字应当符合国家通用语言文字法律、法规的规定。
规定要求核对
-/
def check_a6fb4b4326b4_25 : Rule := ⟨.provisions, "广播电台、电视台、广播电视站以及依法设立的广播电视节目制作经营单位使用的语言文字", "符合", "国家通用语言文字法律、法规的规定", []⟩
theorem rule_a6fb4b4326b4_25 (e : Evidence) :
    review check_a6fb4b4326b4_25 e = .unmet ↔ gap check_a6fb4b4326b4_25 e :=
  gap_iff check_a6fb4b4326b4_25 e
example : tests check_a6fb4b4326b4_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第三十一条（节选）　通过广播电视传输覆盖网、互联网等信息网络在公共交通工具、楼宇、机场、车站、商场、银行、医院以及户外等公共载体播放视听节目，应当符合国家有关广播电影电视节目的管理规定。
规定要求核对
-/
def check_a6fb4b4326b4_31 : Rule := ⟨.provisions, "通过广播电视传输覆盖网、互联网等信息网络在公共交通工具、楼宇、机场、车站、商场、银行、医院以及户外等公共载体播放视听节目，", "符合", "国家有关广播电影电视节目的管理规定", []⟩
theorem rule_a6fb4b4326b4_31 (e : Evidence) :
    review check_a6fb4b4326b4_31 e = .unmet ↔ gap check_a6fb4b4326b4_31 e :=
  gap_iff check_a6fb4b4326b4_31 e
example : tests check_a6fb4b4326b4_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第三十二条（节选）　广播电视工程的设计、施工和安装，应当符合国家规定的技术标准和环境质量标准，
标准规范核对
-/
def check_a6fb4b4326b4_32 : Rule := ⟨.technical, "广播电视工程的设计、施工和安装，", "符合", "国家规定的技术标准和环境质量标准", []⟩
theorem rule_a6fb4b4326b4_32 (e : Evidence) :
    review check_a6fb4b4326b4_32 e = .unmet ↔ gap check_a6fb4b4326b4_32 e :=
  gap_iff check_a6fb4b4326b4_32 e
example : tests check_a6fb4b4326b4_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第三十条（节选）　工程施工应当遵守有关生态环境保护法律、法规的规定。
规定要求核对
-/
def check_7e4076edc1b0_30 : Rule := ⟨.provisions, "工程施工", "遵守", "有关生态环境保护法律、法规的规定", []⟩
theorem rule_7e4076edc1b0_30 (e : Evidence) :
    review check_7e4076edc1b0_30 e = .unmet ↔ gap check_7e4076edc1b0_30 e :=
  gap_iff check_7e4076edc1b0_30 e
example : tests check_7e4076edc1b0_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第三十六条（节选）　建设工程的勘察、设计、施工应当遵守国家和省有关工程建设技术标准规范。
规定要求核对
-/
def check_7e4076edc1b0_36 : Rule := ⟨.provisions, "建设工程的勘察、设计、施工", "遵守", "国家和省有关工程建设技术标准规范", []⟩
theorem rule_7e4076edc1b0_36 (e : Evidence) :
    review check_7e4076edc1b0_36 e = .unmet ↔ gap check_7e4076edc1b0_36 e :=
  gap_iff check_7e4076edc1b0_36 e
example : tests check_7e4076edc1b0_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第三条（节选）　建设工程造价的编制、确定、控制和咨询服务，应当遵循合法、客观、公正、诚信的原则，
并列原则核对
-/
def check_49976b2cb930_3 : Rule := ⟨.principles, "建设工程造价的编制、确定、控制和咨询服务，", "遵循", "合法", ["客观", "公正", "诚信"]⟩
theorem rule_49976b2cb930_3 (e : Evidence) :
    review check_49976b2cb930_3 e = .unmet ↔ gap check_49976b2cb930_3 e :=
  gap_iff check_49976b2cb930_3 e
example : tests check_49976b2cb930_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0d0d0a71e03
原文节选
第二十二条（节选）　开发区的设立、升级和调整，应当遵循总量控制、合理布局的原则，
并列原则核对
-/
def check_f9a55d8ca21e_22 : Rule := ⟨.principles, "开发区的设立、升级和调整，", "遵循", "总量控制", ["合理布局"]⟩
theorem rule_f9a55d8ca21e_22 (e : Evidence) :
    review check_f9a55d8ca21e_22 e = .unmet ↔ gap check_f9a55d8ca21e_22 e :=
  gap_iff check_f9a55d8ca21e_22 e
example : tests check_f9a55d8ca21e_22 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第三条（节选）　引江济淮工程管理和保护应当遵循生态优先、绿色发展的原则，
并列原则核对
-/
def check_69948308459d_3 : Rule := ⟨.principles, "引江济淮工程管理和保护", "遵循", "生态优先", ["绿色发展"]⟩
theorem rule_69948308459d_3 (e : Evidence) :
    review check_69948308459d_3 e = .unmet ↔ gap check_69948308459d_3 e :=
  gap_iff check_69948308459d_3 e
example : tests check_69948308459d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第七条（节选）　引江济淮工程综合调度运用应当遵循调水、航运服从防汛抗旱的原则。
并列原则核对
-/
def check_69948308459d_7 : Rule := ⟨.principles, "引江济淮工程综合调度运用", "遵循", "调水", ["航运服从防汛抗旱"]⟩
theorem rule_69948308459d_7 (e : Evidence) :
    review check_69948308459d_7 e = .unmet ↔ gap check_69948308459d_7 e :=
  gap_iff check_69948308459d_7 e
example : tests check_69948308459d_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第十五条（节选）　引江济淮工程保护范围内的开发利用和后续配套工程建设，应当遵循保护优先、有序开发、合理利用的原则，
并列原则核对
-/
def check_69948308459d_15 : Rule := ⟨.principles, "引江济淮工程保护范围内的开发利用和后续配套工程建设，", "遵循", "保护优先", ["有序开发", "合理利用"]⟩
theorem rule_69948308459d_15 (e : Evidence) :
    review check_69948308459d_15 e = .unmet ↔ gap check_69948308459d_15 e :=
  gap_iff check_69948308459d_15 e
example : tests check_69948308459d_15 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省新能源汽车产业集群发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f4682982112
原文节选
第二十八条（节选）　智能网联汽车管理应当遵循依法有序、严格监管、安全可控的原则，
并列原则核对
-/
def check_935fed87757d_28 : Rule := ⟨.principles, "智能网联汽车管理", "遵循", "依法有序", ["严格监管", "安全可控"]⟩
theorem rule_935fed87757d_28 (e : Evidence) :
    review check_935fed87757d_28 e = .unmet ↔ gap check_935fed87757d_28 e :=
  gap_iff check_935fed87757d_28 e
example : tests check_935fed87757d_28 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第九条（节选）　旅游发展规划应当符合国民经济和社会发展规划、主体功能区规划，
规划方案核对
-/
def check_950f5ebbbdd9_9 : Rule := ⟨.planning, "旅游发展规划", "符合", "国民经济和社会发展规划、主体功能区规划", []⟩
theorem rule_950f5ebbbdd9_9 (e : Evidence) :
    review check_950f5ebbbdd9_9 e = .unmet ↔ gap check_950f5ebbbdd9_9 e :=
  gap_iff check_950f5ebbbdd9_9 e
example : tests check_950f5ebbbdd9_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第十一条（节选）　开发旅游资源、建设旅游项目，应当符合旅游发展规划。
规划方案核对
-/
def check_950f5ebbbdd9_11 : Rule := ⟨.planning, "开发旅游资源、建设旅游项目，", "符合", "旅游发展规划", []⟩
theorem rule_950f5ebbbdd9_11 (e : Evidence) :
    review check_950f5ebbbdd9_11 e = .unmet ↔ gap check_950f5ebbbdd9_11 e :=
  gap_iff check_950f5ebbbdd9_11 e
example : tests check_950f5ebbbdd9_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第四十二条（节选）　导游服务应当符合旅游合同约定的标准。
标准规范核对
-/
def check_950f5ebbbdd9_42 : Rule := ⟨.technical, "导游服务", "符合", "旅游合同约定的标准", []⟩
theorem rule_950f5ebbbdd9_42 (e : Evidence) :
    review check_950f5ebbbdd9_42 e = .unmet ↔ gap check_950f5ebbbdd9_42 e :=
  gap_iff check_950f5ebbbdd9_42 e
example : tests check_950f5ebbbdd9_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第三十五条（节选）　工业设备、科研设备、信息技术设备、医疗设备、电气化运输系统、高压电力线、机动车（船）点火装置以及其他电器装置产生的无线电波辐射，应当符合国家强制性标准和国家无线电管理规定，
规定要求核对
-/
def check_679c8df46a00_35 : Rule := ⟨.provisions, "工业设备、科研设备、信息技术设备、医疗设备、电气化运输系统、高压电力线、机动车（船）点火装置以及其他电器装置产生的无线电波辐射，", "符合", "国家强制性标准和国家无线电管理规定", []⟩
theorem rule_679c8df46a00_35 (e : Evidence) :
    review check_679c8df46a00_35 e = .unmet ↔ gap check_679c8df46a00_35 e :=
  gap_iff check_679c8df46a00_35 e
example : tests check_679c8df46a00_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第二十条（节选）　学校、幼儿园的教育教学和生活设施、卫生环境和条件，以及为未成年人提供的食品、药品、服装、教具、餐具、体育运动器材等学习、生活用品应当符合质量和安全标准。
标准规范核对
-/
def check_c64f875be52e_20 : Rule := ⟨.technical, "学校、幼儿园的教育教学和生活设施、卫生环境和条件，以及为未成年人提供的食品、药品、服装、教具、餐具、体育运动器材等学习、生活用品", "符合", "质量和安全标准", []⟩
theorem rule_c64f875be52e_20 (e : Evidence) :
    review check_c64f875be52e_20 e = .unmet ↔ gap check_c64f875be52e_20 e :=
  gap_iff check_c64f875be52e_20 e
example : tests check_c64f875be52e_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8becd8620f85
原文节选
第五条（节选）　各级机关应当执行机关运行保障制度和标准，
标准规范核对
-/
def check_2aa9dca3357f_5 : Rule := ⟨.technical, "各级机关", "执行", "机关运行保障制度和标准", []⟩
theorem rule_2aa9dca3357f_5 (e : Evidence) :
    review check_2aa9dca3357f_5 e = .unmet ↔ gap check_2aa9dca3357f_5 e :=
  gap_iff check_2aa9dca3357f_5 e
example : tests check_2aa9dca3357f_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第三十六条（节选）　施用化学农药的，应当遵守国家农药安全使用规定，
规定要求核对
-/
def check_60c97001bf12_36 : Rule := ⟨.provisions, "施用化学农药的，", "遵守", "国家农药安全使用规定", []⟩
theorem rule_60c97001bf12_36 (e : Evidence) :
    review check_60c97001bf12_36 e = .unmet ↔ gap check_60c97001bf12_36 e :=
  gap_iff check_60c97001bf12_36 e
example : tests check_60c97001bf12_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第三条（节选）　森林公园建设和管理应当坚持统筹规划、严格保护、合理开发、永续利用的原则，
并列原则核对
-/
def check_e7ee7db05ead_3 : Rule := ⟨.principles, "森林公园建设和管理", "坚持", "统筹规划", ["严格保护", "合理开发", "永续利用"]⟩
theorem rule_e7ee7db05ead_3 (e : Evidence) :
    review check_e7ee7db05ead_3 e = .unmet ↔ gap check_e7ee7db05ead_3 e :=
  gap_iff check_e7ee7db05ead_3 e
example : tests check_e7ee7db05ead_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第十八条（节选）　在森林公园内建设各项设施，应当符合森林公园总体规划，
规划方案核对
-/
def check_e7ee7db05ead_18 : Rule := ⟨.planning, "在森林公园内建设各项设施，", "符合", "森林公园总体规划", []⟩
theorem rule_e7ee7db05ead_18 (e : Evidence) :
    review check_e7ee7db05ead_18 e = .unmet ↔ gap check_e7ee7db05ead_18 e :=
  gap_iff check_e7ee7db05ead_18 e
example : tests check_e7ee7db05ead_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecece4bba0930
原文节选
第十条（节选）　气候资源监测及其资料的收集、处理、存储、传输、发布等，应当遵守国家有关技术规范和保密规定。
规定要求核对
-/
def check_5c471251fbd6_10 : Rule := ⟨.provisions, "气候资源监测及其资料的收集、处理、存储、传输、发布等，", "遵守", "国家有关技术规范和保密规定", []⟩
theorem rule_5c471251fbd6_10 (e : Evidence) :
    review check_5c471251fbd6_10 e = .unmet ↔ gap check_5c471251fbd6_10 e :=
  gap_iff check_5c471251fbd6_10 e
example : tests check_5c471251fbd6_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecece4bba0930
原文节选
第二十三条（节选）　开发利用气候资源，应当遵守国家和省制定的标准、规范和规程，
标准规范核对
-/
def check_5c471251fbd6_23 : Rule := ⟨.technical, "开发利用气候资源，", "遵守", "国家和省制定的标准、规范和规程", []⟩
theorem rule_5c471251fbd6_23 (e : Evidence) :
    review check_5c471251fbd6_23 e = .unmet ↔ gap check_5c471251fbd6_23 e :=
  gap_iff check_5c471251fbd6_23 e
example : tests check_5c471251fbd6_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文节选
第二十一条（节选）　气候资源的利用和保护，应当坚持全面规划、统筹兼顾、合理开发、综合利用、讲求效益的原则。
并列原则核对
-/
def check_76b96af48ee4_21 : Rule := ⟨.principles, "气候资源的利用和保护，", "坚持", "全面规划", ["统筹兼顾", "合理开发", "综合利用", "讲求效益"]⟩
theorem rule_76b96af48ee4_21 (e : Evidence) :
    review check_76b96af48ee4_21 e = .unmet ↔ gap check_76b96af48ee4_21 e :=
  gap_iff check_76b96af48ee4_21 e
example : tests check_76b96af48ee4_21 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文节选
第二十五条（节选）　根据用户特定需要提供的专业、专项气象服务应当遵循自愿、协商的原则，
并列原则核对
-/
def check_76b96af48ee4_25 : Rule := ⟨.principles, "根据用户特定需要提供的专业、专项气象服务", "遵循", "自愿", ["协商"]⟩
theorem rule_76b96af48ee4_25 (e : Evidence) :
    review check_76b96af48ee4_25 e = .unmet ↔ gap check_76b96af48ee4_25 e :=
  gap_iff check_76b96af48ee4_25 e
example : tests check_76b96af48ee4_25 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第十条（节选）　水上水下工程设施应当符合国家规定的通航标准和技术要求。
标准规范核对
-/
def check_43af8a84b3e8_10 : Rule := ⟨.technical, "水上水下工程设施", "符合", "国家规定的通航标准和技术要求", []⟩
theorem rule_43af8a84b3e8_10 (e : Evidence) :
    review check_43af8a84b3e8_10 e = .unmet ↔ gap check_43af8a84b3e8_10 e :=
  gap_iff check_43af8a84b3e8_10 e
example : tests check_43af8a84b3e8_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第十二条（节选）　利用船舶、浮动设施从事水上餐饮、娱乐等经营活动，应当符合所在地人民政府的统一规划，
规划方案核对
-/
def check_43af8a84b3e8_12 : Rule := ⟨.planning, "利用船舶、浮动设施从事水上餐饮、娱乐等经营活动，", "符合", "所在地人民政府的统一规划", []⟩
theorem rule_43af8a84b3e8_12 (e : Evidence) :
    review check_43af8a84b3e8_12 e = .unmet ↔ gap check_43af8a84b3e8_12 e :=
  gap_iff check_43af8a84b3e8_12 e
example : tests check_43af8a84b3e8_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文节选
第十四条（节选）　水文监测所使用的专用技术装备应当符合国家规定的技术要求；
标准规范核对
-/
def check_bca1ff00ceb9_14 : Rule := ⟨.technical, "水文监测所使用的专用技术装备", "符合", "国家规定的技术要求", []⟩
theorem rule_bca1ff00ceb9_14 (e : Evidence) :
    review check_bca1ff00ceb9_14 e = .unmet ↔ gap check_bca1ff00ceb9_14 e :=
  gap_iff check_bca1ff00ceb9_14 e
example : tests check_bca1ff00ceb9_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文节选
第三条（节选）　水路运输业的发展应当遵循市场主导、政府引导、统筹协调、节能环保的原则，
并列原则核对
-/
def check_ecdabc431c35_3 : Rule := ⟨.principles, "水路运输业的发展", "遵循", "市场主导", ["政府引导", "统筹协调", "节能环保"]⟩
theorem rule_ecdabc431c35_3 (e : Evidence) :
    review check_ecdabc431c35_3 e = .unmet ↔ gap check_ecdabc431c35_3 e :=
  gap_iff check_ecdabc431c35_3 e
example : tests check_ecdabc431c35_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文节选
第七条（节选）　设区的市水路运输发展规划应当符合省水路运输发展规划。
规划方案核对
-/
def check_ecdabc431c35_7 : Rule := ⟨.planning, "设区的市水路运输发展规划", "符合", "省水路运输发展规划", []⟩
theorem rule_ecdabc431c35_7 (e : Evidence) :
    review check_ecdabc431c35_7 e = .unmet ↔ gap check_ecdabc431c35_7 e :=
  gap_iff check_ecdabc431c35_7 e
example : tests check_ecdabc431c35_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文节选
第三十三条（节选）　水路货物运输经营者运输危险货物的，应当遵守法律、法规以及国务院交通运输主管部门关于危险货物运输的规定，
规定要求核对
-/
def check_ecdabc431c35_33 : Rule := ⟨.provisions, "水路货物运输经营者运输危险货物的，", "遵守", "法律、法规以及国务院交通运输主管部门关于危险货物运输的规定", []⟩
theorem rule_ecdabc431c35_33 (e : Evidence) :
    review check_ecdabc431c35_33 e = .unmet ↔ gap check_ecdabc431c35_33 e :=
  gap_iff check_ecdabc431c35_33 e
example : tests check_ecdabc431c35_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文节选
第十五条（节选）　城乡建设领域的工程测量活动，与房屋产权、权籍相关的房屋面积的测量，应当执行由国务院住房和城乡建设部门、国务院自然资源部门组织编制的测量技术规范。
标准规范核对
-/
def check_90df118e1e40_15 : Rule := ⟨.technical, "城乡建设领域的工程测量活动，与房屋产权、权籍相关的房屋面积的测量，", "执行", "由国务院住房和城乡建设部门、国务院自然资源部门组织编制的测量技术规范", []⟩
theorem rule_90df118e1e40_15 (e : Evidence) :
    review check_90df118e1e40_15 e = .unmet ↔ gap check_90df118e1e40_15 e :=
  gap_iff check_90df118e1e40_15 e
example : tests check_90df118e1e40_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文节选
第二十九条（节选）　采集、存储、处理、传输和应用地理信息，应当遵守国家保密法律、法规和有关规定，
规定要求核对
-/
def check_90df118e1e40_29 : Rule := ⟨.provisions, "采集、存储、处理、传输和应用地理信息，", "遵守", "国家保密法律、法规和有关规定", []⟩
theorem rule_90df118e1e40_29 (e : Evidence) :
    review check_90df118e1e40_29 e = .unmet ↔ gap check_90df118e1e40_29 e :=
  gap_iff check_90df118e1e40_29 e
example : tests check_90df118e1e40_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第三十七条（节选）　工棚、宿舍等临时建筑的设置应当符合消防安全规定。
规定要求核对
-/
def check_797aea3f5e44_37 : Rule := ⟨.provisions, "工棚、宿舍等临时建筑的设置", "符合", "消防安全规定", []⟩
theorem rule_797aea3f5e44_37 (e : Evidence) :
    review check_797aea3f5e44_37 e = .unmet ↔ gap check_797aea3f5e44_37 e :=
  gap_iff check_797aea3f5e44_37 e
example : tests check_797aea3f5e44_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第二十一条（节选）　在淮河水域航行的船舶，应当遵守国家和省有关内河的船舶污染物排放标准，
标准规范核对
-/
def check_4cf22a455649_21 : Rule := ⟨.technical, "在淮河水域航行的船舶，", "遵守", "国家和省有关内河的船舶污染物排放标准", []⟩
theorem rule_4cf22a455649_21 (e : Evidence) :
    review check_4cf22a455649_21 e = .unmet ↔ gap check_4cf22a455649_21 e :=
  gap_iff check_4cf22a455649_21 e
example : tests check_4cf22a455649_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第三条（节选）　湖泊的管理和保护应当遵循统筹规划、保护优先、科学利用、综合治理的原则。
并列原则核对
-/
def check_859254ef0180_3 : Rule := ⟨.principles, "湖泊的管理和保护", "遵循", "统筹规划", ["保护优先", "科学利用", "综合治理"]⟩
theorem rule_859254ef0180_3 (e : Evidence) :
    review check_859254ef0180_3 e = .unmet ↔ gap check_859254ef0180_3 e :=
  gap_iff check_859254ef0180_3 e
example : tests check_859254ef0180_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第二十九条（节选）　利用湖泊资源应当符合湖泊保护规划，
规划方案核对
-/
def check_859254ef0180_29 : Rule := ⟨.planning, "利用湖泊资源", "符合", "湖泊保护规划", []⟩
theorem rule_859254ef0180_29 (e : Evidence) :
    review check_859254ef0180_29 e = .unmet ↔ gap check_859254ef0180_29 e :=
  gap_iff check_859254ef0180_29 e
example : tests check_859254ef0180_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第三十一条（节选）　在湖泊管理范围内建设桥梁、码头和其他跨湖、临湖建筑物、构筑物，铺设跨湖管道、电缆等，应当符合国家规定的防洪标准和其他有关的技术要求。
标准规范核对
-/
def check_859254ef0180_31 : Rule := ⟨.technical, "在湖泊管理范围内建设桥梁、码头和其他跨湖、临湖建筑物、构筑物，铺设跨湖管道、电缆等，", "符合", "国家规定的防洪标准和其他有关的技术要求", []⟩
theorem rule_859254ef0180_31 (e : Evidence) :
    review check_859254ef0180_31 e = .unmet ↔ gap check_859254ef0180_31 e :=
  gap_iff check_859254ef0180_31 e
example : tests check_859254ef0180_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第三十五条（节选）　在湖泊管理范围内从事旅游、体育、餐饮、娱乐活动的，应当符合湖泊保护规划，
规划方案核对
-/
def check_859254ef0180_35 : Rule := ⟨.planning, "在湖泊管理范围内从事旅游、体育、餐饮、娱乐活动的，", "符合", "湖泊保护规划", []⟩
theorem rule_859254ef0180_35 (e : Evidence) :
    review check_859254ef0180_35 e = .unmet ↔ gap check_859254ef0180_35 e :=
  gap_iff check_859254ef0180_35 e
example : tests check_859254ef0180_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第十二条（节选）　学校、托幼机构向师生提供的膳食、饮用水、餐饮用具以及卫生设施应当符合国家安全卫生标准。
标准规范核对
-/
def check_e5f7a5454c9e_12 : Rule := ⟨.technical, "学校、托幼机构向师生提供的膳食、饮用水、餐饮用具以及卫生设施", "符合", "国家安全卫生标准", []⟩
theorem rule_e5f7a5454c9e_12 (e : Evidence) :
    review check_e5f7a5454c9e_12 e = .unmet ↔ gap check_e5f7a5454c9e_12 e :=
  gap_iff check_e5f7a5454c9e_12 e
example : tests check_e5f7a5454c9e_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第十五条（节选）　景区、景点内的单位、个人和游客应当遵守景区、景点卫生管理制度。
规定要求核对
-/
def check_e5f7a5454c9e_15 : Rule := ⟨.provisions, "景区、景点内的单位、个人和游客", "遵守", "景区、景点卫生管理制度", []⟩
theorem rule_e5f7a5454c9e_15 (e : Evidence) :
    review check_e5f7a5454c9e_15 e = .unmet ↔ gap check_e5f7a5454c9e_15 e :=
  gap_iff check_e5f7a5454c9e_15 e
example : tests check_e5f7a5454c9e_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第四十七条（节选）　广播电视、移动通信基站等无线电台（站）的设置、使用，应当符合国家和省规定的电磁辐射环境标准。
标准规范核对
-/
def check_9818ce7a0287_47 : Rule := ⟨.technical, "广播电视、移动通信基站等无线电台（站）的设置、使用，", "符合", "国家和省规定的电磁辐射环境标准", []⟩
theorem rule_9818ce7a0287_47 (e : Evidence) :
    review check_9818ce7a0287_47 e = .unmet ↔ gap check_9818ce7a0287_47 e :=
  gap_iff check_9818ce7a0287_47 e
example : tests check_9818ce7a0287_47 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第二十条（节选）　生活垃圾收集容器及其标志、标识的设置应当符合国家有关规定，
规定要求核对
-/
def check_10eb88f5813f_20 : Rule := ⟨.provisions, "生活垃圾收集容器及其标志、标识的设置", "符合", "国家有关规定", []⟩
theorem rule_10eb88f5813f_20 (e : Evidence) :
    review check_10eb88f5813f_20 e = .unmet ↔ gap check_10eb88f5813f_20 e :=
  gap_iff check_10eb88f5813f_20 e
example : tests check_10eb88f5813f_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第三条（节选）　电动自行车管理应当遵循依法规范、保障安全、方便群众、源头管理、协同共治的原则。
并列原则核对
-/
def check_8b0b2a698710_3 : Rule := ⟨.principles, "电动自行车管理", "遵循", "依法规范", ["保障安全", "方便群众", "源头管理", "协同共治"]⟩
theorem rule_8b0b2a698710_3 (e : Evidence) :
    review check_8b0b2a698710_3 e = .unmet ↔ gap check_8b0b2a698710_3 e :=
  gap_iff check_8b0b2a698710_3 e
example : tests check_8b0b2a698710_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第八条（节选）　在本省生产、销售的电动自行车，设计最高时速、整车质量、外形尺寸、制动性能、防火阻燃性能等应当符合强制性国家标准。
标准规范核对
-/
def check_8b0b2a698710_8 : Rule := ⟨.technical, "在本省生产、销售的电动自行车，设计最高时速、整车质量、外形尺寸、制动性能、防火阻燃性能等", "符合", "强制性国家标准", []⟩
theorem rule_8b0b2a698710_8 (e : Evidence) :
    review check_8b0b2a698710_8 e = .unmet ↔ gap check_8b0b2a698710_8 e :=
  gap_iff check_8b0b2a698710_8 e
example : tests check_8b0b2a698710_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第二十九条（节选）　电动自行车集中停放场所和充电设施应当符合消防安全技术标准。
标准规范核对
-/
def check_8b0b2a698710_29 : Rule := ⟨.technical, "电动自行车集中停放场所和充电设施", "符合", "消防安全技术标准", []⟩
theorem rule_8b0b2a698710_29 (e : Evidence) :
    review check_8b0b2a698710_29 e = .unmet ↔ gap check_8b0b2a698710_29 e :=
  gap_iff check_8b0b2a698710_29 e
example : tests check_8b0b2a698710_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文节选
第九条（节选）　兽药、饲料和饲料添加剂等投入品的使用应当符合《兽药管理条例》、《饲料和饲料添加剂管理条例》等规定。
规定要求核对
-/
def check_5bf7acbd44e9_9 : Rule := ⟨.provisions, "兽药、饲料和饲料添加剂等投入品的使用", "符合", "《兽药管理条例》、《饲料和饲料添加剂管理条例》等规定", []⟩
theorem rule_5bf7acbd44e9_9 (e : Evidence) :
    review check_5bf7acbd44e9_9 e = .unmet ↔ gap check_5bf7acbd44e9_9 e :=
  gap_iff check_5bf7acbd44e9_9 e
example : tests check_5bf7acbd44e9_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第二十二条（节选）　不可移动红色资源的修缮、修复，应当遵循尊重原貌、最小干预的原则，
并列原则核对
-/
def check_e62c607305a7_22 : Rule := ⟨.principles, "不可移动红色资源的修缮、修复，", "遵循", "尊重原貌", ["最小干预"]⟩
theorem rule_e62c607305a7_22 (e : Evidence) :
    review check_e62c607305a7_22 e = .unmet ↔ gap check_e62c607305a7_22 e :=
  gap_iff check_e62c607305a7_22 e
example : tests check_e62c607305a7_22 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文节选
第三十条（节选）　全装修使用的材料和产品，应当符合保障人体健康和人身、财产安全的标准。
标准规范核对
-/
def check_f0a440e9a47d_30 : Rule := ⟨.technical, "全装修使用的材料和产品，", "符合", "保障人体健康和人身、财产安全的标准", []⟩
theorem rule_f0a440e9a47d_30 (e : Evidence) :
    review check_f0a440e9a47d_30 e = .unmet ↔ gap check_f0a440e9a47d_30 e :=
  gap_iff check_f0a440e9a47d_30 e
example : tests check_f0a440e9a47d_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文节选
第四条（节选）　自然保护区的建设和管理应当坚持严格保护、统一规划、科学利用、绿色发展的原则，
并列原则核对
-/
def check_49216ee8e179_4 : Rule := ⟨.principles, "自然保护区的建设和管理", "坚持", "严格保护", ["统一规划", "科学利用", "绿色发展"]⟩
theorem rule_49216ee8e179_4 (e : Evidence) :
    review check_49216ee8e179_4 e = .unmet ↔ gap check_49216ee8e179_4 e :=
  gap_iff check_49216ee8e179_4 e
example : tests check_49216ee8e179_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第二十六条（节选）　新建、改建、扩建建筑工程，其建设、设计、审图、施工、监理等单位应当执行国家建筑节能标准，
标准规范核对
-/
def check_2b082d3eb167_26 : Rule := ⟨.technical, "新建、改建、扩建建筑工程，其建设、设计、审图、施工、监理等单位", "执行", "国家建筑节能标准", []⟩
theorem rule_2b082d3eb167_26 (e : Evidence) :
    review check_2b082d3eb167_26 e = .unmet ↔ gap check_2b082d3eb167_26 e :=
  gap_iff check_2b082d3eb167_26 e
example : tests check_2b082d3eb167_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第二十九条（节选）　机动车辆、船舶应当符合国家能耗标准。
标准规范核对
-/
def check_2b082d3eb167_29 : Rule := ⟨.technical, "机动车辆、船舶", "符合", "国家能耗标准", []⟩
theorem rule_2b082d3eb167_29 (e : Evidence) :
    review check_2b082d3eb167_29 e = .unmet ↔ gap check_2b082d3eb167_29 e :=
  gap_iff check_2b082d3eb167_29 e
example : tests check_2b082d3eb167_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文节选
第三条（节选）　实施财政监督，应当遵循合法、客观、公开、公正的原则。
并列原则核对
-/
def check_76ddd516d4d6_3 : Rule := ⟨.principles, "实施财政监督，", "遵循", "合法", ["客观", "公开", "公正"]⟩
theorem rule_76ddd516d4d6_3 (e : Evidence) :
    review check_76ddd516d4d6_3 e = .unmet ↔ gap check_76ddd516d4d6_3 e :=
  gap_iff check_76ddd516d4d6_3 e
example : tests check_76ddd516d4d6_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第十七条（节选）　乡村班线客运实行公交化运行的，道路、站点、车辆和行驶等应当符合安全保障的要求。
规定要求核对
-/
def check_36842c2a0965_17 : Rule := ⟨.provisions, "乡村班线客运实行公交化运行的，道路、站点、车辆和行驶等", "符合", "安全保障的要求", []⟩
theorem rule_36842c2a0965_17 (e : Evidence) :
    review check_36842c2a0965_17 e = .unmet ↔ gap check_36842c2a0965_17 e :=
  gap_iff check_36842c2a0965_17 e
example : tests check_36842c2a0965_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第二十六条（节选）　快递企业提供快递服务，应当符合快递服务国家标准，
标准规范核对
-/
def check_38ca8aab94c8_26 : Rule := ⟨.technical, "快递企业提供快递服务，", "符合", "快递服务国家标准", []⟩
theorem rule_38ca8aab94c8_26 (e : Evidence) :
    review check_38ca8aab94c8_26 e = .unmet ↔ gap check_38ca8aab94c8_26 e :=
  gap_iff check_38ca8aab94c8_26 e
example : tests check_38ca8aab94c8_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第三十一条（节选）　快递企业服务专用车辆应当符合国家和本省的规定，
规定要求核对
-/
def check_38ca8aab94c8_31 : Rule := ⟨.provisions, "快递企业服务专用车辆", "符合", "国家和本省的规定", []⟩
theorem rule_38ca8aab94c8_31 (e : Evidence) :
    review check_38ca8aab94c8_31 e = .unmet ↔ gap check_38ca8aab94c8_31 e :=
  gap_iff check_38ca8aab94c8_31 e
example : tests check_38ca8aab94c8_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第十三条（节选）　铁路建设工程的建设、勘察、设计、施工、监理、检测等单位，应当遵守法律、法规、规章关于建设工程质量和安全管理的规定，
规定要求核对
-/
def check_312269b9ddcc_13 : Rule := ⟨.provisions, "铁路建设工程的建设、勘察、设计、施工、监理、检测等单位，", "遵守", "法律、法规、规章关于建设工程质量和安全管理的规定", []⟩
theorem rule_312269b9ddcc_13 (e : Evidence) :
    review check_312269b9ddcc_13 e = .unmet ↔ gap check_312269b9ddcc_13 e :=
  gap_iff check_312269b9ddcc_13 e
example : tests check_312269b9ddcc_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第十七条（节选）　铁路客运车站的规划应当符合国土空间规划，
规划方案核对
-/
def check_312269b9ddcc_17 : Rule := ⟨.planning, "铁路客运车站的规划", "符合", "国土空间规划", []⟩
theorem rule_312269b9ddcc_17 (e : Evidence) :
    review check_312269b9ddcc_17 e = .unmet ↔ gap check_312269b9ddcc_17 e :=
  gap_iff check_312269b9ddcc_17 e
example : tests check_312269b9ddcc_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第三十三条（节选）　尾气排放应当符合国家大气污染物排放控制要求。
规定要求核对
-/
def check_a0207cd7bf41_33 : Rule := ⟨.provisions, "尾气排放", "符合", "国家大气污染物排放控制要求", []⟩
theorem rule_a0207cd7bf41_33 (e : Evidence) :
    review check_a0207cd7bf41_33 e = .unmet ↔ gap check_a0207cd7bf41_33 e :=
  gap_iff check_a0207cd7bf41_33 e
example : tests check_a0207cd7bf41_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文节选
第十条（节选）　新建、扩建、改建建设工程，应当遵循国家有关测震、电磁、形变、流体等地震观测环境保护的标准，
标准规范核对
-/
def check_ef08af2fbc0a_10 : Rule := ⟨.technical, "新建、扩建、改建建设工程，", "遵循", "国家有关测震、电磁、形变、流体等地震观测环境保护的标准", []⟩
theorem rule_ef08af2fbc0a_10 (e : Evidence) :
    review check_ef08af2fbc0a_10 e = .unmet ↔ gap check_ef08af2fbc0a_10 e :=
  gap_iff check_ef08af2fbc0a_10 e
example : tests check_ef08af2fbc0a_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第四条（节选）　订立集体合同应当遵循合法、公平、诚信的原则，
并列原则核对
-/
def check_cd8f31594cfb_4 : Rule := ⟨.principles, "订立集体合同", "遵循", "合法", ["公平", "诚信"]⟩
theorem rule_cd8f31594cfb_4 (e : Evidence) :
    review check_cd8f31594cfb_4 e = .unmet ↔ gap check_cd8f31594cfb_4 e :=
  gap_iff check_cd8f31594cfb_4 e
example : tests check_cd8f31594cfb_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文节选
第三条（节选）　非煤矿山生产建设应当遵循统一规划、科学开采、安全生产、综合利用和保护环境的原则。
并列原则核对
-/
def check_9a6a6185dab3_3 : Rule := ⟨.principles, "非煤矿山生产建设", "遵循", "统一规划", ["科学开采", "安全生产", "综合利用和保护环境"]⟩
theorem rule_9a6a6185dab3_3 (e : Evidence) :
    review check_9a6a6185dab3_3 e = .unmet ↔ gap check_9a6a6185dab3_3 e :=
  gap_iff check_9a6a6185dab3_3 e
example : tests check_9a6a6185dab3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第四条（节选）　非税收入管理应当遵循依法、规范、公开、高效和便民的原则。
并列原则核对
-/
def check_375558b297a5_4 : Rule := ⟨.principles, "非税收入管理", "遵循", "依法", ["规范", "公开", "高效和便民"]⟩
theorem rule_375558b297a5_4 (e : Evidence) :
    review check_375558b297a5_4 e = .unmet ↔ gap check_375558b297a5_4 e :=
  gap_iff check_375558b297a5_4 e
example : tests check_375558b297a5_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第十七条（节选）　减征、免征、缓征非税收入应当符合法律、法规、规章以及国务院、省人民政府及其财政、价格部门的规定，
规定要求核对
-/
def check_375558b297a5_17 : Rule := ⟨.provisions, "减征、免征、缓征非税收入", "符合", "法律、法规、规章以及国务院、省人民政府及其财政、价格部门的规定", []⟩
theorem rule_375558b297a5_17 (e : Evidence) :
    review check_375558b297a5_17 e = .unmet ↔ gap check_375558b297a5_17 e :=
  gap_iff check_375558b297a5_17 e
example : tests check_375558b297a5_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第二十二条（节选）　餐饮服务提供者直接向消费者配送食品的，分装、贮存、运输食品的容器、用具等应当符合食品安全要求。
规定要求核对
-/
def check_fc44524b33ec_22 : Rule := ⟨.provisions, "餐饮服务提供者直接向消费者配送食品的，分装、贮存、运输食品的容器、用具等", "符合", "食品安全要求", []⟩
theorem rule_fc44524b33ec_22 (e : Evidence) :
    review check_fc44524b33ec_22 e = .unmet ↔ gap check_fc44524b33ec_22 e :=
  gap_iff check_fc44524b33ec_22 e
example : tests check_fc44524b33ec_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第四十八条（节选）　在巢湖流域湿地保护范围内从事生产经营活动的，应当符合湿地保护规划，
规划方案核对
-/
def check_f2a9deaf6849_48 : Rule := ⟨.planning, "在巢湖流域湿地保护范围内从事生产经营活动的，", "符合", "湿地保护规划", []⟩
theorem rule_f2a9deaf6849_48 (e : Evidence) :
    review check_f2a9deaf6849_48 e = .unmet ↔ gap check_f2a9deaf6849_48 e :=
  gap_iff check_f2a9deaf6849_48 e
example : tests check_f2a9deaf6849_48 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第十八条（节选）　保护地带内的风景名胜资源的开发、利用，必须符合《黄山风景名胜区总体规划》的要求，
规定要求核对
-/
def check_f60178427837_18 : Rule := ⟨.provisions, "保护地带内的风景名胜资源的开发、利用，", "符合", "《黄山风景名胜区总体规划》的要求", []⟩
theorem rule_f60178427837_18 (e : Evidence) :
    review check_f60178427837_18 e = .unmet ↔ gap check_f60178427837_18 e :=
  gap_iff check_f60178427837_18 e
example : tests check_f60178427837_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
