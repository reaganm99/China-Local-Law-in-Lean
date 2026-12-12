import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文节选
第二十四条（节选）　火腿生产者应当采用二维码等信息技术手段，对火腿整腿及分割式整腿加载追溯码，
明示途径核对
-/
def check_35b2ebe6b803_24 : Rule := ⟨"火腿生产者", .means, "采用", "二维码等信息技术手段", "对火腿整腿及分割式整腿加载追溯码"⟩
theorem rule_35b2ebe6b803_24 (e : Evidence) :
    review check_35b2ebe6b803_24 e = .met ↔ fulfilled check_35b2ebe6b803_24 e :=
  met_iff check_35b2ebe6b803_24 e
example : tests check_35b2ebe6b803_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
