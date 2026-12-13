import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文节选
第三条（节选）　本条例所称地热水资源，是指由地质作用形成，蕴藏在地壳内部或者溢出地表、温度25℃以上的地下水。
术语与末尾属类同一对象核对
-/
def check_5d64c4002b64_3 : Rule :=
  ⟨"地热水资源", "由地质作用形成，蕴藏在地壳内部或者溢出地表、温度25℃以上", "地下水", none⟩
theorem rule_5d64c4002b64_3 (e : Evidence) :
    positive (review check_5d64c4002b64_3 e) ↔ confirmed check_5d64c4002b64_3 e :=
  positive_iff check_5d64c4002b64_3 e
example : tests check_5d64c4002b64_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
