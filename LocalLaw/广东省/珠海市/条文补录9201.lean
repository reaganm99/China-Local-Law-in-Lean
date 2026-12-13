import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第四十二条（节选）　（五）港界，是指市政府根据港口总体规划确定的港口界限；
分项释义同一对象核对
-/
def check_4ad8bd349c7e_42 : Rule :=
  ⟨"港界", "市政府根据港口总体规划确定", "港口界限", none⟩
theorem rule_4ad8bd349c7e_42 (e : Evidence) :
    positive (review check_4ad8bd349c7e_42 e) ↔ confirmed check_4ad8bd349c7e_42 e :=
  positive_iff check_4ad8bd349c7e_42 e
example : tests check_4ad8bd349c7e_42 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
