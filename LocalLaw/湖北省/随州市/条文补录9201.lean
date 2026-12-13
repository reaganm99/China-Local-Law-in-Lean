import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文节选
第三条（节选）　道路停车泊位，是指依法在城市道路上及其沿线区域等地施划设置的临时停车泊位。
术语与末尾属类同一对象核对
-/
def check_daadd49ada24_3 : Rule :=
  ⟨"道路停车泊位", "依法在城市道路上及其沿线区域等地施划设置", "临时停车泊位", none⟩
theorem rule_daadd49ada24_3 (e : Evidence) :
    positive (review check_daadd49ada24_3 e) ↔ confirmed check_daadd49ada24_3 e :=
  positive_iff check_daadd49ada24_3 e
example : tests check_daadd49ada24_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
