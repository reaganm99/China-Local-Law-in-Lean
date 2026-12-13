import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文节选
第二条（节选）　本条例所称镇江香醋，是指在镇江行政区域内生产，采用传统特殊工艺制作，具有独特风味和品质,并依法取得知识产权保护的酿造食醋。
术语与末尾属类同一对象核对
-/
def check_f257aa95d353_2 : Rule :=
  ⟨"镇江香醋", "在镇江行政区域内生产，采用传统特殊工艺制作，具有独特风味和品质,并依法取得知识产权保护", "酿造食醋", none⟩
theorem rule_f257aa95d353_2 (e : Evidence) :
    positive (review check_f257aa95d353_2 e) ↔ confirmed check_f257aa95d353_2 e :=
  positive_iff check_f257aa95d353_2 e
example : tests check_f257aa95d353_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
