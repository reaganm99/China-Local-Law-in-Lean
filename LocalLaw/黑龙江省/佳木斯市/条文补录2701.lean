import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第三十一条（节选）　物业承接查验应当按照国家规定的程序进行。
遵照依据核对
-/
def check_1e496df3e292_31 : Rule := ⟨"物业承接查验", .source, "按照", "国家规定的程序", "进行"⟩
theorem rule_1e496df3e292_31 (e : Evidence) :
    review check_1e496df3e292_31 e = .met ↔ fulfilled check_1e496df3e292_31 e :=
  met_iff check_1e496df3e292_31 e
example : tests check_1e496df3e292_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
