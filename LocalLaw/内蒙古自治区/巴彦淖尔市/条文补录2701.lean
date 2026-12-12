import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第三十条（节选）　市、旗县区人民政府应当采取措施，严格控制地下水超采地区开采地下水。
明示途径核对
-/
def check_48e279dddc45_30 : Rule := ⟨"市、旗县区人民政府", .means, "采取", "措施", "严格控制地下水超采地区开采地下水"⟩
theorem rule_48e279dddc45_30 (e : Evidence) :
    review check_48e279dddc45_30 e = .met ↔ fulfilled check_48e279dddc45_30 e :=
  met_iff check_48e279dddc45_30 e
example : tests check_48e279dddc45_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市农田灌溉用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59
原文节选
第九条（节选）　市、旗县区人民政府水行政主管部门应当按照分级管理权限，对依法纳入取水许可管理的取用水户，
遵照依据核对
-/
def check_9230279037de_9 : Rule := ⟨"市、旗县区人民政府水行政主管部门", .source, "按照", "分级管理权限", "对依法纳入取水许可管理的取用水户"⟩
theorem rule_9230279037de_9 (e : Evidence) :
    review check_9230279037de_9 e = .met ↔ fulfilled check_9230279037de_9 e :=
  met_iff check_9230279037de_9 e
example : tests check_9230279037de_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
