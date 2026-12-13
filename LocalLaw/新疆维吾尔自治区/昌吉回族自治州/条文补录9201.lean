import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第五十七条（节选）　（一）验线是指城乡规划主管部门根据规划许可要求，对建设工程放线结果进行现场核验的行为。
分项释义同一对象核对
-/
def check_da8b8b846083_57 : Rule :=
  ⟨"验线", "城乡规划主管部门根据规划许可要求，对建设工程放线结果进行现场核验", "行为", none⟩
theorem rule_da8b8b846083_57 (e : Evidence) :
    positive (review check_da8b8b846083_57 e) ↔ confirmed check_da8b8b846083_57 e :=
  positive_iff check_da8b8b846083_57 e
example : tests check_da8b8b846083_57 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
