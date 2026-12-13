import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第四十六条（节选）　（一）排水与污水处理设施，是指排放、接纳、输送、处理雨水和污水的设施，包括排水管网、检查井、雨水口、雨水和污水泵站、排水调蓄设施、污水处理设施、污泥处理处置设施等及其附属设施。
释义及其明列示例核对
-/
def check_81ad4ce469b3_46 : Rule :=
  ⟨"排水与污水处理设施", "排放、接纳、输送、处理雨水和污水", "设施", some "排水管网、检查井、雨水口、雨水和污水泵站、排水调蓄设施、污水处理设施、污泥处理处置设施等及其附属设施"⟩
theorem rule_81ad4ce469b3_46 (e : Evidence) :
    positive (review check_81ad4ce469b3_46 e) ↔ confirmed check_81ad4ce469b3_46 e :=
  positive_iff check_81ad4ce469b3_46 e
example : tests check_81ad4ce469b3_46 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第三条（节选）　本条例所称工业遗产，是指具有历史、科技、文化、艺术、社会等价值的工业文化遗存。
术语与末尾属类同一对象核对
-/
def check_50efdab57984_3 : Rule :=
  ⟨"工业遗产", "具有历史、科技、文化、艺术、社会等价值", "工业文化遗存", none⟩
theorem rule_50efdab57984_3 (e : Evidence) :
    positive (review check_50efdab57984_3 e) ↔ confirmed check_50efdab57984_3 e :=
  positive_iff check_50efdab57984_3 e
example : tests check_50efdab57984_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
