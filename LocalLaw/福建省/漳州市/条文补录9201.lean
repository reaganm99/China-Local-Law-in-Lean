import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《漳州市城市公共停车管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5910835306f
原文节选
第三条（节选）　路内停车泊位，是指在城市道路上依法设置的机动车停放地点；
术语与末尾属类同一对象核对
-/
def check_9d8a6119fcd8_3 : Rule :=
  ⟨"路内停车泊位", "在城市道路上依法设置", "机动车停放地点", none⟩
theorem rule_9d8a6119fcd8_3 (e : Evidence) :
    positive (review check_9d8a6119fcd8_3 e) ↔ confirmed check_9d8a6119fcd8_3 e :=
  positive_iff check_9d8a6119fcd8_3 e
example : tests check_9d8a6119fcd8_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
