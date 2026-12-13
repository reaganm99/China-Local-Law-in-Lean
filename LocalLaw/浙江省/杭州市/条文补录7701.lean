import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第三条（节选）　农村公路发展遵循政府主导、社会参与、分级负责、分类管理、统筹融合、因地制宜、保护环境和建管养运并重的原则。
并重原则与两端核对
-/
def check_70255d153d62_3 : Rule :=
  ⟨"农村公路发展遵循", "保护环境", "建管养运", .equalWeight⟩
theorem rule_70255d153d62_3 (e : Evidence) :
    review check_70255d153d62_3 e = .matched ↔ confirmed check_70255d153d62_3 e :=
  matched_iff check_70255d153d62_3 e
example : tests check_70255d153d62_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第三条（节选）　安全生产监督管理实行属地管理和分级管理相结合的原则。
协同原则与两端核对
-/
def check_818fff0eb814_3 : Rule :=
  ⟨"安全生产监督管理实行", "属地管理", "分级管理", .combine⟩
theorem rule_818fff0eb814_3 (e : Evidence) :
    review check_818fff0eb814_3 e = .matched ↔ confirmed check_818fff0eb814_3 e :=
  matched_iff check_818fff0eb814_3 e
example : tests check_818fff0eb814_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文节选
第三条（节选）　文明行为促进工作应当坚持教育引导与实践养成相结合、积极倡导与有效治理相结合、法治与德治相结合的原则，
协同原则与两端核对
-/
def check_6f77528500ac_3 : Rule :=
  ⟨"文明行为促进工作应当坚持", "教育引导", "实践养成", .combine⟩
theorem rule_6f77528500ac_3 (e : Evidence) :
    review check_6f77528500ac_3 e = .matched ↔ confirmed check_6f77528500ac_3 e :=
  matched_iff check_6f77528500ac_3 e
example : tests check_6f77528500ac_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第二十五条（节选）　市人民政府按照财政事权与支出责任相适应的原则，
协同原则与两端核对
-/
def check_d85438399aa2_25 : Rule :=
  ⟨"市人民政府按照", "财政事权", "支出责任", .adapt⟩
theorem rule_d85438399aa2_25 (e : Evidence) :
    review check_d85438399aa2_25 e = .matched ↔ confirmed check_d85438399aa2_25 e :=
  matched_iff check_d85438399aa2_25 e
example : tests check_d85438399aa2_25 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
