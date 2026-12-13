import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《浙江省乌溪江环境保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e23fd1d5b
原文节选
第三条（节选）　乌溪江环境保护实行生态保护与建设并重、污染预防和治理并举，
并重原则与两端核对
-/
def check_dd9aa989e981_3 : Rule :=
  ⟨"乌溪江环境保护实行", "生态保护", "建设", .equalWeight⟩
theorem rule_dd9aa989e981_3 (e : Evidence) :
    review check_dd9aa989e981_3 e = .matched ↔ confirmed check_dd9aa989e981_3 e :=
  matched_iff check_dd9aa989e981_3 e
example : tests check_dd9aa989e981_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《浙江省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176843db29103b1
原文节选
第三条（节选）　对见义勇为人员实行精神奖励、物质奖励和提供保障相结合的原则。
协同原则与两端核对
-/
def check_a218555e218d_3 : Rule :=
  ⟨"对见义勇为人员实行", "物质奖励", "提供保障", .combine⟩
theorem rule_a218555e218d_3 (e : Evidence) :
    review check_a218555e218d_3 e = .matched ↔ confirmed check_a218555e218d_3 e :=
  matched_iff check_a218555e218d_3 e
example : tests check_a218555e218d_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《浙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8
原文节选
第八条（节选）　省级地震监测台网和市、县级地震监测台网（站）建设、运行和维护的经费，按照事权与财权相统一的原则，
协同原则与两端核对
-/
def check_3c5f1e60fb23_8 : Rule :=
  ⟨"省级地震监测台网和市、县级地震监测台网（站）建设、运行和维护的经费，按照", "事权", "财权", .unify⟩
theorem rule_3c5f1e60fb23_8 (e : Evidence) :
    review check_3c5f1e60fb23_8 e = .matched ↔ confirmed check_3c5f1e60fb23_8 e :=
  matched_iff check_3c5f1e60fb23_8 e
example : tests check_3c5f1e60fb23_8 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
