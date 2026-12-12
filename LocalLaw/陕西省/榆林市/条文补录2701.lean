import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第六十七条（节选）　市人民政府年度立法计划中涉及的地方性法规项目应当与市人民代表大会常务委员会的立法规划、年度立法计划相衔接。
衔接关系核对
-/
def check_ddab9aed31ca_67 : Rule := ⟨"市人民政府年度立法计划中涉及的地方性法规项目", .relation, "与", "市人民代表大会常务委员会的立法规划、年度立法计划", "相衔接"⟩
theorem rule_ddab9aed31ca_67 (e : Evidence) :
    review check_ddab9aed31ca_67 e = .met ↔ fulfilled check_ddab9aed31ca_67 e :=
  met_iff check_ddab9aed31ca_67 e
example : tests check_ddab9aed31ca_67 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第七十九条（节选）　市人民代表大会法制委员会、有关的委员会、常务委员会法制工作委员会应当按照规定要求，将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈，
遵照依据核对
-/
def check_ddab9aed31ca_79 : Rule := ⟨"市人民代表大会法制委员会、有关的委员会、常务委员会法制工作委员会", .source, "按照", "规定要求", "将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈"⟩
theorem rule_ddab9aed31ca_79 (e : Evidence) :
    review check_ddab9aed31ca_79 e = .met ↔ fulfilled check_ddab9aed31ca_79 e :=
  met_iff check_ddab9aed31ca_79 e
example : tests check_ddab9aed31ca_79 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第八十一条（节选）　对市地方性法规、市人民政府规章和其他规范性文件，制定机关应当根据维护法制统一的原则和改革发展的需要进行清理。
遵照依据核对
-/
def check_ddab9aed31ca_81 : Rule := ⟨"对市地方性法规、市人民政府规章和其他规范性文件，制定机关", .source, "根据", "维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_ddab9aed31ca_81 (e : Evidence) :
    review check_ddab9aed31ca_81 e = .met ↔ fulfilled check_ddab9aed31ca_81 e :=
  met_iff check_ddab9aed31ca_81 e
example : tests check_ddab9aed31ca_81 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第二十八条（节选）　市、县（市、区）、镇（乡）人民政府应当采取措施减少垃圾产生，
明示途径核对
-/
def check_58291c31fa99_28 : Rule := ⟨"市、县（市、区）、镇（乡）人民政府", .means, "采取", "措施", "减少垃圾产生"⟩
theorem rule_58291c31fa99_28 (e : Evidence) :
    review check_58291c31fa99_28 e = .met ↔ fulfilled check_58291c31fa99_28 e :=
  met_iff check_58291c31fa99_28 e
example : tests check_58291c31fa99_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
