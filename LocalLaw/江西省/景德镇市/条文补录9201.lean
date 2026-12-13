import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文节选
第三十二条（节选）　本条例所称电动自行车是指以车载电池为能源，实现电驱动或者电助力功能，符合强制性国家标准的两轮自行车。
术语与末尾属类同一对象核对
-/
def check_25e421d70eb8_32 : Rule :=
  ⟨"电动自行车", "以车载电池为能源，实现电驱动或者电助力功能，符合强制性国家标准", "两轮自行车", none⟩
theorem rule_25e421d70eb8_32 (e : Evidence) :
    positive (review check_25e421d70eb8_32 e) ↔ confirmed check_25e421d70eb8_32 e :=
  positive_iff check_25e421d70eb8_32 e
example : tests check_25e421d70eb8_32 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
