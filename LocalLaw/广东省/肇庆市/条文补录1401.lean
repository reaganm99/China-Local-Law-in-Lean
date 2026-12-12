import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第八条（节选）　村庄规划建设应当遵循规划先行、先批后建、因地制宜、生态环保、集约节约的原则，
并列原则核对
-/
def check_2049b3595901_8 : Rule := ⟨.principles, "村庄规划建设", "遵循", "规划先行", ["先批后建", "因地制宜", "生态环保", "集约节约"]⟩
theorem rule_2049b3595901_8 (e : Evidence) :
    review check_2049b3595901_8 e = .unmet ↔ gap check_2049b3595901_8 e :=
  gap_iff check_2049b3595901_8 e
example : tests check_2049b3595901_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第三十七条（节选）　传统村落和历史建筑的保护应当遵循科学规划、保护优先、合理利用的原则，
并列原则核对
-/
def check_2049b3595901_37 : Rule := ⟨.principles, "传统村落和历史建筑的保护", "遵循", "科学规划", ["保护优先", "合理利用"]⟩
theorem rule_2049b3595901_37 (e : Evidence) :
    review check_2049b3595901_37 e = .unmet ↔ gap check_2049b3595901_37 e :=
  gap_iff check_2049b3595901_37 e
example : tests check_2049b3595901_37 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《肇庆市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd839b292543f
原文节选
第十八条（节选）　历史文化名城、名镇、名村、历史文化街区、传统村落的保护利用，应当坚持保护优先、有效传承、合理利用的原则，
并列原则核对
-/
def check_89a2459f3a48_18 : Rule := ⟨.principles, "历史文化名城、名镇、名村、历史文化街区、传统村落的保护利用，", "坚持", "保护优先", ["有效传承", "合理利用"]⟩
theorem rule_89a2459f3a48_18 (e : Evidence) :
    review check_89a2459f3a48_18 e = .unmet ↔ gap check_89a2459f3a48_18 e :=
  gap_iff check_89a2459f3a48_18 e
example : tests check_89a2459f3a48_18 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第十六条（节选）　城市建（构）筑物、道路、园林绿化、公共设施、广告标识、照明、公共场所、城市水域、居住区等的容貌建设与管理，应当符合城市容貌标准。
标准规范核对
-/
def check_6d9a4a2ff15a_16 : Rule := ⟨.technical, "城市建（构）筑物、道路、园林绿化、公共设施、广告标识、照明、公共场所、城市水域、居住区等的容貌建设与管理，", "符合", "城市容貌标准", []⟩
theorem rule_6d9a4a2ff15a_16 (e : Evidence) :
    review check_6d9a4a2ff15a_16 e = .unmet ↔ gap check_6d9a4a2ff15a_16 e :=
  gap_iff check_6d9a4a2ff15a_16 e
example : tests check_6d9a4a2ff15a_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第三十一条（节选）　城市道路及其他公共场所的清扫保洁，生活垃圾、粪便的收集、运输和处理等，应当符合作业规范和环境卫生标准。
标准规范核对
-/
def check_6d9a4a2ff15a_31 : Rule := ⟨.technical, "城市道路及其他公共场所的清扫保洁，生活垃圾、粪便的收集、运输和处理等，", "符合", "作业规范和环境卫生标准", []⟩
theorem rule_6d9a4a2ff15a_31 (e : Evidence) :
    review check_6d9a4a2ff15a_31 e = .unmet ↔ gap check_6d9a4a2ff15a_31 e :=
  gap_iff check_6d9a4a2ff15a_31 e
example : tests check_6d9a4a2ff15a_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《肇庆市星湖风景名胜区七星岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6
原文节选
第三条（节选）　七星岩景区的保护和利用应当遵循科学规划、统一管理、严格保护、永续利用的原则。
并列原则核对
-/
def check_ee056cda4e03_3 : Rule := ⟨.principles, "七星岩景区的保护和利用", "遵循", "科学规划", ["统一管理", "严格保护", "永续利用"]⟩
theorem rule_ee056cda4e03_3 (e : Evidence) :
    review check_ee056cda4e03_3 e = .unmet ↔ gap check_ee056cda4e03_3 e :=
  gap_iff check_ee056cda4e03_3 e
