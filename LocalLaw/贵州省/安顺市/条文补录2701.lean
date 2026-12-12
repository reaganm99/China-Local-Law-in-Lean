import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第五条（节选）　工会、共青团、妇联等群团组织应当按照各自职责，发挥自身优势，
遵照依据核对
-/
def check_edc6d03ca419_5 : Rule := ⟨"工会、共青团、妇联等群团组织", .source, "按照", "各自职责", "发挥自身优势"⟩
theorem rule_edc6d03ca419_5 (e : Evidence) :
    review check_edc6d03ca419_5 e = .met ↔ fulfilled check_edc6d03ca419_5 e :=
  met_iff check_edc6d03ca419_5 e
example : tests check_edc6d03ca419_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
