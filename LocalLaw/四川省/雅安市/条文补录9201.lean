import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《雅安市城区公共停车场管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca56c3102049a
原文节选
第三条（节选）　道路临时停车泊位，是指在城市道路范围内设置的供机动车临时停放的区域。
术语与末尾属类同一对象核对
-/
def check_27469e382ad1_3 : Rule :=
  ⟨"道路临时停车泊位", "在城市道路范围内设置的供机动车临时停放", "区域", none⟩
theorem rule_27469e382ad1_3 (e : Evidence) :
    positive (review check_27469e382ad1_3 e) ↔ confirmed check_27469e382ad1_3 e :=
  positive_iff check_27469e382ad1_3 e
example : tests check_27469e382ad1_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
