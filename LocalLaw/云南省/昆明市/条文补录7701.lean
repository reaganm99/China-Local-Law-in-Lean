import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第四条（节选）　城市道路管理实行统一规划、管养并重、集中管理与分级负责相结合的原则。
协同原则与两端核对
-/
def check_683f3652a228_4 : Rule :=
  ⟨"城市道路管理实行", "集中管理", "分级负责", .combine⟩
theorem rule_683f3652a228_4 (e : Evidence) :
    review check_683f3652a228_4 e = .matched ↔ confirmed check_683f3652a228_4 e :=
  matched_iff check_683f3652a228_4 e
example : tests check_683f3652a228_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文节选
第四条（节选）　旅游业监察实行行政执法监察与社会监督相结合、监察与指导相结合、教育与处罚相结合的原则。
协同原则与两端核对
-/
def check_16951e37d460_4 : Rule :=
  ⟨"旅游业监察实行", "行政执法监察", "社会监督", .combine⟩
theorem rule_16951e37d460_4 (e : Evidence) :
    review check_16951e37d460_4 e = .matched ↔ confirmed check_16951e37d460_4 e :=
  matched_iff check_16951e37d460_4 e
example : tests check_16951e37d460_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第三条（节选）　保障老年人的合法权益，遵循政府主导、社会参与、全民行动、家庭保障与社会保障相结合、道德规范与法律约束相结合的原则，
协同原则与两端核对
-/
def check_5e3c948f57b0_3 : Rule :=
  ⟨"保障老年人的合法权益，遵循", "家庭保障", "社会保障", .combine⟩
theorem rule_5e3c948f57b0_3 (e : Evidence) :
    review check_5e3c948f57b0_3 e = .matched ↔ confirmed check_5e3c948f57b0_3 e :=
  matched_iff check_5e3c948f57b0_3 e
example : tests check_5e3c948f57b0_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
