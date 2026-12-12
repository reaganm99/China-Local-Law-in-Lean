import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第二十七条（节选）　对农村黑臭水体，应当根据污染状况，综合分析黑臭成因，
遵照依据核对
-/
def check_d2161f2e7789_27 : Rule := ⟨"对农村黑臭水体，", .source, "根据", "污染状况", "综合分析黑臭成因"⟩
theorem rule_d2161f2e7789_27 (e : Evidence) :
    review check_d2161f2e7789_27 e = .met ↔ fulfilled check_d2161f2e7789_27 e :=
  met_iff check_d2161f2e7789_27 e
example : tests check_d2161f2e7789_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第三十六条（节选）　县（市、区）人民政府应当采用财政补贴等措施支持农村集体组织、农民专业合作经济组织、企业等开展秸杆收集、贮存、运输和综合利用服务。
明示途径核对
-/
def check_d2161f2e7789_36 : Rule := ⟨"县（市、区）人民政府", .means, "采用", "财政补贴等措施", "支持农村集体组织、农民专业合作经济组织、企业等开展秸杆收集、贮存、运输和综合利用服务"⟩
theorem rule_d2161f2e7789_36 (e : Evidence) :
    review check_d2161f2e7789_36 e = .met ↔ fulfilled check_d2161f2e7789_36 e :=
  met_iff check_d2161f2e7789_36 e
example : tests check_d2161f2e7789_36 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文节选
第十条（节选）　城市新建、改建、扩建住宅小区、公共建筑、公共场所等建设项目，应当按照国家、山西省有关标准和规划设计条件，配套建设城市生活垃圾分类收集设施，
遵照依据核对
-/
def check_fd6de7a768f1_10 : Rule := ⟨"城市新建、改建、扩建住宅小区、公共建筑、公共场所等建设项目，", .source, "按照", "国家、山西省有关标准和规划设计条件", "配套建设城市生活垃圾分类收集设施"⟩
theorem rule_fd6de7a768f1_10 (e : Evidence) :
    review check_fd6de7a768f1_10 e = .met ↔ fulfilled check_fd6de7a768f1_10 e :=
  met_iff check_fd6de7a768f1_10 e
example : tests check_fd6de7a768f1_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第十二条（节选）　市、区域内县级人民政府应当采取禁牧封育、退耕还林还草、植树造林、水土保持、河湖沟坝整治等措施，提升植被覆盖率，
明示途径核对
-/
def check_0653bb47e2a6_12 : Rule := ⟨"市、区域内县级人民政府", .means, "采取", "禁牧封育、退耕还林还草、植树造林、水土保持、河湖沟坝整治等措施", "提升植被覆盖率"⟩
theorem rule_0653bb47e2a6_12 (e : Evidence) :
    review check_0653bb47e2a6_12 e = .met ↔ fulfilled check_0653bb47e2a6_12 e :=
  met_iff check_0653bb47e2a6_12 e
example : tests check_0653bb47e2a6_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文节选
第十条（节选）　市、县（市、区）人民政府应当采取措施，调整能源结构，
明示途径核对
-/
def check_80641606b31d_10 : Rule := ⟨"市、县（市、区）人民政府", .means, "采取", "措施", "调整能源结构"⟩
theorem rule_80641606b31d_10 (e : Evidence) :
    review check_80641606b31d_10 e = .met ↔ fulfilled check_80641606b31d_10 e :=
  met_iff check_80641606b31d_10 e
example : tests check_80641606b31d_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文节选
第十八条（节选）　存放煤炭、煤矸石、煤渣、煤灰等物料，应当采取防燃措施，防止大气污染。
明示途径核对
-/
def check_80641606b31d_18 : Rule := ⟨"存放煤炭、煤矸石、煤渣、煤灰等物料，", .means, "采取", "防燃措施", "防止大气污染"⟩
theorem rule_80641606b31d_18 (e : Evidence) :
    review check_80641606b31d_18 e = .met ↔ fulfilled check_80641606b31d_18 e :=
  met_iff check_80641606b31d_18 e
example : tests check_80641606b31d_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
