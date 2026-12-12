import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第十八条（节选）　市人民政府年度立法计划应当与市人民代表大会常务委员会的立法规划相衔接。
衔接关系核对
-/
def check_3ff67212623f_18 : Rule := ⟨"市人民政府年度立法计划", .relation, "与", "市人民代表大会常务委员会的立法规划", "相衔接"⟩
theorem rule_3ff67212623f_18 (e : Evidence) :
    review check_3ff67212623f_18 e = .met ↔ fulfilled check_3ff67212623f_18 e :=
  met_iff check_3ff67212623f_18 e
example : tests check_3ff67212623f_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第三十四条（节选）　已建成的水资源开发利用项目应当采取有效措施，确保集中式饮用水取水位和取水量满足取水要求。
明示途径核对
-/
def check_2e4ec1da35e5_34 : Rule := ⟨"已建成的水资源开发利用项目", .means, "采取", "有效措施", "确保集中式饮用水取水位和取水量满足取水要求"⟩
theorem rule_2e4ec1da35e5_34 (e : Evidence) :
    review check_2e4ec1da35e5_34 e = .met ↔ fulfilled check_2e4ec1da35e5_34 e :=
  met_iff check_2e4ec1da35e5_34 e
example : tests check_2e4ec1da35e5_34 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
