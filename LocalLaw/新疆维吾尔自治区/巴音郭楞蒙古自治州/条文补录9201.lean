import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017699a319d72d11
原文节选
第二条（节选）　本条例所称博斯腾湖水生态环境是指博斯腾湖、湖滨沼泽地、汇入博斯腾湖各河流水系等地表水和地下水组成的水生态环境。
术语与末尾属类同一对象核对
-/
def check_a6f8fc744702_2 : Rule :=
  ⟨"博斯腾湖水生态环境", "博斯腾湖、湖滨沼泽地、汇入博斯腾湖各河流水系等地表水和地下水组成", "水生态环境", none⟩
theorem rule_a6f8fc744702_2 (e : Evidence) :
    positive (review check_a6f8fc744702_2 e) ↔ confirmed check_a6f8fc744702_2 e :=
  positive_iff check_a6f8fc744702_2 e
example : tests check_a6f8fc744702_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