example : tests check_ee056cda4e03_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《肇庆市星湖风景名胜区七星岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6
原文节选
第十条（节选）　七星岩景区详细规划应当符合星湖风景名胜区总体规划。
规划方案核对
-/
def check_ee056cda4e03_10 : Rule := ⟨.planning, "七星岩景区详细规划", "符合", "星湖风景名胜区总体规划", []⟩
theorem rule_ee056cda4e03_10 (e : Evidence) :
    review check_ee056cda4e03_10 e = .unmet ↔ gap check_ee056cda4e03_10 e :=
  gap_iff check_ee056cda4e03_10 e
example : tests check_ee056cda4e03_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《肇庆市星湖风景名胜区七星岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6
原文节选
第十一条（节选）　编制星湖风景名胜区总体规划和七星岩景区详细规划，应当坚持保护优先、开发服从保护的原则，
并列原则核对
-/
def check_ee056cda4e03_11 : Rule := ⟨.principles, "编制星湖风景名胜区总体规划和七星岩景区详细规划，", "坚持", "保护优先", ["开发服从保护"]⟩
theorem rule_ee056cda4e03_11 (e : Evidence) :
    review check_ee056cda4e03_11 e = .unmet ↔ gap check_ee056cda4e03_11 e :=
  gap_iff check_ee056cda4e03_11 e
example : tests check_ee056cda4e03_11 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《肇庆市星湖风景名胜区七星岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6
原文节选
第十三条（节选）　在外围保护地带建设的项目，应当符合星湖风景名胜区总体规划，
规划方案核对
-/
def check_ee056cda4e03_13 : Rule := ⟨.planning, "在外围保护地带建设的项目，", "符合", "星湖风景名胜区总体规划", []⟩
theorem rule_ee056cda4e03_13 (e : Evidence) :
    review check_ee056cda4e03_13 e = .unmet ↔ gap check_ee056cda4e03_13 e :=
  gap_iff check_ee056cda4e03_13 e
example : tests check_ee056cda4e03_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第十六条（节选）　新建、改建、扩建燃气工程项目，应当符合国土空间规划和燃气发展规划，
规划方案核对
-/
def check_bffdb70d1a41_16 : Rule := ⟨.planning, "新建、改建、扩建燃气工程项目，", "符合", "国土空间规划和燃气发展规划", []⟩
theorem rule_bffdb70d1a41_16 (e : Evidence) :
    review check_bffdb70d1a41_16 e = .unmet ↔ gap check_bffdb70d1a41_16 e :=
  gap_iff check_bffdb70d1a41_16 e
example : tests check_bffdb70d1a41_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第三十七条（节选）　在本市行政区域内销售的燃气燃烧器具应当符合国家有关标准，
标准规范核对
-/
def check_bffdb70d1a41_37 : Rule := ⟨.technical, "在本市行政区域内销售的燃气燃烧器具", "符合", "国家有关标准", []⟩
theorem rule_bffdb70d1a41_37 (e : Evidence) :
    review check_bffdb70d1a41_37 e = .unmet ↔ gap check_bffdb70d1a41_37 e :=
  gap_iff check_bffdb70d1a41_37 e
example : tests check_bffdb70d1a41_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《肇庆市端砚石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067536a04928
原文节选
第三条（节选）　端砚石资源保护工作应当遵循统一规划、严格保护、总量控制、合理开采的原则。
并列原则核对
-/
def check_a743344a668c_3 : Rule := ⟨.principles, "端砚石资源保护工作", "遵循", "统一规划", ["严格保护", "总量控制", "合理开采"]⟩
theorem rule_a743344a668c_3 (e : Evidence) :
    review check_a743344a668c_3 e = .unmet ↔ gap check_a743344a668c_3 e :=
  gap_iff check_a743344a668c_3 e
example : tests check_a743344a668c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
