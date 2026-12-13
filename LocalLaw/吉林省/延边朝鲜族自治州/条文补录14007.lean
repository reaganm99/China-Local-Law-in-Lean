import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第二十九条（节选）　州、县（市）人民政府应当根据本行政区域内的安全生产状况和部门职责，明确部门监管范围，
遵照依据核对
-/
def check_485532ed9ccc_29 : Rule := ⟨"州、县（市）人民政府", .source, "根据", "本行政区域内的安全生产状况和部门职责", "明确部门监管范围"⟩
theorem rule_485532ed9ccc_29 (e : Evidence) :
    review check_485532ed9ccc_29 e = .met ↔ fulfilled check_485532ed9ccc_29 e :=
  met_iff check_485532ed9ccc_29 e
example : tests check_485532ed9ccc_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
