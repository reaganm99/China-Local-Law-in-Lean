import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《台州市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827
原文节选
第三条（节选）　本条例所称企业信用，是指企业在社会和经济活动中履行法定义务或者约定义务的状态。
术语与末尾属类同一对象核对
-/
def check_e1917e0f8ae2_3 : Rule :=
  ⟨"企业信用", "企业在社会和经济活动中履行法定义务或者约定义务", "状态", none⟩
theorem rule_e1917e0f8ae2_3 (e : Evidence) :
    positive (review check_e1917e0f8ae2_3 e) ↔ confirmed check_e1917e0f8ae2_3 e :=
  positive_iff check_e1917e0f8ae2_3 e
example : tests check_e1917e0f8ae2_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文节选
第四十六条（节选）　本条例所称流浪犬只，是指未被有效管控、无法现场查明养犬人身份信息或者无法联系到养犬人的犬只。
术语与末尾属类同一对象核对
-/
def check_de02767fde9a_46 : Rule :=
  ⟨"流浪犬只", "未被有效管控、无法现场查明养犬人身份信息或者无法联系到养犬人", "犬只", none⟩
theorem rule_de02767fde9a_46 (e : Evidence) :
    positive (review check_de02767fde9a_46 e) ↔ confirmed check_de02767fde9a_46 e :=
  positive_iff check_de02767fde9a_46 e
example : tests check_de02767fde9a_46 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
