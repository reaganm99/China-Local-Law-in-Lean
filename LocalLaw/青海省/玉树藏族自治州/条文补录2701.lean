import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第十五条（节选）　立法建议应当采用书面形式，主要内容包括立法项目名称、立法的必要性、可行性、需要立法解决的主要问题，
明示途径核对
-/
def check_210033aa5c82_15 : Rule := ⟨"立法建议", .means, "采用", "书面形式", "主要内容包括立法项目名称、立法的必要性、可行性、需要立法解决的主要问题"⟩
theorem rule_210033aa5c82_15 (e : Evidence) :
    review check_210033aa5c82_15 e = .met ↔ fulfilled check_210033aa5c82_15 e :=
  met_iff check_210033aa5c82_15 e
example : tests check_210033aa5c82_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
