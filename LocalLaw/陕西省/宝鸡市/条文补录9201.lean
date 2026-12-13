import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文节选
第五十二条（节选）　本条例所称流浪犬，是指未被有效管控、无法现场查明养犬人身份信息的犬只，包括无主、遗弃、走失犬只等。
释义及其明列示例核对
-/
def check_15b3136bd09d_52 : Rule :=
  ⟨"流浪犬", "未被有效管控、无法现场查明养犬人身份信息", "犬只", some "无主、遗弃、走失犬只等"⟩
theorem rule_15b3136bd09d_52 (e : Evidence) :
    positive (review check_15b3136bd09d_52 e) ↔ confirmed check_15b3136bd09d_52 e :=
  positive_iff check_15b3136bd09d_52 e
example : tests check_15b3136bd09d_52 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第三条（节选）　分散式饮用水水源地，是指供水人口不足一千人的现用、备用和规划的饮用水取水地。
术语与末尾属类同一对象核对
-/
def check_5fac70c1f092_3 : Rule :=
  ⟨"分散式饮用水水源地", "供水人口不足一千人的现用、备用和规划", "饮用水取水地", none⟩
theorem rule_5fac70c1f092_3 (e : Evidence) :
    positive (review check_5fac70c1f092_3 e) ↔ confirmed check_5fac70c1f092_3 e :=
  positive_iff check_5fac70c1f092_3 e
example : tests check_5fac70c1f092_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
