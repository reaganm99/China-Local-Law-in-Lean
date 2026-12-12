import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第六十一条（节选）　市人民代表大会法制委员会和常务委员会法制工作机构应当按照规定，将审查、研究情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈，
遵照依据核对
-/
def check_ccda66aa0b63_61 : Rule := ⟨"市人民代表大会法制委员会和常务委员会法制工作机构", .source, "按照", "规定", "将审查、研究情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈"⟩
theorem rule_ccda66aa0b63_61 (e : Evidence) :
    review check_ccda66aa0b63_61 e = .met ↔ fulfilled check_ccda66aa0b63_61 e :=
  met_iff check_ccda66aa0b63_61 e
example : tests check_ccda66aa0b63_61 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第三十条（节选）　市、县（区）人民政府应当根据文物保护需要，对董志塬区域内南佐遗址、北石窟寺、肖金塔等不可移动文物，
遵照依据核对
-/
def check_56798317ad8d_30 : Rule := ⟨"市、县（区）人民政府", .source, "根据", "文物保护需要", "对董志塬区域内南佐遗址、北石窟寺、肖金塔等不可移动文物"⟩
theorem rule_56798317ad8d_30 (e : Evidence) :
    review check_56798317ad8d_30 e = .met ↔ fulfilled check_56798317ad8d_30 e :=
  met_iff check_56798317ad8d_30 e
example : tests check_56798317ad8d_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
