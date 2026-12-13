import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文节选
第三条（节选）　本市坚持市场主导和政府引导相结合，
协同原则与两端核对
-/
def check_5fd4f1b8ea7f_3 : Rule :=
  ⟨"本市坚持", "市场主导", "政府引导", .combine⟩
theorem rule_5fd4f1b8ea7f_3 (e : Evidence) :
    review check_5fd4f1b8ea7f_3 e = .matched ↔ confirmed check_5fd4f1b8ea7f_3 e :=
  matched_iff check_5fd4f1b8ea7f_3 e
example : tests check_5fd4f1b8ea7f_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第二十四条（节选）　本市坚持政府与市场相结合，
协同原则与两端核对
-/
def check_96e70077625b_24 : Rule :=
  ⟨"本市坚持", "政府", "市场", .combine⟩
theorem rule_96e70077625b_24 (e : Evidence) :
    review check_96e70077625b_24 e = .matched ↔ confirmed check_96e70077625b_24 e :=
  matched_iff check_96e70077625b_24 e
example : tests check_96e70077625b_24 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《成都市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c
原文节选
第四条（节选）　坚持属地管理与分级负责相结合、文物本体保护与周边环境保护相结合、遗址保护与促进当地经济社会发展、改善民生相结合的原则。
协同原则与两端核对
-/
def check_0dc2fec6ae05_4 : Rule :=
  ⟨"坚持", "属地管理", "分级负责", .combine⟩
theorem rule_0dc2fec6ae05_4 (e : Evidence) :
    review check_0dc2fec6ae05_4 e = .matched ↔ confirmed check_0dc2fec6ae05_4 e :=
  matched_iff check_0dc2fec6ae05_4 e
example : tests check_0dc2fec6ae05_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文节选
第四条（节选）　本市开展数据工作遵循数据资源利用与权益保障并重、数据价值转化与安全保护并重、数据制度创新与依法监管并重的原则。
并重原则与两端核对
-/
def check_d102e837a934_4 : Rule :=
  ⟨"本市开展数据工作遵循", "数据资源利用", "权益保障", .equalWeight⟩
theorem rule_d102e837a934_4 (e : Evidence) :
    review check_d102e837a934_4 e = .matched ↔ confirmed check_d102e837a934_4 e :=
  matched_iff check_d102e837a934_4 e
example : tests check_d102e837a934_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文节选
第三条（节选）　文明行为促进工作应当坚持法治与德治相结合、倡导与治理相结合、自律与他律相结合、政府主导与社会共治相结合、奖励与惩戒相结合的原则，
协同原则与两端核对
-/
def check_fb6b8ec3676f_3 : Rule :=
  ⟨"文明行为促进工作应当坚持", "法治", "德治", .combine⟩
theorem rule_fb6b8ec3676f_3 (e : Evidence) :
    review check_fb6b8ec3676f_3 e = .matched ↔ confirmed check_fb6b8ec3676f_3 e :=
  matched_iff check_fb6b8ec3676f_3 e
example : tests check_fb6b8ec3676f_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《成都市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d798569f
原文节选
第三条（节选）　法制宣传教育工作应当全面规划、统一组织，实行经常教育与集中教育相结合、普及教育与重点教育相结合、宣传教育与法治实践相结合的原则。
协同原则与两端核对
-/
def check_f7b7ac4345d5_3 : Rule :=
  ⟨"法制宣传教育工作应当全面规划、统一组织，实行", "经常教育", "集中教育", .combine⟩
theorem rule_f7b7ac4345d5_3 (e : Evidence) :
    review check_f7b7ac4345d5_3 e = .matched ↔ confirmed check_f7b7ac4345d5_3 e :=
  matched_iff check_f7b7ac4345d5_3 e
example : tests check_f7b7ac4345d5_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
