import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第二十四条（节选）　分类投放的生活垃圾应当按照规定分类收集、分类运输、分类处置。
遵照依据核对
-/
def check_8aaffd0a314c_24 : Rule := ⟨"分类投放的生活垃圾", .source, "按照", "规定分类", "收集、分类运输、分类处置"⟩
theorem rule_8aaffd0a314c_24 (e : Evidence) :
    review check_8aaffd0a314c_24 e = .met ↔ fulfilled check_8aaffd0a314c_24 e :=
  met_iff check_8aaffd0a314c_24 e
example : tests check_8aaffd0a314c_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第九条（节选）　市、县（区）人民政府城乡规划主管部门应当依据城市总体规划编制地下综合管廊建设规划。
遵照依据核对
-/
def check_66e083786c55_9 : Rule := ⟨"市、县（区）人民政府城乡规划主管部门", .source, "依据", "城市总体规划", "编制地下综合管廊建设规划"⟩
theorem rule_66e083786c55_9 (e : Evidence) :
    review check_66e083786c55_9 e = .met ↔ fulfilled check_66e083786c55_9 e :=
  met_iff check_66e083786c55_9 e
example : tests check_66e083786c55_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第七条（节选）　市、县（区）旅游行政主管部门应当按照国民经济和社会发展规划的要求以及国土空间规划的布局，组织编制本行政区域旅游发展规划，
遵照依据核对
-/
def check_d62a4ddcdbe3_7 : Rule := ⟨"市、县（区）旅游行政主管部门", .source, "按照", "国民经济和社会发展规划的要求以及国土空间规划的布局", "组织编制本行政区域旅游发展规划"⟩
theorem rule_d62a4ddcdbe3_7 (e : Evidence) :
    review check_d62a4ddcdbe3_7 e = .met ↔ fulfilled check_d62a4ddcdbe3_7 e :=
  met_iff check_d62a4ddcdbe3_7 e
example : tests check_d62a4ddcdbe3_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
