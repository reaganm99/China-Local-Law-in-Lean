import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第二十九条（节选）　建设单位应当按照规划条件进行建设，
遵照依据核对
-/
def check_57c46b0142f8_29 : Rule := ⟨"建设单位", .source, "按照", "规划条件", "进行建设"⟩
theorem rule_57c46b0142f8_29 (e : Evidence) :
    review check_57c46b0142f8_29 e = .met ↔ fulfilled check_57c46b0142f8_29 e :=
  met_iff check_57c46b0142f8_29 e
example : tests check_57c46b0142f8_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
