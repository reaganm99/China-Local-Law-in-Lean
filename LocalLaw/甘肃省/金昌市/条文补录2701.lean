import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《金昌市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8
原文节选
第十三条（节选）　农业农村、生态环境、住建、水利、卫生健康等部门应当按照职责分工，对乡村生活污水、生活垃圾、畜禽粪污、农业废弃物处理和卫生厕所等乡村清洁设施的运行管护进行技术指导和监督检查。
遵照依据核对
-/
def check_5a0cacbf064b_13 : Rule := ⟨"农业农村、生态环境、住建、水利、卫生健康等部门", .source, "按照", "职责分工", "对乡村生活污水、生活垃圾、畜禽粪污、农业废弃物处理和卫生厕所等乡村清洁设施的运行管护进行技术指导和监督检查"⟩
theorem rule_5a0cacbf064b_13 (e : Evidence) :
    review check_5a0cacbf064b_13 e = .met ↔ fulfilled check_5a0cacbf064b_13 e :=
  met_iff check_5a0cacbf064b_13 e
example : tests check_5a0cacbf064b_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第十条（节选）　新建、扩建、改建的市政公用设施建设工程，建设单位应当按照城市总体规划确定的市政公用设施项目进行配套建设，
遵照依据核对
-/
def check_cf855e6c3864_10 : Rule := ⟨"新建、扩建、改建的市政公用设施建设工程，建设单位", .source, "按照", "城市总体规划", "确定的市政公用设施项目进行配套建设"⟩
theorem rule_cf855e6c3864_10 (e : Evidence) :
    review check_cf855e6c3864_10 e = .met ↔ fulfilled check_cf855e6c3864_10 e :=
  met_iff check_cf855e6c3864_10 e
example : tests check_cf855e6c3864_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
