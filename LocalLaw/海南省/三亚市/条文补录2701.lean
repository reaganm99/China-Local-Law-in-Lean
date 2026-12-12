import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《三亚市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187
原文节选
第十条（节选）　划定河道的管理范围，应当与划定生态保护红线、自然保护地等相衔接，
衔接关系核对
-/
def check_6dc159cc91c3_10 : Rule := ⟨"划定河道的管理范围，", .relation, "与", "划定生态保护红线、自然保护地等", "相衔接"⟩
theorem rule_6dc159cc91c3_10 (e : Evidence) :
    review check_6dc159cc91c3_10 e = .met ↔ fulfilled check_6dc159cc91c3_10 e :=
  met_iff check_6dc159cc91c3_10 e
example : tests check_6dc159cc91c3_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第六条（节选）　市、区人民政府应当通过卫生创建、卫生评比等多种形式，推进爱国卫生与基层治理工作融合，
明示途径核对
-/
def check_d457c7ee24ad_6 : Rule := ⟨"市、区人民政府", .means, "通过", "卫生创建、卫生评比等多种形式", "推进爱国卫生与基层治理工作融合"⟩
theorem rule_d457c7ee24ad_6 (e : Evidence) :
    review check_d457c7ee24ad_6 e = .met ↔ fulfilled check_d457c7ee24ad_6 e :=
  met_iff check_d457c7ee24ad_6 e
example : tests check_d457c7ee24ad_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文节选
第九条（节选）　建设工程需要安装电梯的，建设工程设计单位应当根据国家、本省相关规定和安全技术规范，合理设计电梯的数量、参数、位置以及电梯安装、运行所涉及的井道、底坑、机房等建筑结构，
遵照依据核对
-/
def check_c81e1785719e_9 : Rule := ⟨"建设工程需要安装电梯的，建设工程设计单位", .source, "根据", "国家、本省相关规定和安全技术规范", "合理设计电梯的数量、参数、位置以及电梯安装、运行所涉及的井道、底坑、机房等建筑结构"⟩
theorem rule_c81e1785719e_9 (e : Evidence) :
    review check_c81e1785719e_9 e = .met ↔ fulfilled check_c81e1785719e_9 e :=
  met_iff check_c81e1785719e_9 e
example : tests check_c81e1785719e_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第二条（节选）　常务委员会审议其职权范围内的立法、监督、重大事项决定、人事任免等议案，审议专项工作报告及其他事项，应当依照本规则进行。
遵照依据核对
-/
def check_5c7e6830570b_2 : Rule := ⟨"常务委员会审议其职权范围内的立法、监督、重大事项决定、人事任免等议案，审议专项工作报告及其他事项，", .source, "依照", "本规则", "进行"⟩
theorem rule_5c7e6830570b_2 (e : Evidence) :
    review check_5c7e6830570b_2 e = .met ↔ fulfilled check_5c7e6830570b_2 e :=
  met_iff check_5c7e6830570b_2 e
example : tests check_5c7e6830570b_2 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
