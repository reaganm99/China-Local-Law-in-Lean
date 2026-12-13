import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第十条（节选）　预防未成年人犯罪应当根据未成年人不同年龄的生理、心理特点，对未成年人加强社会主义核心价值观教育，
遵照依据核对
-/
def check_e484e80ff537_10 : Rule := ⟨"预防未成年人犯罪", .source, "根据", "未成年人不同年龄的生理、心理特点", "对未成年人加强社会主义核心价值观教育"⟩
theorem rule_e484e80ff537_10 (e : Evidence) :
    review check_e484e80ff537_10 e = .met ↔ fulfilled check_e484e80ff537_10 e :=
  met_iff check_e484e80ff537_10 e
example : tests check_e484e80ff537_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
