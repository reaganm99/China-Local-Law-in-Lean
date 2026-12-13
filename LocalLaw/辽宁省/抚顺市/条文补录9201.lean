import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《抚顺市职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae74387a7c91
原文节选
第三条（节选）　本条例所称职工劳动权益，是指职工与用人单位在劳动关系建立、存续、解除或者终止过程中，职工依法享有的权益。
术语与末尾属类同一对象核对
-/
def check_429bfc4bafa0_3 : Rule :=
  ⟨"职工劳动权益", "职工与用人单位在劳动关系建立、存续、解除或者终止过程中，职工依法享有", "权益", none⟩
theorem rule_429bfc4bafa0_3 (e : Evidence) :
    positive (review check_429bfc4bafa0_3 e) ↔ confirmed check_429bfc4bafa0_3 e :=
  positive_iff check_429bfc4bafa0_3 e
example : tests check_429bfc4bafa0_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
