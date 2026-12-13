import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第三十五条（节选）　普惠性民办幼儿园，是指经有关行政部门认定，以政府指导价格标准收取保教费的民办幼儿园。
术语与末尾属类同一对象核对
-/
def check_0515e26b9ec8_35 : Rule :=
  ⟨"普惠性民办幼儿园", "经有关行政部门认定，以政府指导价格标准收取保教费", "民办幼儿园", none⟩
theorem rule_0515e26b9ec8_35 (e : Evidence) :
    positive (review check_0515e26b9ec8_35 e) ↔ confirmed check_0515e26b9ec8_35 e :=
  positive_iff check_0515e26b9ec8_35 e
example : tests check_0515e26b9ec8_35 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文节选
第四十条（节选）　流浪犬，是指未被有效管控、无法现场查明养犬人、养犬单位信息的犬只，包括无主、遗弃、走失犬只等。
释义及其明列示例核对
-/
def check_f11c667e11e8_40 : Rule :=
  ⟨"流浪犬", "未被有效管控、无法现场查明养犬人、养犬单位信息", "犬只", some "无主、遗弃、走失犬只等"⟩
theorem rule_f11c667e11e8_40 (e : Evidence) :
    positive (review check_f11c667e11e8_40 e) ↔ confirmed check_f11c667e11e8_40 e :=
  positive_iff check_f11c667e11e8_40 e
example : tests check_f11c667e11e8_40 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

end LocalLaw.Supplement
