import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第十一条（节选）　市、县（市、区）人民政府应当结合经济社会发展实际和自然条件，因地制宜地确定农村生活垃圾的投放、收集、运输和处置分类管理模式，
结合情形核对
-/
def check_7f6cc3eec192_11 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "结合", "经济社会发展实际和自然条件", "因地制宜地确定农村生活垃圾的投放、收集、运输和处置分类管理模式"⟩
theorem rule_7f6cc3eec192_11 (e : Evidence) :
    review check_7f6cc3eec192_11 e = .met ↔ fulfilled check_7f6cc3eec192_11 e :=
  met_iff check_7f6cc3eec192_11 e
example : tests check_7f6cc3eec192_11 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第三条（节选）　制定地方性法规应当依照法定的权限和程序，从本市的具体情况和实际需要出发，
遵照依据核对
-/
def check_c51bdda93d44_3 : Rule := ⟨"制定地方性法规", .source, "依照", "法定的权限和程序", "从本市的具体情况和实际需要出发"⟩
theorem rule_c51bdda93d44_3 (e : Evidence) :
    review check_c51bdda93d44_3 e = .met ↔ fulfilled check_c51bdda93d44_3 e :=
  met_iff check_c51bdda93d44_3 e
example : tests check_c51bdda93d44_3 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第七条（节选）　年度立法计划应当与立法规划相衔接，
衔接关系核对
-/
def check_c51bdda93d44_7 : Rule := ⟨"年度立法计划", .relation, "与", "立法规划", "相衔接"⟩
theorem rule_c51bdda93d44_7 (e : Evidence) :
    review check_c51bdda93d44_7 e = .met ↔ fulfilled check_c51bdda93d44_7 e :=
  met_iff check_c51bdda93d44_7 e
example : tests check_c51bdda93d44_7 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第二十八条（节选）　宜春明月山管委会应当采取技术培训、资金扶持等措施，提高参与景区旅游产业的村（居）民的职业技能和创业能力。
明示途径核对
-/
def check_18a097ee3813_28 : Rule := ⟨"宜春明月山管委会", .means, "采取", "技术培训、资金扶持等措施", "提高参与景区旅游产业的村（居）民的职业技能和创业能力"⟩
theorem rule_18a097ee3813_28 (e : Evidence) :
    review check_18a097ee3813_28 e = .met ↔ fulfilled check_18a097ee3813_28 e :=
  met_iff check_18a097ee3813_28 e
example : tests check_18a097ee3813_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
