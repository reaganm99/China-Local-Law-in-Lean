import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第十七条（节选）　自治州、县（市）人民政府应当根据城镇总体规划、土地利用空间规划，组织编制市政设施建设专项规划，
遵照依据核对
-/
def check_925c3ed63582_17 : Rule := ⟨"自治州、县（市）人民政府", .source, "根据", "城镇总体规划、土地利用空间规划", "组织编制市政设施建设专项规划"⟩
theorem rule_925c3ed63582_17 (e : Evidence) :
    review check_925c3ed63582_17 e = .met ↔ fulfilled check_925c3ed63582_17 e :=
  met_iff check_925c3ed63582_17 e
example : tests check_925c3ed63582_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
