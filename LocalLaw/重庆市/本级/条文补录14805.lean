import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第四十三条（节选）　未成年犯管教所应当根据未成年犯的违法犯罪情况和个人其他情况，分类制定不同的矫治方案，
遵照依据核对
-/
def check_da9d7d22325c_43 : Rule := ⟨"未成年犯管教所", .source, "根据", "未成年犯的违法犯罪情况和个人其他情况", "分类制定不同的矫治方案"⟩
theorem rule_da9d7d22325c_43 (e : Evidence) :
    review check_da9d7d22325c_43 e = .met ↔ fulfilled check_da9d7d22325c_43 e :=
  met_iff check_da9d7d22325c_43 e
example : tests check_da9d7d22325c_43 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
