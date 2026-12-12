import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《宣城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a35315953e7
原文节选
第八条（节选）　市、县（市、区）人民政府以及有关部门，乡镇人民政府、街道办事处、村民委员会、居民委员会、业主委员会、物业服务企业、相关行业协会、动物保护组织、学校应当通过多种形式，开展依法养犬、文明养犬、狂犬病防治知识宣传教育。
明示途径核对
-/
def check_0785eb40962d_8 : Rule := ⟨"市、县（市、区）人民政府以及有关部门，乡镇人民政府、街道办事处、村民委员会、居民委员会、业主委员会、物业服务企业、相关行业协会、动物保护组织、学校", .means, "通过", "多种形式", "开展依法养犬、文明养犬、狂犬病防治知识宣传教育"⟩
theorem rule_0785eb40962d_8 (e : Evidence) :
    review check_0785eb40962d_8 e = .met ↔ fulfilled check_0785eb40962d_8 e :=
  met_iff check_0785eb40962d_8 e
example : tests check_0785eb40962d_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
