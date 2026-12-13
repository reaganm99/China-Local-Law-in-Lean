import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第九十五条（节选）　专有部分，是指在构造上和利用上具有独立性、由单个业主独立使用、处分的物业部位。
术语与末尾属类同一对象核对
-/
def check_f97e84ca3def_95 : Rule :=
  ⟨"专有部分", "在构造上和利用上具有独立性、由单个业主独立使用、处分", "物业部位", none⟩
theorem rule_f97e84ca3def_95 (e : Evidence) :
    positive (review check_f97e84ca3def_95 e) ↔ confirmed check_f97e84ca3def_95 e :=
  positive_iff check_f97e84ca3def_95 e
example : tests check_f97e84ca3def_95 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
