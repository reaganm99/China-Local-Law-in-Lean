import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文节选
第十八条（节选）　市、县（区）人民政府应当通过用地保障、财政补贴、收费减免、投资融资等方式，支持居家养老服务机构开展居家养老服务活动。
明示途径核对
-/
def check_1904fff16654_18 : Rule := ⟨"市、县（区）人民政府", .means, "通过", "用地保障、财政补贴、收费减免、投资融资等方式", "支持居家养老服务机构开展居家养老服务活动"⟩
theorem rule_1904fff16654_18 (e : Evidence) :
    review check_1904fff16654_18 e = .met ↔ fulfilled check_1904fff16654_18 e :=
  met_iff check_1904fff16654_18 e
example : tests check_1904fff16654_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
