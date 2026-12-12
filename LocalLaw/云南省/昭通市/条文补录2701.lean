import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《昭通市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f1313e96c7fa0
原文节选
第二十一条（节选）　县（市、区）人民政府应当根据乡村的实际，因地制宜制定乡村供排水规划，
遵照依据核对
-/
def check_27e85ef42534_21 : Rule := ⟨"县（市、区）人民政府", .source, "根据", "乡村的实际", "因地制宜制定乡村供排水规划"⟩
theorem rule_27e85ef42534_21 (e : Evidence) :
    review check_27e85ef42534_21 e = .met ↔ fulfilled check_27e85ef42534_21 e :=
  met_iff check_27e85ef42534_21 e
example : tests check_27e85ef42534_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第十条（节选）　市、县（市、区）人民政府应当根据老年人口分布、公共服务资源、养老服务需求等因素，将养老服务设施专项规划纳入国土空间规划，
遵照依据核对
-/
def check_0acd04453aeb_10 : Rule := ⟨"市、县（市、区）人民政府", .source, "根据", "老年人口分布、公共服务资源、养老服务需求等因素", "将养老服务设施专项规划纳入国土空间规划"⟩
theorem rule_0acd04453aeb_10 (e : Evidence) :
    review check_0acd04453aeb_10 e = .met ↔ fulfilled check_0acd04453aeb_10 e :=
  met_iff check_0acd04453aeb_10 e
example : tests check_0acd04453aeb_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
