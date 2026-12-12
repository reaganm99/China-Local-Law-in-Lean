import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文节选
第十一条（节选）　县级以上人民政府环境保护、建设（规划）、卫生等行政主管部门应当按照职责分工，对乡村卫生厕所、垃圾和污水处理等乡村清洁设施运行、管护进行技术指导和监督检查。
遵照依据核对
-/
def check_72bb4eca39cd_11 : Rule := ⟨"县级以上人民政府环境保护、建设（规划）、卫生等行政主管部门", .source, "按照", "职责分工", "对乡村卫生厕所、垃圾和污水处理等乡村清洁设施运行、管护进行技术指导和监督检查"⟩
theorem rule_72bb4eca39cd_11 (e : Evidence) :
    review check_72bb4eca39cd_11 e = .met ↔ fulfilled check_72bb4eca39cd_11 e :=
  met_iff check_72bb4eca39cd_11 e
example : tests check_72bb4eca39cd_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第七十七条（节选）　对地方性法规、自治条例和单行条例、规章和其他规范性文件，制定机关应当根据维护法制统一的原则和改革发展的需要进行清理。
遵照依据核对
-/
def check_0c4bde179be1_77 : Rule := ⟨"对地方性法规、自治条例和单行条例、规章和其他规范性文件，制定机关", .source, "根据", "维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_0c4bde179be1_77 (e : Evidence) :
    review check_0c4bde179be1_77 e = .met ↔ fulfilled check_0c4bde179be1_77 e :=
  met_iff check_0c4bde179be1_77 e
example : tests check_0c4bde179be1_77 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第十五条（节选）　制定食品安全地方标准，应当依据食品安全风险评估结果，参照相关国际和国家食品安全标准，
遵照依据核对
-/
def check_17b6ffb4d880_15 : Rule := ⟨"制定食品安全地方标准，", .source, "依据", "食品安全风险评估结果", "参照相关国际和国家食品安全标准"⟩
theorem rule_17b6ffb4d880_15 (e : Evidence) :
    review check_17b6ffb4d880_15 e = .met ↔ fulfilled check_17b6ffb4d880_15 e :=
  met_iff check_17b6ffb4d880_15 e
example : tests check_17b6ffb4d880_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
