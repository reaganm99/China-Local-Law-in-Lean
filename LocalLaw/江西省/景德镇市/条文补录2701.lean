import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文节选
第二十二条（节选）　报刊、广播、电视、网站、新媒体，户外广告设施经营管理单位和文艺团体，应当通过开展专题宣传、发布公益广告、演出优秀剧目等形式，宣传文明行为规范，
明示途径核对
-/
def check_1a007cf594d0_22 : Rule := ⟨"报刊、广播、电视、网站、新媒体，户外广告设施经营管理单位和文艺团体，", .means, "通过", "开展专题宣传、发布公益广告、演出优秀剧目等形式", "宣传文明行为规范"⟩
theorem rule_1a007cf594d0_22 (e : Evidence) :
    review check_1a007cf594d0_22 e = .met ↔ fulfilled check_1a007cf594d0_22 e :=
  met_iff check_1a007cf594d0_22 e
example : tests check_1a007cf594d0_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
