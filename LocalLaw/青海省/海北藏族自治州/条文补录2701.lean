import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第九条（节选）　编制立法规划和立法计划，应当立足州情实际，认真研究代表议案和建议，
结合情形核对
-/
def check_8a2adb595eb6_9 : Rule := ⟨"编制立法规划和立法计划，", .circumstance, "立足", "州情实际", "认真研究代表议案和建议"⟩
theorem rule_8a2adb595eb6_9 (e : Evidence) :
    review check_8a2adb595eb6_9 e = .met ↔ fulfilled check_8a2adb595eb6_9 e :=
  met_iff check_8a2adb595eb6_9 e
example : tests check_8a2adb595eb6_9 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第四十九条（节选）　对自治条例、单行条例、地方性法规，制定机关应当根据维护法制统一的原则和改革发展的需要进行清理。
遵照依据核对
-/
def check_8a2adb595eb6_49 : Rule := ⟨"对自治条例、单行条例、地方性法规，制定机关", .source, "根据", "维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_8a2adb595eb6_49 (e : Evidence) :
    review check_8a2adb595eb6_49 e = .met ↔ fulfilled check_8a2adb595eb6_49 e :=
  met_iff check_8a2adb595eb6_49 e
example : tests check_8a2adb595eb6_49 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
