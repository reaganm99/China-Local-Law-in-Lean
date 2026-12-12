import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文节选
第十三条（节选）　装饰装修垃圾集中收运点和临时堆放点应当采取必要的防尘、防溢等措施，减少对周边环境的影响。
明示途径核对
-/
def check_06ea1a0f2454_13 : Rule := ⟨"装饰装修垃圾集中收运点和临时堆放点", .means, "采取", "必要的防尘、防溢等措施", "减少对周边环境的影响"⟩
theorem rule_06ea1a0f2454_13 (e : Evidence) :
    review check_06ea1a0f2454_13 e = .met ↔ fulfilled check_06ea1a0f2454_13 e :=
  met_iff check_06ea1a0f2454_13 e
example : tests check_06ea1a0f2454_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《漳州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754
原文节选
第九条（节选）　市、县（区）海绵城市建设主管部门应当依据海绵城市建设专项规划，将海绵城市年度建设任务纳入城市基础设施建设年度计划，
遵照依据核对
-/
def check_643663e2c9d1_9 : Rule := ⟨"市、县（区）海绵城市建设主管部门", .source, "依据", "海绵城市建设专项规划", "将海绵城市年度建设任务纳入城市基础设施建设年度计划"⟩
theorem rule_643663e2c9d1_9 (e : Evidence) :
    review check_643663e2c9d1_9 e = .met ↔ fulfilled check_643663e2c9d1_9 e :=
  met_iff check_643663e2c9d1_9 e
example : tests check_643663e2c9d1_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第九条（节选）　新建、改建、扩建建设项目，应当按照国家、省、市的标准与规划条件，配套建设生活垃圾分类收集、转运设施，
遵照依据核对
-/
def check_cbaa54626751_9 : Rule := ⟨"新建、改建、扩建建设项目，", .source, "按照", "国家、省、市的标准与规划条件", "配套建设生活垃圾分类收集、转运设施"⟩
theorem rule_cbaa54626751_9 (e : Evidence) :
    review check_cbaa54626751_9 e = .met ↔ fulfilled check_cbaa54626751_9 e :=
  met_iff check_cbaa54626751_9 e
example : tests check_cbaa54626751_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
