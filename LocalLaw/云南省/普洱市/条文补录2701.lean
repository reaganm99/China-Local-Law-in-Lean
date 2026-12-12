import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文节选
第三十条（节选）　市、县（区）人民政府及其有关部门应当依照有关法律、法规建立本行政区域内文明行为数据归集制度。
遵照依据核对
-/
def check_0e8aec98c0c4_30 : Rule := ⟨"市、县（区）人民政府及其有关部门", .source, "依照", "有关法律、法规", "建立本行政区域内文明行为数据归集制度"⟩
theorem rule_0e8aec98c0c4_30 (e : Evidence) :
    review check_0e8aec98c0c4_30 e = .met ↔ fulfilled check_0e8aec98c0c4_30 e :=
  met_iff check_0e8aec98c0c4_30 e
example : tests check_0e8aec98c0c4_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《普洱市茶马古道文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b07090ef031ee
原文节选
第十二条（节选）　市、县（区）文化和旅游行政部门应当采取有效措施，收集属于茶马古道非物质文化遗产组成部分的代表性实物，
明示途径核对
-/
def check_a6f9c0e63912_12 : Rule := ⟨"市、县（区）文化和旅游行政部门", .means, "采取", "有效措施", "收集属于茶马古道非物质文化遗产组成部分的代表性实物"⟩
theorem rule_a6f9c0e63912_12 (e : Evidence) :
    review check_a6f9c0e63912_12 e = .met ↔ fulfilled check_a6f9c0e63912_12 e :=
  met_iff check_a6f9c0e63912_12 e
example : tests check_a6f9c0e63912_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
