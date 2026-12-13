import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《三明市万寿岩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820be686263
原文节选
第三条（节选）　本条例所称万寿岩遗址，是指位于本市三元区岩前镇岩前村，经国务院公布为全国重点文物保护单位的旧石器时代文化遗址。
术语与末尾属类同一对象核对
-/
def check_c289e5bf08d1_3 : Rule :=
  ⟨"万寿岩遗址", "位于本市三元区岩前镇岩前村，经国务院公布为全国重点文物保护单位", "旧石器时代文化遗址", none⟩
theorem rule_c289e5bf08d1_3 (e : Evidence) :
    positive (review check_c289e5bf08d1_3 e) ↔ confirmed check_c289e5bf08d1_3 e :=
  positive_iff check_c289e5bf08d1_3 e
example : tests check_c289e5bf08d1_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文节选
第四十二条（节选）　本条例所称历史地段，是指存有成片的传统风貌建筑，能较完整、真实地反映泰宁一定历史时期传统风貌和地方特色，并具有一定规模的地段。
术语与末尾属类同一对象核对
-/
def check_f75aaeb10db0_42 : Rule :=
  ⟨"历史地段", "存有成片的传统风貌建筑，能较完整、真实地反映泰宁一定历史时期传统风貌和地方特色，并具有一定规模", "地段", none⟩
theorem rule_f75aaeb10db0_42 (e : Evidence) :
    positive (review check_f75aaeb10db0_42 e) ↔ confirmed check_f75aaeb10db0_42 e :=
  positive_iff check_f75aaeb10db0_42 e
example : tests check_f75aaeb10db0_42 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
