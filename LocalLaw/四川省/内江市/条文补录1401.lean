import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第六十七条（节选）　地方性法规的起草、修改等工作，应当遵守立法技术规范。
标准规范核对
-/
def check_0ce8f41ab7e1_67 : Rule := ⟨.technical, "地方性法规的起草、修改等工作，", "遵守", "立法技术规范", []⟩
theorem rule_0ce8f41ab7e1_67 (e : Evidence) :
    review check_0ce8f41ab7e1_67 e = .unmet ↔ gap check_0ce8f41ab7e1_67 e :=
  gap_iff check_0ce8f41ab7e1_67 e
example : tests check_0ce8f41ab7e1_67 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内江市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9
原文节选
第七条（节选）　新建、改建、扩建农贸市场，应当符合农贸市场专项规划和建设规范。
标准规范核对
-/
def check_28c996611771_7 : Rule := ⟨.technical, "新建、改建、扩建农贸市场，", "符合", "农贸市场专项规划和建设规范", []⟩
theorem rule_28c996611771_7 (e : Evidence) :
    review check_28c996611771_7 e = .unmet ↔ gap check_28c996611771_7 e :=
  gap_iff check_28c996611771_7 e
example : tests check_28c996611771_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文节选
第十条（节选）　杆、管线的建设应当符合城市规划和市容标准，
标准规范核对
-/
def check_3a2a65458642_10 : Rule := ⟨.technical, "杆、管线的建设", "符合", "城市规划和市容标准", []⟩
theorem rule_3a2a65458642_10 (e : Evidence) :
    review check_3a2a65458642_10 e = .unmet ↔ gap check_3a2a65458642_10 e :=
  gap_iff check_3a2a65458642_10 e
example : tests check_3a2a65458642_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内江市甜城湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d
原文节选
第十六条（节选）　甜城湖保护范围内文化旅游活动应当符合甜城湖保护规划。
规划方案核对
-/
def check_5df02355e17d_16 : Rule := ⟨.planning, "甜城湖保护范围内文化旅游活动", "符合", "甜城湖保护规划", []⟩
theorem rule_5df02355e17d_16 (e : Evidence) :
    review check_5df02355e17d_16 e = .unmet ↔ gap check_5df02355e17d_16 e :=
  gap_iff check_5df02355e17d_16 e
example : tests check_5df02355e17d_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《内江市甜城湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d
原文节选
第二十六条（节选）　甜城湖保护范围内的经营性活动应当符合生态环境保护、市容市貌与环境卫生管理、行洪等要求。
规定要求核对
-/
def check_5df02355e17d_26 : Rule := ⟨.provisions, "甜城湖保护范围内的经营性活动", "符合", "生态环境保护、市容市貌与环境卫生管理、行洪等要求", []⟩
theorem rule_5df02355e17d_26 (e : Evidence) :
    review check_5df02355e17d_26 e = .unmet ↔ gap check_5df02355e17d_26 e :=
  gap_iff check_5df02355e17d_26 e
example : tests check_5df02355e17d_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
