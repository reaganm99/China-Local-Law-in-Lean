import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第四十八条（节选）　船舶通过桥区水域，应当采取相应措施，满足通航桥孔净空尺度等参数要求，
明示途径核对
-/
def check_9e49b8e8a7f1_48 : Rule := ⟨"船舶通过桥区水域，", .means, "采取", "相应措施", "满足通航桥孔净空尺度等参数要求"⟩
theorem rule_9e49b8e8a7f1_48 (e : Evidence) :
    review check_9e49b8e8a7f1_48 e = .met ↔ fulfilled check_9e49b8e8a7f1_48 e :=
  met_iff check_9e49b8e8a7f1_48 e
example : tests check_9e49b8e8a7f1_48 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
