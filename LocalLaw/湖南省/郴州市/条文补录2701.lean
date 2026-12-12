import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第十条（节选）　苏仙岭―万华岩风景名胜区内的镇、乡、村庄规划，应当与苏仙岭―万华岩风景名胜区规划相协调。
协调关系核对
-/
def check_2e11101802d3_10 : Rule := ⟨"苏仙岭―万华岩风景名胜区内的镇、乡、村庄规划，", .relation, "与", "苏仙岭―万华岩风景名胜区规划", "相协调"⟩
theorem rule_2e11101802d3_10 (e : Evidence) :
    review check_2e11101802d3_10 e = .met ↔ fulfilled check_2e11101802d3_10 e :=
  met_iff check_2e11101802d3_10 e
example : tests check_2e11101802d3_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第三十二条（节选）　苏仙岭―万华岩风景名胜区管理机构应当按照苏仙岭―万华岩风景名胜区总体规划和详细规划的要求，合理利用风景名胜资源，
遵照依据核对
-/
def check_2e11101802d3_32 : Rule := ⟨"苏仙岭―万华岩风景名胜区管理机构", .source, "按照", "苏仙岭―万华岩风景名胜区总体规划和详细规划的要求", "合理利用风景名胜资源"⟩
theorem rule_2e11101802d3_32 (e : Evidence) :
    review check_2e11101802d3_32 e = .met ↔ fulfilled check_2e11101802d3_32 e :=
  met_iff check_2e11101802d3_32 e
example : tests check_2e11101802d3_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
