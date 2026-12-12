import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《萍乡市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965605febe49fa
原文节选
第十五条（节选）　对公众反映的大气污染环境问题，生态环境主管部门和其他有关部门应当按照各自职责调查处理，
遵照依据核对
-/
def check_a1b2cdf143f9_15 : Rule := ⟨"对公众反映的大气污染环境问题，生态环境主管部门和其他有关部门", .source, "按照", "各自职责调查", "处理"⟩
theorem rule_a1b2cdf143f9_15 (e : Evidence) :
    review check_a1b2cdf143f9_15 e = .met ↔ fulfilled check_a1b2cdf143f9_15 e :=
  met_iff check_a1b2cdf143f9_15 e
example : tests check_a1b2cdf143f9_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《萍乡市山口岩水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0
原文节选
第二十二条（节选）　芦溪县人民政府、萍乡武功山风景名胜区管委会应当采取措施保护饮用水水源保护范围内的自然生态系统，
明示途径核对
-/
def check_14375d131758_22 : Rule := ⟨"芦溪县人民政府、萍乡武功山风景名胜区管委会", .means, "采取", "措施", "保护饮用水水源保护范围内的自然生态系统"⟩
theorem rule_14375d131758_22 (e : Evidence) :
    review check_14375d131758_22 e = .met ↔ fulfilled check_14375d131758_22 e :=
  met_iff check_14375d131758_22 e
example : tests check_14375d131758_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第十一条（节选）　年度立法计划应当与立法规划相衔接，
衔接关系核对
-/
def check_918c4982f5e0_11 : Rule := ⟨"年度立法计划", .relation, "与", "立法规划", "相衔接"⟩
theorem rule_918c4982f5e0_11 (e : Evidence) :
    review check_918c4982f5e0_11 e = .met ↔ fulfilled check_918c4982f5e0_11 e :=
  met_iff check_918c4982f5e0_11 e
example : tests check_918c4982f5e0_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
