import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第十三条（节选）　立法规划和年度立法计划，应当与自治区人民代表大会常务委员会立法规划、年度立法计划相衔接；
衔接关系核对
-/
def check_1d541eeecafa_13 : Rule := ⟨"立法规划和年度立法计划，", .relation, "与", "自治区人民代表大会常务委员会立法规划、年度立法计划", "相衔接"⟩
theorem rule_1d541eeecafa_13 (e : Evidence) :
    review check_1d541eeecafa_13 e = .met ↔ fulfilled check_1d541eeecafa_13 e :=
  met_iff check_1d541eeecafa_13 e
example : tests check_1d541eeecafa_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
