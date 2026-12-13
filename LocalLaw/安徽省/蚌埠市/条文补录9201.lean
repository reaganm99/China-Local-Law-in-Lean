import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文节选
第三十八条（节选）　本条例所称绿地率是指建设工程配套绿化用地面积占建设用地总面积的比例。
术语与末尾属类同一对象核对
-/
def check_28538618fb8a_38 : Rule :=
  ⟨"绿地率", "建设工程配套绿化用地面积占建设用地总面积", "比例", none⟩
theorem rule_28538618fb8a_38 (e : Evidence) :
    positive (review check_28538618fb8a_38 e) ↔ confirmed check_28538618fb8a_38 e :=
  positive_iff check_28538618fb8a_38 e
example : tests check_28538618fb8a_38 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
