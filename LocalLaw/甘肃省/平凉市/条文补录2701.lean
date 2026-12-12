import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第六十条（节选）　市人民政府制定政府规章，应当依据立法法的相关规定执行。
遵照依据核对
-/
def check_3b295c1678ae_60 : Rule := ⟨"市人民政府制定政府规章，", .source, "依据", "立法法的相关规定", "执行"⟩
theorem rule_3b295c1678ae_60 (e : Evidence) :
    review check_3b295c1678ae_60 e = .met ↔ fulfilled check_3b295c1678ae_60 e :=
  met_iff check_3b295c1678ae_60 e
example : tests check_3b295c1678ae_60 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第六十八条（节选）　市人民代表大会专门委员会、常务委员会工作机构应当按照规定要求，将审查、研究情况向提出审查建议的国家机关、社会团体、企事业组织以及公民反馈，
遵照依据核对
-/
def check_3b295c1678ae_68 : Rule := ⟨"市人民代表大会专门委员会、常务委员会工作机构", .source, "按照", "规定要求", "将审查、研究情况向提出审查建议的国家机关、社会团体、企事业组织以及公民反馈"⟩
theorem rule_3b295c1678ae_68 (e : Evidence) :
    review check_3b295c1678ae_68 e = .met ↔ fulfilled check_3b295c1678ae_68 e :=
  met_iff check_3b295c1678ae_68 e
example : tests check_3b295c1678ae_68 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
