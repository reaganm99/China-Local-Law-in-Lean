import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第四十条（节选）　发展改革、生态环境、工业信息化、市场监督管理、科学技术等有关部门应当采取措施，指导企业进行碳排放权交易，
明示途径核对
-/
def check_5f37970b3d5d_40 : Rule := ⟨"发展改革、生态环境、工业信息化、市场监督管理、科学技术等有关部门", .means, "采取", "措施", "指导企业进行碳排放权交易"⟩
theorem rule_5f37970b3d5d_40 (e : Evidence) :
    review check_5f37970b3d5d_40 e = .met ↔ fulfilled check_5f37970b3d5d_40 e :=
  met_iff check_5f37970b3d5d_40 e
example : tests check_5f37970b3d5d_40 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第十九条（节选）　运输水产品，应当采取有效措施，防止沿途滴漏。
明示途径核对
-/
def check_da9342de2aa1_19 : Rule := ⟨"运输水产品，", .means, "采取", "有效措施", "防止沿途滴漏"⟩
theorem rule_da9342de2aa1_19 (e : Evidence) :
    review check_da9342de2aa1_19 e = .met ↔ fulfilled check_da9342de2aa1_19 e :=
  met_iff check_da9342de2aa1_19 e
example : tests check_da9342de2aa1_19 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
