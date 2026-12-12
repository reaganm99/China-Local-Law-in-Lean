import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第九条（节选）　农村生活垃圾治理专项规划应当与环境卫生、乡村建设、农村环境综合整治等规划相衔接。
衔接关系核对
-/
def check_1e8ce9ade0f5_9 : Rule := ⟨"农村生活垃圾治理专项规划", .relation, "与", "环境卫生、乡村建设、农村环境综合整治等规划", "相衔接"⟩
theorem rule_1e8ce9ade0f5_9 (e : Evidence) :
    review check_1e8ce9ade0f5_9 e = .met ↔ fulfilled check_1e8ce9ade0f5_9 e :=
  met_iff check_1e8ce9ade0f5_9 e
example : tests check_1e8ce9ade0f5_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第十二条（节选）　农村生活垃圾分类收集设施和场所应当按照有关标准和要求设置，
遵照依据核对
-/
def check_1e8ce9ade0f5_12 : Rule := ⟨"农村生活垃圾分类收集设施和场所", .source, "按照", "有关标准和要求", "设置"⟩
theorem rule_1e8ce9ade0f5_12 (e : Evidence) :
    review check_1e8ce9ade0f5_12 e = .met ↔ fulfilled check_1e8ce9ade0f5_12 e :=
  met_iff check_1e8ce9ade0f5_12 e
example : tests check_1e8ce9ade0f5_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
