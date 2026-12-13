import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第四条（节选）　发展旅游业应当坚持旅游资源合理开发、利用与保护相结合，
协同原则与两端核对
-/
def check_d1eefdaebe9d_4 : Rule :=
  ⟨"发展旅游业应当坚持", "利用", "保护", .combine⟩
theorem rule_d1eefdaebe9d_4 (e : Evidence) :
    review check_d1eefdaebe9d_4 e = .matched ↔ confirmed check_d1eefdaebe9d_4 e :=
  matched_iff check_d1eefdaebe9d_4 e
example : tests check_d1eefdaebe9d_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《山西省禁止公共场所随地吐痰的规定》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a8566ac02b4
原文节选
第四条（节选）　治理公共场所随地吐痰，应当坚持教育、引导与处罚相结合，
协同原则与两端核对
-/
def check_9e62fb888857_4 : Rule :=
  ⟨"治理公共场所随地吐痰，应当坚持", "引导", "处罚", .combine⟩
theorem rule_9e62fb888857_4 (e : Evidence) :
    review check_9e62fb888857_4 e = .matched ↔ confirmed check_9e62fb888857_4 e :=
  matched_iff check_9e62fb888857_4 e
example : tests check_9e62fb888857_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第三条（节选）　禁毒工作坚持教育和惩治相结合的原则，
协同原则与两端核对
-/
def check_71629d58bdc4_3 : Rule :=
  ⟨"禁毒工作坚持", "教育", "惩治", .combine⟩
theorem rule_71629d58bdc4_3 (e : Evidence) :
    review check_71629d58bdc4_3 e = .matched ↔ confirmed check_71629d58bdc4_3 e :=
  matched_iff check_71629d58bdc4_3 e
example : tests check_71629d58bdc4_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第四条（节选）　见义勇为人员的保护和奖励工作，坚持精神鼓励、物质奖励和社会保障相结合的原则。
协同原则与两端核对
-/
def check_bc1593e02c5e_4 : Rule :=
  ⟨"见义勇为人员的保护和奖励工作，坚持", "物质奖励", "社会保障", .combine⟩
theorem rule_bc1593e02c5e_4 (e : Evidence) :
    review check_bc1593e02c5e_4 e = .matched ↔ confirmed check_bc1593e02c5e_4 e :=
  matched_iff check_bc1593e02c5e_4 e
example : tests check_bc1593e02c5e_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第三条（节选）　防震减灾实行预防为主、防御与救助相结合的方针。
协同原则与两端核对
-/
def check_b45f786b6136_3 : Rule :=
  ⟨"防震减灾实行", "防御", "救助", .combine⟩
theorem rule_b45f786b6136_3 (e : Evidence) :
    review check_b45f786b6136_3 e = .matched ↔ confirmed check_b45f786b6136_3 e :=
  matched_iff check_b45f786b6136_3 e
example : tests check_b45f786b6136_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第十六条（节选）　地震监测实行专业监测同群测群防相结合。
协同原则与两端核对
-/
def check_b45f786b6136_16 : Rule :=
  ⟨"地震监测实行", "专业监测", "群测群防", .combine⟩
theorem rule_b45f786b6136_16 (e : Evidence) :
    review check_b45f786b6136_16 e = .matched ↔ confirmed check_b45f786b6136_16 e :=
  matched_iff check_b45f786b6136_16 e
example : tests check_b45f786b6136_16 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
