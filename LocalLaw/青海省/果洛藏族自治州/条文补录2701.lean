import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第十五条（节选）　立法建议应当采用书面形式，主要内容包括法规名称，
明示途径核对
-/
def check_07667c5b673a_15 : Rule := ⟨"立法建议", .means, "采用", "书面形式", "主要内容包括法规名称"⟩
theorem rule_07667c5b673a_15 (e : Evidence) :
    review check_07667c5b673a_15 e = .met ↔ fulfilled check_07667c5b673a_15 e :=
  met_iff check_07667c5b673a_15 e
example : tests check_07667c5b673a_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第六十三条（节选）　对地方性法规和自治条例、单行条例，制定机关应当根据维护法制统一的原则和改革发展的需要进行清理。
遵照依据核对
-/
def check_07667c5b673a_63 : Rule := ⟨"对地方性法规和自治条例、单行条例，制定机关", .source, "根据", "维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_07667c5b673a_63 (e : Evidence) :
    review check_07667c5b673a_63 e = .met ↔ fulfilled check_07667c5b673a_63 e :=
  met_iff check_07667c5b673a_63 e
example : tests check_07667c5b673a_63 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
