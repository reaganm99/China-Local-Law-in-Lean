import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第四十五条（节选）　本条例所称的绿地率，是指城市各类建筑基地内绿地面积占基地总面积的比例。
术语与末尾属类同一对象核对
-/
def check_5ac078019551_45 : Rule :=
  ⟨"绿地率", "城市各类建筑基地内绿地面积占基地总面积", "比例", none⟩
theorem rule_5ac078019551_45 (e : Evidence) :
    positive (review check_5ac078019551_45 e) ↔ confirmed check_5ac078019551_45 e :=
  positive_iff check_5ac078019551_45 e
example : tests check_5ac078019551_45 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
