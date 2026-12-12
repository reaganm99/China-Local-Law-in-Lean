import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《郴州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390
原文节选
第三条（节选）　村民住房建设和管理，应当遵循耕地保护、规划先行、先批后建、一户一宅、生态环保的原则。
并列原则核对
-/
def check_52d8074c8eb8_3 : Rule := ⟨.principles, "村民住房建设和管理，", "遵循", "耕地保护", ["规划先行", "先批后建", "一户一宅", "生态环保"]⟩
theorem rule_52d8074c8eb8_3 (e : Evidence) :
    review check_52d8074c8eb8_3 e = .unmet ↔ gap check_52d8074c8eb8_3 e :=
  gap_iff check_52d8074c8eb8_3 e
example : tests check_52d8074c8eb8_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第三条（节选）　历史文化名城、名镇、名村的保护，应当遵循科学规划、保护优先、合理利用的原则，
并列原则核对
-/
def check_4b5aa0d8d87f_3 : Rule := ⟨.principles, "历史文化名城、名镇、名村的保护，", "遵循", "科学规划", ["保护优先", "合理利用"]⟩
theorem rule_4b5aa0d8d87f_3 (e : Evidence) :
    review check_4b5aa0d8d87f_3 e = .unmet ↔ gap check_4b5aa0d8d87f_3 e :=
  gap_iff check_4b5aa0d8d87f_3 e
example : tests check_4b5aa0d8d87f_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第三十条（节选）　历史文化街区、名镇、名村保护范围内建筑物、构筑物安装空调室外机、防盗窗、太阳能热水器等附属物，应当符合保护规划和容貌要求，
规定要求核对
-/
def check_4b5aa0d8d87f_30 : Rule := ⟨.provisions, "历史文化街区、名镇、名村保护范围内建筑物、构筑物安装空调室外机、防盗窗、太阳能热水器等附属物，", "符合", "保护规划和容貌要求", []⟩
theorem rule_4b5aa0d8d87f_30 (e : Evidence) :
    review check_4b5aa0d8d87f_30 e = .unmet ↔ gap check_4b5aa0d8d87f_30 e :=
  gap_iff check_4b5aa0d8d87f_30 e
example : tests check_4b5aa0d8d87f_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第三十二条（节选）　历史文化街区、名镇、名村和历史建筑的利用，应当符合保护规划要求，
规划方案核对
-/
def check_4b5aa0d8d87f_32 : Rule := ⟨.planning, "历史文化街区、名镇、名村和历史建筑的利用，", "符合", "保护规划要求", []⟩
theorem rule_4b5aa0d8d87f_32 (e : Evidence) :
    review check_4b5aa0d8d87f_32 e = .unmet ↔ gap check_4b5aa0d8d87f_32 e :=
  gap_iff check_4b5aa0d8d87f_32 e
example : tests check_4b5aa0d8d87f_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第三十一条（节选）　采用原址重建方式治理危险房屋的，重建方案应当满足现行的设计安全标准，
标准规范核对
-/
def check_f75dcba1fc6f_31 : Rule := ⟨.technical, "采用原址重建方式治理危险房屋的，重建方案", "满足", "现行的设计安全标准", []⟩
theorem rule_f75dcba1fc6f_31 (e : Evidence) :
    review check_f75dcba1fc6f_31 e = .unmet ↔ gap check_f75dcba1fc6f_31 e :=
  gap_iff check_f75dcba1fc6f_31 e
example : tests check_f75dcba1fc6f_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第四条（节选）　苏仙岭―万华岩风景名胜区的规划、保护、建设和管理应当遵循科学规划、统一管理、严格保护、永续利用的原则。
并列原则核对
-/
def check_2e11101802d3_4 : Rule := ⟨.principles, "苏仙岭―万华岩风景名胜区的规划、保护、建设和管理", "遵循", "科学规划", ["统一管理", "严格保护", "永续利用"]⟩
theorem rule_2e11101802d3_4 (e : Evidence) :
    review check_2e11101802d3_4 e = .unmet ↔ gap check_2e11101802d3_4 e :=
  gap_iff check_2e11101802d3_4 e
example : tests check_2e11101802d3_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第二十二条（节选）　苏仙岭―万华岩风景名胜区和外围保护地带的建设，应当遵循苏仙岭―万华岩风景名胜区规划。
规划方案核对
-/
def check_2e11101802d3_22 : Rule := ⟨.planning, "苏仙岭―万华岩风景名胜区和外围保护地带的建设，", "遵循", "苏仙岭―万华岩风景名胜区规划", []⟩
theorem rule_2e11101802d3_22 (e : Evidence) :
    review check_2e11101802d3_22 e = .unmet ↔ gap check_2e11101802d3_22 e :=
  gap_iff check_2e11101802d3_22 e
example : tests check_2e11101802d3_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第二十四条（节选）　苏仙岭―万华岩风景名胜区内民居和民用设施的建设应当符合苏仙岭―万华岩风景名胜区规划的要求。
规划方案核对
-/
def check_2e11101802d3_24 : Rule := ⟨.planning, "苏仙岭―万华岩风景名胜区内民居和民用设施的建设", "符合", "苏仙岭―万华岩风景名胜区规划的要求", []⟩
theorem rule_2e11101802d3_24 (e : Evidence) :
    review check_2e11101802d3_24 e = .unmet ↔ gap check_2e11101802d3_24 e :=
  gap_iff check_2e11101802d3_24 e
example : tests check_2e11101802d3_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第三十三条（节选）　在苏仙岭―万华岩风景名胜区内进行经营活动，应当符合风景名胜区规划要求，
规划方案核对
-/
def check_2e11101802d3_33 : Rule := ⟨.planning, "在苏仙岭―万华岩风景名胜区内进行经营活动，", "符合", "风景名胜区规划要求", []⟩
theorem rule_2e11101802d3_33 (e : Evidence) :
    review check_2e11101802d3_33 e = .unmet ↔ gap check_2e11101802d3_33 e :=
  gap_iff check_2e11101802d3_33 e
example : tests check_2e11101802d3_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
