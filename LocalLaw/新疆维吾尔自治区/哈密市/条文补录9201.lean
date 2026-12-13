import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《哈密市戈壁生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023124f51fcd
原文节选
第三条（节选）　（一）戈壁，是指本市行政区域内干旱地区地表为砾石、砂砾覆盖，植被稀少，且广袤而平坦的土地。
分项释义同一对象核对
-/
def check_5fe796f193c5_3 : Rule :=
  ⟨"戈壁", "本市行政区域内干旱地区地表为砾石、砂砾覆盖，植被稀少，且广袤而平坦", "土地", none⟩
theorem rule_5fe796f193c5_3 (e : Evidence) :
    positive (review check_5fe796f193c5_3 e) ↔ confirmed check_5fe796f193c5_3 e :=
  positive_iff check_5fe796f193c5_3 e
example : tests check_5fe796f193c5_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
