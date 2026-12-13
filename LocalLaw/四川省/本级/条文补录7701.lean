import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《四川省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7533746815cf
原文节选
第四条（节选）　交通运输综合行政执法坚持执法与服务、管理与疏导相结合，
协同原则与两端核对
-/
def check_97e1d47f77c0_4 : Rule :=
  ⟨"交通运输综合行政执法坚持", "管理", "疏导", .combine⟩
theorem rule_97e1d47f77c0_4 (e : Evidence) :
    review check_97e1d47f77c0_4 e = .matched ↔ confirmed check_97e1d47f77c0_4 e :=
  matched_iff check_97e1d47f77c0_4 e
example : tests check_97e1d47f77c0_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《四川省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601734c16c8eb1b45
原文节选
第二十条（节选）　行政机关对企业实施行政处罚，应当坚持处罚与教育相结合，
协同原则与两端核对
-/
def check_858059421c4d_20 : Rule :=
  ⟨"行政机关对企业实施行政处罚，应当坚持", "处罚", "教育", .combine⟩
theorem rule_858059421c4d_20 (e : Evidence) :
    review check_858059421c4d_20 e = .matched ↔ confirmed check_858059421c4d_20 e :=
  matched_iff check_858059421c4d_20 e
example : tests check_858059421c4d_20 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第三十九条（节选）　应当遵循市场导向和政府引导相结合的原则，
协同原则与两端核对
-/
def check_f0cd6d75015f_39 : Rule :=
  ⟨"应当遵循", "市场导向", "政府引导", .combine⟩
theorem rule_f0cd6d75015f_39 (e : Evidence) :
    review check_f0cd6d75015f_39 e = .matched ↔ confirmed check_f0cd6d75015f_39 e :=
  matched_iff check_f0cd6d75015f_39 e
example : tests check_f0cd6d75015f_39 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第三条（节选）　发展旅游业应当以社会主义核心价值观为引领，遵循社会效益、经济效益和生态效益相统一的原则，
协同原则与两端核对
-/
def check_c49cfdfca5ba_3 : Rule :=
  ⟨"发展旅游业应当以社会主义核心价值观为引领，遵循", "经济效益", "生态效益", .unify⟩
theorem rule_c49cfdfca5ba_3 (e : Evidence) :
    review check_c49cfdfca5ba_3 e = .matched ↔ confirmed check_c49cfdfca5ba_3 e :=
  matched_iff check_c49cfdfca5ba_3 e
example : tests check_c49cfdfca5ba_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第三条（节选）　沱江流域水生态环境保护应当以全流域水质稳定达到水生态环境质量标准为主要目标，坚持经济社会发展与水环境承载能力相协调，
协同原则与两端核对
-/
def check_faf4e3e98b56_3 : Rule :=
  ⟨"沱江流域水生态环境保护应当以全流域水质稳定达到水生态环境质量标准为主要目标，坚持", "经济社会发展", "水环境承载能力", .coordinate⟩
theorem rule_faf4e3e98b56_3 (e : Evidence) :
    review check_faf4e3e98b56_3 e = .matched ↔ confirmed check_faf4e3e98b56_3 e :=
  matched_iff check_faf4e3e98b56_3 e
example : tests check_faf4e3e98b56_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第三十六条（节选）　绿化资金来源，实行国家扶持和自筹相结合的原则。
协同原则与两端核对
-/
def check_1da57659e7a6_36 : Rule :=
  ⟨"绿化资金来源，实行", "国家扶持", "自筹", .combine⟩
theorem rule_1da57659e7a6_36 (e : Evidence) :
    review check_1da57659e7a6_36 e = .matched ↔ confirmed check_1da57659e7a6_36 e :=
  matched_iff check_1da57659e7a6_36 e
example : tests check_1da57659e7a6_36 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第三条（节选）　防震减灾工作，实行预防为主、防御与救助相结合的方针。
协同原则与两端核对
-/
def check_e6dde9287e30_3 : Rule :=
  ⟨"防震减灾工作，实行", "防御", "救助", .combine⟩
theorem rule_e6dde9287e30_3 (e : Evidence) :
    review check_e6dde9287e30_3 e = .matched ↔ confirmed check_e6dde9287e30_3 e :=
  matched_iff check_e6dde9287e30_3 e
example : tests check_e6dde9287e30_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
