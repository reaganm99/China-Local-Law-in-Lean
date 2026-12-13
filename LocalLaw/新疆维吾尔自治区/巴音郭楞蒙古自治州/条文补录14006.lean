import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第十八条（节选）　流域内县级人民政府和兵团第二师各团镇应当采取措施确保行政区域内各河流河道畅通，
明示途径核对
-/
def check_573fad5025a7_18 : Rule := ⟨"流域内县级人民政府和兵团第二师各团镇", .means, "采取", "措施", "确保行政区域内各河流河道畅通"⟩
theorem rule_573fad5025a7_18 (e : Evidence) :
    review check_573fad5025a7_18 e = .met ↔ fulfilled check_573fad5025a7_18 e :=
  met_iff check_573fad5025a7_18 e
example : tests check_573fad5025a7_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
