import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第六十九条（节选）　地方性法规的起草、修改等工作，应当遵守立法技术规范。
标准规范核对
-/
def check_6debdb6cee23_69 : Rule := ⟨.technical, "地方性法规的起草、修改等工作，", "遵守", "立法技术规范", []⟩
theorem rule_6debdb6cee23_69 (e : Evidence) :
    review check_6debdb6cee23_69 e = .unmet ↔ gap check_6debdb6cee23_69 e :=
  gap_iff check_6debdb6cee23_69 e
example : tests check_6debdb6cee23_69 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宜宾市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8
原文节选
第四条（节选）　机动车停车管理应当坚持科学规划、合理供给、智能引导、方便公众的原则，
并列原则核对
-/
def check_2cebf5a3fb07_4 : Rule := ⟨.principles, "机动车停车管理", "坚持", "科学规划", ["合理供给", "智能引导", "方便公众"]⟩
theorem rule_2cebf5a3fb07_4 (e : Evidence) :
    review check_2cebf5a3fb07_4 e = .unmet ↔ gap check_2cebf5a3fb07_4 e :=
  gap_iff check_2cebf5a3fb07_4 e
example : tests check_2cebf5a3fb07_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宜宾市李庄古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
原文节选
第四条（节选）　李庄古镇保护应当遵循科学规划、严格保护、统一管理、合理利用的原则，
并列原则核对
-/
def check_d25f127fa427_4 : Rule := ⟨.principles, "李庄古镇保护", "遵循", "科学规划", ["严格保护", "统一管理", "合理利用"]⟩
theorem rule_d25f127fa427_4 (e : Evidence) :
    review check_d25f127fa427_4 e = .unmet ↔ gap check_d25f127fa427_4 e :=
  gap_iff check_d25f127fa427_4 e
example : tests check_d25f127fa427_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文节选
第八条（节选）　生产、销售的电动自行车及充电器、蓄电池、电动机、安全头盔等配件产品，应当符合国家安全技术标准。
标准规范核对
-/
def check_9c7c73fd3ca0_8 : Rule := ⟨.technical, "生产、销售的电动自行车及充电器、蓄电池、电动机、安全头盔等配件产品，", "符合", "国家安全技术标准", []⟩
theorem rule_9c7c73fd3ca0_8 (e : Evidence) :
    review check_9c7c73fd3ca0_8 e = .unmet ↔ gap check_9c7c73fd3ca0_8 e :=
  gap_iff check_9c7c73fd3ca0_8 e
example : tests check_9c7c73fd3ca0_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
原文节选
第二条（节选）　蜀南竹海风景名胜区内文物、自然保护区、宗教场所等保护、利用和管理，还应当执行国家和省有关规定。
规定要求核对
-/
def check_f07a1a038f03_2 : Rule := ⟨.provisions, "蜀南竹海风景名胜区内文物、自然保护区、宗教场所等保护、利用和管理，还", "执行", "国家和省有关规定", []⟩
theorem rule_f07a1a038f03_2 (e : Evidence) :
    review check_f07a1a038f03_2 e = .unmet ↔ gap check_f07a1a038f03_2 e :=
  gap_iff check_f07a1a038f03_2 e
example : tests check_f07a1a038f03_2 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文节选
第四条（节选）　违法建设治理应当遵循源头防控、属地管理、分类处置、综合治理的原则。
并列原则核对
-/
def check_dbf9364c4ded_4 : Rule := ⟨.principles, "违法建设治理", "遵循", "源头防控", ["属地管理", "分类处置", "综合治理"]⟩
theorem rule_dbf9364c4ded_4 (e : Evidence) :
    review check_dbf9364c4ded_4 e = .unmet ↔ gap check_dbf9364c4ded_4 e :=
  gap_iff check_dbf9364c4ded_4 e
example : tests check_dbf9364c4ded_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文节选
第九条（节选）　任何单位和个人都应当遵守经依法批准并公布的国土空间规划，
规划方案核对
-/
def check_dbf9364c4ded_9 : Rule := ⟨.planning, "任何单位和个人都", "遵守", "经依法批准并公布的国土空间规划", []⟩
theorem rule_dbf9364c4ded_9 (e : Evidence) :
    review check_dbf9364c4ded_9 e = .unmet ↔ gap check_dbf9364c4ded_9 e :=
  gap_iff check_dbf9364c4ded_9 e
example : tests check_dbf9364c4ded_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
