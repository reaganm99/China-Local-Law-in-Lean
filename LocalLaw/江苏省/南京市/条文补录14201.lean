import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第五十条（节选）　镇人民政府、街道办事处应当采取有效措施，维护社区稳定，
明示途径核对
-/
def check_f55a0c3ff2b0_50 : Rule := ⟨"镇人民政府、街道办事处", .means, "采取", "有效措施", "维护社区稳定"⟩
theorem rule_f55a0c3ff2b0_50 (e : Evidence) :
    review check_f55a0c3ff2b0_50 e = .met ↔ fulfilled check_f55a0c3ff2b0_50 e :=
  met_iff check_f55a0c3ff2b0_50 e
example : tests check_f55a0c3ff2b0_50 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
