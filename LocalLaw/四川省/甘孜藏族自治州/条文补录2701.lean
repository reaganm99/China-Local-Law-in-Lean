import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第十二条（节选）　自治州人民政府年度立法计划应当与自治州人民代表大会常务委员会立法规划和年度立法计划相衔接。
衔接关系核对
-/
def check_a74a7de74706_12 : Rule := ⟨"自治州人民政府年度立法计划", .relation, "与", "自治州人民代表大会常务委员会立法规划和年度立法计划", "相衔接"⟩
theorem rule_a74a7de74706_12 (e : Evidence) :
    review check_a74a7de74706_12 e = .met ↔ fulfilled check_a74a7de74706_12 e :=
  met_iff check_a74a7de74706_12 e
example : tests check_a74a7de74706_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第十四条（节选）　提案人、起草责任单位应当根据年度立法计划的安排，组成法规案起草小组，
遵照依据核对
-/
def check_a74a7de74706_14 : Rule := ⟨"提案人、起草责任单位", .source, "根据", "年度立法计划的安排", "组成法规案起草小组"⟩
theorem rule_a74a7de74706_14 (e : Evidence) :
    review check_a74a7de74706_14 e = .met ↔ fulfilled check_a74a7de74706_14 e :=
  met_iff check_a74a7de74706_14 e
example : tests check_a74a7de74706_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第四十七条（节选）　对本州法规、规章和其他规范性文件，制定机关应当根据维护法制统一的原则和改革发展的需要进行清理。
遵照依据核对
-/
def check_a74a7de74706_47 : Rule := ⟨"对本州法规、规章和其他规范性文件，制定机关", .source, "根据", "维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_a74a7de74706_47 (e : Evidence) :
    review check_a74a7de74706_47 e = .met ↔ fulfilled check_a74a7de74706_47 e :=
  met_iff check_a74a7de74706_47 e
example : tests check_a74a7de74706_47 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
