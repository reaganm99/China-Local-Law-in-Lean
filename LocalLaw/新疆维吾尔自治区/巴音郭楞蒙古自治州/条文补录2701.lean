import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第十六条（节选）　立法建议项目应当采用书面形式，主要内容包括项目的名称，
明示途径核对
-/
def check_995ca5643240_16 : Rule := ⟨"立法建议项目", .means, "采用", "书面形式", "主要内容包括项目的名称"⟩
theorem rule_995ca5643240_16 (e : Evidence) :
    review check_995ca5643240_16 e = .met ↔ fulfilled check_995ca5643240_16 e :=
  met_iff check_995ca5643240_16 e
example : tests check_995ca5643240_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017699a319d72d11
原文节选
第十一条（节选）　自治州、铁门关市、博斯腾湖周边各级人民政府、焉耆垦区团（镇）应当采取保护和治理措施，维护和改善博斯腾湖水环境，
明示途径核对
-/
def check_a6f8fc744702_11 : Rule := ⟨"自治州、铁门关市、博斯腾湖周边各级人民政府、焉耆垦区团（镇）", .means, "采取", "保护和治理措施", "维护和改善博斯腾湖水环境"⟩
theorem rule_a6f8fc744702_11 (e : Evidence) :
    review check_a6f8fc744702_11 e = .met ↔ fulfilled check_a6f8fc744702_11 e :=
  met_iff check_a6f8fc744702_11 e
example : tests check_a6f8fc744702_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
