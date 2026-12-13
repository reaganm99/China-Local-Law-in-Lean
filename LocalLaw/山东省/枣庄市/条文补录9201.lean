import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文节选
第三条（节选）　道路停车泊位，是指在城市道路范围内施划的供机动车临时停放的区域。
术语与末尾属类同一对象核对
-/
def check_69a74300a38c_3 : Rule :=
  ⟨"道路停车泊位", "在城市道路范围内施划的供机动车临时停放", "区域", none⟩
theorem rule_69a74300a38c_3 (e : Evidence) :
    positive (review check_69a74300a38c_3 e) ↔ confirmed check_69a74300a38c_3 e :=
  positive_iff check_69a74300a38c_3 e
example : tests check_69a74300a38c_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第五十二条（节选）　（一）燃气，是指作为燃料使用并符合一定要求的气体燃料，包括天然气（含煤层气）、液化石油气和人工煤气等。
释义及其明列示例核对
-/
def check_82a418a2be96_52 : Rule :=
  ⟨"燃气", "作为燃料使用并符合一定要求", "气体燃料", some "天然气（含煤层气）、液化石油气和人工煤气等"⟩
theorem rule_82a418a2be96_52 (e : Evidence) :
    positive (review check_82a418a2be96_52 e) ↔ confirmed check_82a418a2be96_52 e :=
  positive_iff check_82a418a2be96_52 e
example : tests check_82a418a2be96_52 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《枣庄市环城绿道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6299a67f0a62
原文节选
第三条（节选）　本条例所称环城绿道，是指串联枣庄环城国家生态公园以及周边景区、景点、居住区，以游憩、健身为主，兼具市民出行等功能的廊道。
术语与末尾属类同一对象核对
-/
def check_dfeeb3f234f6_3 : Rule :=
  ⟨"环城绿道", "串联枣庄环城国家生态公园以及周边景区、景点、居住区，以游憩、健身为主，兼具市民出行等功能", "廊道", none⟩
theorem rule_dfeeb3f234f6_3 (e : Evidence) :
    positive (review check_dfeeb3f234f6_3 e) ↔ confirmed check_dfeeb3f234f6_3 e :=
  positive_iff check_dfeeb3f234f6_3 e
example : tests check_dfeeb3f234f6_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《枣庄市环城绿道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6299a67f0a62
原文节选
第四条（节选）　（一）骨干绿道是指环绕枣庄环城国家生态公园，贯穿连通城市和郊野的主要绿道，包括凤凰绿道、榴园绿道、青龙绿道、十字河绿道、仙人洞绿道、刘伶台绿道等主要绿道；
释义及其明列示例核对
-/
def check_dfeeb3f234f6_4 : Rule :=
  ⟨"骨干绿道", "环绕枣庄环城国家生态公园，贯穿连通城市和郊野", "主要绿道", some "凤凰绿道、榴园绿道、青龙绿道、十字河绿道、仙人洞绿道、刘伶台绿道等主要绿道"⟩
theorem rule_dfeeb3f234f6_4 (e : Evidence) :
    positive (review check_dfeeb3f234f6_4 e) ↔ confirmed check_dfeeb3f234f6_4 e :=
  positive_iff check_dfeeb3f234f6_4 e
example : tests check_dfeeb3f234f6_4 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

end LocalLaw.Supplement
