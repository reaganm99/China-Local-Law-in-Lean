import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文节选
第四条（节选）　开发区（园区）管理机构应当依照相关法律、法规，督促指导管理范围内企业履行工业固体废物污染环境防治责任，
遵照依据核对
-/
def check_eae65785ef36_4 : Rule := ⟨"开发区（园区）管理机构", .source, "依照", "相关法律、法规", "督促指导管理范围内企业履行工业固体废物污染环境防治责任"⟩
theorem rule_eae65785ef36_4 (e : Evidence) :
    review check_eae65785ef36_4 e = .met ↔ fulfilled check_eae65785ef36_4 e :=
  met_iff check_eae65785ef36_4 e
example : tests check_eae65785ef36_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第十七条（节选）　市、县（市、区）人民政府水行政主管部门应当根据水库生态保护需要，维持水库的合理水位，
遵照依据核对
-/
def check_63b72d68c5c6_17 : Rule := ⟨"市、县（市、区）人民政府水行政主管部门", .source, "根据", "水库生态保护需要", "维持水库的合理水位"⟩
theorem rule_63b72d68c5c6_17 (e : Evidence) :
    review check_63b72d68c5c6_17 e = .met ↔ fulfilled check_63b72d68c5c6_17 e :=
  met_iff check_63b72d68c5c6_17 e
example : tests check_63b72d68c5c6_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第九条（节选）　年度立法计划应当与立法规划项目库相衔接。
衔接关系核对
-/
def check_66c67b599b06_9 : Rule := ⟨"年度立法计划", .relation, "与", "立法规划项目库", "相衔接"⟩
theorem rule_66c67b599b06_9 (e : Evidence) :
    review check_66c67b599b06_9 e = .met ↔ fulfilled check_66c67b599b06_9 e :=
  met_iff check_66c67b599b06_9 e
example : tests check_66c67b599b06_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
