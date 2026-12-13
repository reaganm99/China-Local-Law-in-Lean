import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第十三条（节选）　保护区建立后，林业行政主管部门应当根据自然资源情况，将保护区划分为核心区和实验区，
遵照依据核对
-/
def check_8c2a5e439b99_13 : Rule := ⟨"保护区建立后，林业行政主管部门", .source, "根据", "自然资源情况", "将保护区划分为核心区和实验区"⟩
theorem rule_8c2a5e439b99_13 (e : Evidence) :
    review check_8c2a5e439b99_13 e = .met ↔ fulfilled check_8c2a5e439b99_13 e :=
  met_iff check_8c2a5e439b99_13 e
example : tests check_8c2a5e439b99_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
