import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第八条（节选）　市、县（市、区）人民政府应当根据老年人口分布、公共服务资源、养老服务需求等因素，将养老服务设施专项规划纳入国土空间规划，
遵照依据核对
-/
def check_a71f237d9f2d_8 : Rule := ⟨"市、县（市、区）人民政府", .source, "根据", "老年人口分布、公共服务资源、养老服务需求等因素", "将养老服务设施专项规划纳入国土空间规划"⟩
theorem rule_a71f237d9f2d_8 (e : Evidence) :
    review check_a71f237d9f2d_8 e = .met ↔ fulfilled check_a71f237d9f2d_8 e :=
  met_iff check_a71f237d9f2d_8 e
example : tests check_a71f237d9f2d_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第十二条（节选）　市、县（市、区）人民政府应当通过投资建设、资金补助、购买服务等方式，建立健全居家和社区养老服务体系。
明示途径核对
-/
def check_a71f237d9f2d_12 : Rule := ⟨"市、县（市、区）人民政府", .means, "通过", "投资建设、资金补助、购买服务等方式", "建立健全居家和社区养老服务体系"⟩
theorem rule_a71f237d9f2d_12 (e : Evidence) :
    review check_a71f237d9f2d_12 e = .met ↔ fulfilled check_a71f237d9f2d_12 e :=
  met_iff check_a71f237d9f2d_12 e
example : tests check_a71f237d9f2d_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第四十二条（节选）　财政、审计部门应当按照有关规定，对政府设立的养老服务机构的财务状况和其他养老服务机构接受的政府补贴、补助资金使用情况进行监督、检查。
遵照依据核对
-/
def check_a71f237d9f2d_42 : Rule := ⟨"财政、审计部门", .source, "按照", "有关规定", "对政府设立的养老服务机构的财务状况和其他养老服务机构接受的政府补贴、补助资金使用情况进行监督、检查"⟩
theorem rule_a71f237d9f2d_42 (e : Evidence) :
    review check_a71f237d9f2d_42 e = .met ↔ fulfilled check_a71f237d9f2d_42 e :=
  met_iff check_a71f237d9f2d_42 e
example : tests check_a71f237d9f2d_42 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《保山市昌宁田园城市保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
原文节选
第八条（节选）　昌宁田园城市保护规划应当与昌宁县城市总体规划、土地利用总体规划、林地保护规划、水资源综合利用规划等规划相衔接，
衔接关系核对
-/
def check_d7ca7bd1ef78_8 : Rule := ⟨"昌宁田园城市保护规划", .relation, "与", "昌宁县城市总体规划、土地利用总体规划、林地保护规划、水资源综合利用规划等规划", "相衔接"⟩
theorem rule_d7ca7bd1ef78_8 (e : Evidence) :
    review check_d7ca7bd1ef78_8 e = .met ↔ fulfilled check_d7ca7bd1ef78_8 e :=
  met_iff check_d7ca7bd1ef78_8 e
example : tests check_d7ca7bd1ef78_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《保山市昌宁田园城市保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
原文节选
第十二条（节选）　昌宁县人民政府，田园镇、漭水镇人民政府应当结合当地的山水田园特点，统一布局城镇和村庄建筑风格，
结合情形核对
-/
def check_d7ca7bd1ef78_12 : Rule := ⟨"昌宁县人民政府，田园镇、漭水镇人民政府", .circumstance, "结合", "当地的山水田园特点", "统一布局城镇和村庄建筑风格"⟩
theorem rule_d7ca7bd1ef78_12 (e : Evidence) :
    review check_d7ca7bd1ef78_12 e = .met ↔ fulfilled check_d7ca7bd1ef78_12 e :=
  met_iff check_d7ca7bd1ef78_12 e
example : tests check_d7ca7bd1ef78_12 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
