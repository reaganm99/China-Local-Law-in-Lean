import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《东莞市挥发性有机物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968
原文节选
第二十八条（节选）　（二）共性工厂，是指将同一产业或者同一地区同类型企业的生产加工或者某一特定环节聚集于该工厂，实现集中生产、集中管理、集中治污的一种高效、集约的新型生产运营模式。
分项释义同一对象核对
-/
def check_f323c20a92b8_28 : Rule :=
  ⟨"共性工厂", "将同一产业或者同一地区同类型企业的生产加工或者某一特定环节聚集于该工厂，实现集中生产、集中管理、集中治污的一种高效、集约", "新型生产运营模式", none⟩
theorem rule_f323c20a92b8_28 (e : Evidence) :
    positive (review check_f323c20a92b8_28 e) ↔ confirmed check_f323c20a92b8_28 e :=
  positive_iff check_f323c20a92b8_28 e
example : tests check_f323c20a92b8_28 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文节选
第三条（节选）　本条例所称电动自行车，是指以车载蓄电池作为辅助能源，具有脚踏骑行能力，能实现电助动或者电驱动功能的两轮自行车。
术语与末尾属类同一对象核对
-/
def check_005da758baf8_3 : Rule :=
  ⟨"电动自行车", "以车载蓄电池作为辅助能源，具有脚踏骑行能力，能实现电助动或者电驱动功能", "两轮自行车", none⟩
theorem rule_005da758baf8_3 (e : Evidence) :
    positive (review check_005da758baf8_3 e) ↔ confirmed check_005da758baf8_3 e :=
  positive_iff check_005da758baf8_3 e
example : tests check_005da758baf8_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文节选
第三十七条（节选）　（三）生产性用水量，是指零散工业废水产生单位产生零散工业废水的生产工艺流程所使用的水量；
分项释义同一对象核对
-/
def check_5075cc15ef91_37 : Rule :=
  ⟨"生产性用水量", "零散工业废水产生单位产生零散工业废水的生产工艺流程所使用", "水量", none⟩
theorem rule_5075cc15ef91_37 (e : Evidence) :
    positive (review check_5075cc15ef91_37 e) ↔ confirmed check_5075cc15ef91_37 e :=
  positive_iff check_5075cc15ef91_37 e
example : tests check_5075cc15ef91_37 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
