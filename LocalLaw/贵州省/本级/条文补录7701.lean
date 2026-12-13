import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《贵州省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116ce9be1644
原文节选
第三条（节选）　反窃电工作实行预防为主、综合治理、防范与查处相结合的原则。
协同原则与两端核对
-/
def check_2774958a63df_3 : Rule :=
  ⟨"反窃电工作实行", "防范", "查处", .combine⟩
theorem rule_2774958a63df_3 (e : Evidence) :
    review check_2774958a63df_3 e = .matched ↔ confirmed check_2774958a63df_3 e :=
  matched_iff check_2774958a63df_3 e
example : tests check_2774958a63df_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第七条（节选）　坚持备案审查工作与代表工作相结合，
协同原则与两端核对
-/
def check_934a29169caa_7 : Rule :=
  ⟨"坚持", "备案审查工作", "代表工作", .combine⟩
theorem rule_934a29169caa_7 (e : Evidence) :
    review check_934a29169caa_7 e = .matched ↔ confirmed check_934a29169caa_7 e :=
  matched_iff check_934a29169caa_7 e
example : tests check_934a29169caa_7 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第十七条（节选）　河道保护与管理实行统一管理与分级负责、流域管理与行政区域管理相结合的原则。
协同原则与两端核对
-/
def check_e26f067e61cc_17 : Rule :=
  ⟨"河道保护与管理实行", "流域管理", "行政区域管理", .combine⟩
theorem rule_e26f067e61cc_17 (e : Evidence) :
    review check_e26f067e61cc_17 e = .matched ↔ confirmed check_e26f067e61cc_17 e :=
  matched_iff check_e26f067e61cc_17 e
example : tests check_e26f067e61cc_17 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《贵州省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e2568447e
原文节选
第三条（节选）　爱国卫生工作以城市为主，实行治标与治本相结合，
协同原则与两端核对
-/
def check_75633743746a_3 : Rule :=
  ⟨"爱国卫生工作以城市为主，实行", "治标", "治本", .combine⟩
theorem rule_75633743746a_3 (e : Evidence) :
    review check_75633743746a_3 e = .matched ↔ confirmed check_75633743746a_3 e :=
  matched_iff check_75633743746a_3 e
example : tests check_75633743746a_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第七十二条（节选）　列支维修资金按照受益人和负担人相一致的原则，
协同原则与两端核对
-/
def check_6294190bf7d2_72 : Rule :=
  ⟨"列支维修资金按照", "受益人", "负担人", .consistent⟩
theorem rule_6294190bf7d2_72 (e : Evidence) :
    review check_6294190bf7d2_72 e = .matched ↔ confirmed check_6294190bf7d2_72 e :=
  matched_iff check_6294190bf7d2_72 e
example : tests check_6294190bf7d2_72 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第五条（节选）　生态文明建设坚持节约优先、保护优先、自然恢复为主、自然恢复与人工修复相结合的方针，
协同原则与两端核对
-/
def check_7dcdcdea39ef_5 : Rule :=
  ⟨"生态文明建设坚持", "自然恢复", "人工修复", .combine⟩
theorem rule_7dcdcdea39ef_5 (e : Evidence) :
    review check_7dcdcdea39ef_5 e = .matched ↔ confirmed check_7dcdcdea39ef_5 e :=
  matched_iff check_7dcdcdea39ef_5 e
example : tests check_7dcdcdea39ef_5 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《贵州省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cd0b830da3
原文节选
第二条（节选）　预防未成年人犯罪，坚持教育和保护未成年人相结合，
协同原则与两端核对
-/
def check_6cdc7d1cd61b_2 : Rule :=
  ⟨"预防未成年人犯罪，坚持", "教育", "保护未成年人", .combine⟩
theorem rule_6cdc7d1cd61b_2 (e : Evidence) :
    review check_6cdc7d1cd61b_2 e = .matched ↔ confirmed check_6cdc7d1cd61b_2 e :=
  matched_iff check_6cdc7d1cd61b_2 e
example : tests check_6cdc7d1cd61b_2 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
