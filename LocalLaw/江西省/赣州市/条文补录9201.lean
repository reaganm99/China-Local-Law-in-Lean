import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文节选
第三十二条（节选）　流浪犬，是指未被有效管控、无法现场查明养犬人身份信息的犬只，包括无主、遗弃、遗失犬只等。
释义及其明列示例核对
-/
def check_49e04f2055dd_32 : Rule :=
  ⟨"流浪犬", "未被有效管控、无法现场查明养犬人身份信息", "犬只", some "无主、遗弃、遗失犬只等"⟩
theorem rule_49e04f2055dd_32 (e : Evidence) :
    positive (review check_49e04f2055dd_32 e) ↔ confirmed check_49e04f2055dd_32 e :=
  positive_iff check_49e04f2055dd_32 e
example : tests check_49e04f2055dd_32 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第五十二条（节选）　本规定所称的二轮车道是指由相关单位划设，用于电动自行车、残疾人机动轮椅车、不符合国家标准的电动自行车、摩托车等车辆通行的车道。
术语与末尾属类同一对象核对
-/
def check_ea365291c51e_52 : Rule :=
  ⟨"二轮车道", "由相关单位划设，用于电动自行车、残疾人机动轮椅车、不符合国家标准的电动自行车、摩托车等车辆通行", "车道", none⟩
theorem rule_ea365291c51e_52 (e : Evidence) :
    positive (review check_ea365291c51e_52 e) ↔ confirmed check_ea365291c51e_52 e :=
  positive_iff check_ea365291c51e_52 e
example : tests check_ea365291c51e_52 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
