import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第三条（节选）　居住区绿地，是指住宅小区、居民住宅房前屋后等居住用地范围内的公共绿地。
术语与末尾属类同一对象核对
-/
def check_1afd785b7837_3 : Rule :=
  ⟨"居住区绿地", "住宅小区、居民住宅房前屋后等居住用地范围内", "公共绿地", none⟩
theorem rule_1afd785b7837_3 (e : Evidence) :
    positive (review check_1afd785b7837_3 e) ↔ confirmed check_1afd785b7837_3 e :=
  positive_iff check_1afd785b7837_3 e
example : tests check_1afd785b7837_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
