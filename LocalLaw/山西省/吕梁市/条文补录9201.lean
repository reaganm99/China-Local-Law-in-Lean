import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第四十三条（节选）　（二）中型坝，是指总库容10～50万立方米的淤地坝；
分项释义同一对象核对
-/
def check_c433522ff25f_43 : Rule :=
  ⟨"中型坝", "总库容10～50万立方米", "淤地坝", none⟩
theorem rule_c433522ff25f_43 (e : Evidence) :
    positive (review check_c433522ff25f_43 e) ↔ confirmed check_c433522ff25f_43 e :=
  positive_iff check_c433522ff25f_43 e
example : tests check_c433522ff25f_43 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
