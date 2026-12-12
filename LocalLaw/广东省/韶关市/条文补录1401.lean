import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第三十条（节选）　农村住房建设应当遵循有利生产、方便生活、团结互助、公平合理的原则，
并列原则核对
-/
def check_3b9c2e28eaf3_30 : Rule := ⟨.principles, "农村住房建设", "遵循", "有利生产", ["方便生活", "团结互助", "公平合理"]⟩
theorem rule_3b9c2e28eaf3_30 (e : Evidence) :
    review check_3b9c2e28eaf3_30 e = .unmet ↔ gap check_3b9c2e28eaf3_30 e :=
  gap_iff check_3b9c2e28eaf3_30 e
example : tests check_3b9c2e28eaf3_30 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《韶关市农村消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808
原文节选
第十一条（节选）　农村建设规划应当符合国家消防安全技术规范。
标准规范核对
-/
def check_61f57272cf02_11 : Rule := ⟨.technical, "农村建设规划", "符合", "国家消防安全技术规范", []⟩
theorem rule_61f57272cf02_11 (e : Evidence) :
    review check_61f57272cf02_11 e = .unmet ↔ gap check_61f57272cf02_11 e :=
  gap_iff check_61f57272cf02_11 e
example : tests check_61f57272cf02_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《韶关市农村消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808
原文节选
第十六条（节选）　传统村落、古村落、历史建筑的保护、改造和维护应当符合消防规划、技术标准和管理规定。
规定要求核对
-/
def check_61f57272cf02_16 : Rule := ⟨.provisions, "传统村落、古村落、历史建筑的保护、改造和维护", "符合", "消防规划、技术标准和管理规定", []⟩
theorem rule_61f57272cf02_16 (e : Evidence) :
    review check_61f57272cf02_16 e = .unmet ↔ gap check_61f57272cf02_16 e :=
  gap_iff check_61f57272cf02_16 e
example : tests check_61f57272cf02_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文节选
第三条（节选）　农村饮用水水源保护应当遵循政府主导、预防污染、防治结合、保障安全的原则。
并列原则核对
-/
def check_8221f45b0d5c_3 : Rule := ⟨.principles, "农村饮用水水源保护", "遵循", "政府主导", ["预防污染", "防治结合", "保障安全"]⟩
theorem rule_8221f45b0d5c_3 (e : Evidence) :
    review check_8221f45b0d5c_3 e = .unmet ↔ gap check_8221f45b0d5c_3 e :=
  gap_iff check_8221f45b0d5c_3 e
example : tests check_8221f45b0d5c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文节选
第九条（节选）　农村饮用水水源保护区（范围）划定应当遵循科学合理、分级分类、风险可控、便于管理、水源良好的原则。
并列原则核对
-/
def check_8221f45b0d5c_9 : Rule := ⟨.principles, "农村饮用水水源保护区（范围）划定", "遵循", "科学合理", ["分级分类", "风险可控", "便于管理", "水源良好"]⟩
theorem rule_8221f45b0d5c_9 (e : Evidence) :
    review check_8221f45b0d5c_9 e = .unmet ↔ gap check_8221f45b0d5c_9 e :=
  gap_iff check_8221f45b0d5c_9 e
example : tests check_8221f45b0d5c_9 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文节选
第十九条（节选）　农村饮用水水源水质应当符合国家规定的标准。
标准规范核对
-/
def check_8221f45b0d5c_19 : Rule := ⟨.technical, "农村饮用水水源水质", "符合", "国家规定的标准", []⟩
theorem rule_8221f45b0d5c_19 (e : Evidence) :
    review check_8221f45b0d5c_19 e = .unmet ↔ gap check_8221f45b0d5c_19 e :=
  gap_iff check_8221f45b0d5c_19 e
example : tests check_8221f45b0d5c_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文节选
第八条（节选）　城市绿地系统规划应当符合国土空间总体规划，
规划方案核对
-/
def check_381d4f5ef043_8 : Rule := ⟨.planning, "城市绿地系统规划", "符合", "国土空间总体规划", []⟩
theorem rule_381d4f5ef043_8 (e : Evidence) :
    review check_381d4f5ef043_8 e = .unmet ↔ gap check_381d4f5ef043_8 e :=
  gap_iff check_381d4f5ef043_8 e
example : tests check_381d4f5ef043_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文节选
第九条（节选）　燃气设施建设应当符合燃气发展规划。
规划方案核对
-/
def check_696130ab9e2d_9 : Rule := ⟨.planning, "燃气设施建设", "符合", "燃气发展规划", []⟩
theorem rule_696130ab9e2d_9 (e : Evidence) :
    review check_696130ab9e2d_9 e = .unmet ↔ gap check_696130ab9e2d_9 e :=
  gap_iff check_696130ab9e2d_9 e
example : tests check_696130ab9e2d_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《韶关市珠玑古巷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5
原文节选
第四条（节选）　珠玑古巷历史文化资源保护应当遵循科学规划、严格管理、合理利用的原则。
并列原则核对
-/
def check_53ddcadd0308_4 : Rule := ⟨.principles, "珠玑古巷历史文化资源保护", "遵循", "科学规划", ["严格管理", "合理利用"]⟩
theorem rule_53ddcadd0308_4 (e : Evidence) :
    review check_53ddcadd0308_4 e = .unmet ↔ gap check_53ddcadd0308_4 e :=
  gap_iff check_53ddcadd0308_4 e
example : tests check_53ddcadd0308_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第二十条（节选）　红色资源保护范围内的工程建设应当符合红色资源保护规划要求，
规划方案核对
-/
def check_6ed8869a1378_20 : Rule := ⟨.planning, "红色资源保护范围内的工程建设", "符合", "红色资源保护规划要求", []⟩
theorem rule_6ed8869a1378_20 (e : Evidence) :
    review check_6ed8869a1378_20 e = .unmet ↔ gap check_6ed8869a1378_20 e :=
  gap_iff check_6ed8869a1378_20 e
example : tests check_6ed8869a1378_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第二十八条（节选）　可移动红色资源的征集、收购应当遵循公平、自愿的原则。
并列原则核对
-/
def check_6ed8869a1378_28 : Rule := ⟨.principles, "可移动红色资源的征集、收购", "遵循", "公平", ["自愿"]⟩
theorem rule_6ed8869a1378_28 (e : Evidence) :
    review check_6ed8869a1378_28 e = .unmet ↔ gap check_6ed8869a1378_28 e :=
  gap_iff check_6ed8869a1378_28 e
example : tests check_6ed8869a1378_28 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第三十条（节选）　红色资源的利用应当符合红色资源保护规划，
规划方案核对
-/
def check_6ed8869a1378_30 : Rule := ⟨.planning, "红色资源的利用", "符合", "红色资源保护规划", []⟩
theorem rule_6ed8869a1378_30 (e : Evidence) :
    review check_6ed8869a1378_30 e = .unmet ↔ gap check_6ed8869a1378_30 e :=
  gap_iff check_6ed8869a1378_30 e
example : tests check_6ed8869a1378_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
