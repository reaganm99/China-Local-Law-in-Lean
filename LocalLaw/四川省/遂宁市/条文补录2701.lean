import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第十六条（节选）　市人民政府年度立法工作计划应当与市人民代表大会常务委员会立法规划和年度立法计划相衔接。
衔接关系核对
-/
def check_2b25cd94db11_16 : Rule := ⟨"市人民政府年度立法工作计划", .relation, "与", "市人民代表大会常务委员会立法规划和年度立法计划", "相衔接"⟩
theorem rule_2b25cd94db11_16 (e : Evidence) :
    review check_2b25cd94db11_16 e = .met ↔ fulfilled check_2b25cd94db11_16 e :=
  met_iff check_2b25cd94db11_16 e
example : tests check_2b25cd94db11_16 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第六十九条（节选）　对本市地方性法规、规章和其他配套实施的规范性文件，制定机关应当根据维护法制统一的原则和改革发展的需要进行清理。
遵照依据核对
-/
def check_2b25cd94db11_69 : Rule := ⟨"对本市地方性法规、规章和其他配套实施的规范性文件，制定机关", .source, "根据", "维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_2b25cd94db11_69 (e : Evidence) :
    review check_2b25cd94db11_69 e = .met ↔ fulfilled check_2b25cd94db11_69 e :=
  met_iff check_2b25cd94db11_69 e
example : tests check_2b25cd94db11_69 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
