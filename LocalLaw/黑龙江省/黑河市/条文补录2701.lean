import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第二十三条（节选）　起草单位应当按照立法计划作出起草进度安排。
遵照依据核对
-/
def check_d1e809aaf680_23 : Rule := ⟨"起草单位", .source, "按照", "立法计划作出起草进度", "安排"⟩
theorem rule_d1e809aaf680_23 (e : Evidence) :
    review check_d1e809aaf680_23 e = .met ↔ fulfilled check_d1e809aaf680_23 e :=
  met_iff check_d1e809aaf680_23 e
example : tests check_d1e809aaf680_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第七十条（节选）　有关专门委员会和常务委员会工作机构应当按照规定要求，将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈，
遵照依据核对
-/
def check_d1e809aaf680_70 : Rule := ⟨"有关专门委员会和常务委员会工作机构", .source, "按照", "规定要求", "将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈"⟩
theorem rule_d1e809aaf680_70 (e : Evidence) :
    review check_d1e809aaf680_70 e = .met ↔ fulfilled check_d1e809aaf680_70 e :=
  met_iff check_d1e809aaf680_70 e
example : tests check_d1e809aaf680_70 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第七十七条（节选）　对地方性法规、规章和其他规范性文件，制定机关应当根据维护法制统一的原则和改革发展的需要进行清理。
遵照依据核对
-/
def check_d1e809aaf680_77 : Rule := ⟨"对地方性法规、规章和其他规范性文件，制定机关", .source, "根据", "维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_d1e809aaf680_77 (e : Evidence) :
    review check_d1e809aaf680_77 e = .met ↔ fulfilled check_d1e809aaf680_77 e :=
  met_iff check_d1e809aaf680_77 e
example : tests check_d1e809aaf680_77 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
