import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第三十五条（节选）　司法机关办理未成年人刑事案件，应当根据未成年人的生理、心理特点和犯罪的情况，有针对性地进行法治教育。
遵照依据核对
-/
def check_7fb4ee274020_35 : Rule := ⟨"司法机关办理未成年人刑事案件，", .source, "根据", "未成年人的生理、心理特点和犯罪的情况", "有针对性地进行法治教育"⟩
theorem rule_7fb4ee274020_35 (e : Evidence) :
    review check_7fb4ee274020_35 e = .met ↔ fulfilled check_7fb4ee274020_35 e :=
  met_iff check_7fb4ee274020_35 e
example : tests check_7fb4ee274020_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
