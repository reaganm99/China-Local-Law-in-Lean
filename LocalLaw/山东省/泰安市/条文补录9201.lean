import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第三十九条（节选）　（四）道路停车泊位，是指在城市道路上施划的，供机动车临时停放的区域；
分项释义同一对象核对
-/
def check_7604100afbcc_39 : Rule :=
  ⟨"道路停车泊位", "在城市道路上施划的，供机动车临时停放", "区域", none⟩
theorem rule_7604100afbcc_39 (e : Evidence) :
    positive (review check_7604100afbcc_39 e) ↔ confirmed check_7604100afbcc_39 e :=
  positive_iff check_7604100afbcc_39 e
example : tests check_7604100afbcc_39 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文节选
第三十条（节选）　（四）再生水，是指生活污水、生产经营废水、入流雨水等经人工处理后，达到一定的水质指标、满足某种使用要求的水体。
分项释义同一对象核对
-/
def check_f8bb4b746ed3_30 : Rule :=
  ⟨"再生水", "生活污水、生产经营废水、入流雨水等经人工处理后，达到一定的水质指标、满足某种使用要求", "水体", none⟩
theorem rule_f8bb4b746ed3_30 (e : Evidence) :
    positive (review check_f8bb4b746ed3_30 e) ↔ confirmed check_f8bb4b746ed3_30 e :=
  positive_iff check_f8bb4b746ed3_30 e
example : tests check_f8bb4b746ed3_30 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
