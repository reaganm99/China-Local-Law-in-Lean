import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第六条（节选）　地方立法应当从实际出发，贯彻新发展理念，适应经济社会发展和全面深化改革的要求，遵循和把握客观规律，突出地方特色，增强立法的针对性、适用性和可操作性。
主语或事项与履行记录
-/
def check_6a70113aa015_6 : Rule :=
  ⟨"地方立法", .subject, "应当从实际出发，贯彻新发展理念，适应经济社会发展和全面深化改革的要求，遵循和把握客观规律，突出地方特色，增强立法的针对性、适用性和可操作性"⟩
theorem rule_6a70113aa015_6 (e : Evidence) :
    review check_6a70113aa015_6 e = .supports ↔ e.scope check_6a70113aa015_6.lead = .yes ∧
      e.subject check_6a70113aa015_6.lead = .yes ∧ frameMatches check_6a70113aa015_6 e = .yes ∧ e.excepted = .no ∧
      found check_6a70113aa015_6 e true = true ∧ found check_6a70113aa015_6 e false = false :=
  support_iff check_6a70113aa015_6 e
example : tests check_6a70113aa015_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吐鲁番市艾丁湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc3187084ab8
原文节选
第二条（节选）　在艾丁湖湿地从事湿地保护、利用、修复及相关管理活动，应当遵守本条例。
主语或事项与履行记录
-/
def check_32a54ee923d0_2 : Rule :=
  ⟨"在艾丁湖湿地从事湿地保护、利用、修复及相关管理活动，", .subject, "应当遵守本条例"⟩
theorem rule_32a54ee923d0_2 (e : Evidence) :
    review check_32a54ee923d0_2 e = .supports ↔ e.scope check_32a54ee923d0_2.lead = .yes ∧
      e.subject check_32a54ee923d0_2.lead = .yes ∧ frameMatches check_32a54ee923d0_2 e = .yes ∧ e.excepted = .no ∧
      found check_32a54ee923d0_2 e true = true ∧ found check_32a54ee923d0_2 e false = false :=
  support_iff check_32a54ee923d0_2 e
example : tests check_32a54ee923d0_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文节选
第二十一条（节选）　销售散装葡萄干，应当在容器、外包装上标明葡萄干名称、生产日期或者生产批号、保质期以及生产经营者名称、地址、联系方式、贮存条件等内容。
主语或事项与履行记录
-/
def check_c22d4a6dd07b_21 : Rule :=
  ⟨"销售散装葡萄干，", .subject, "应当在容器、外包装上标明葡萄干名称、生产日期或者生产批号、保质期以及生产经营者名称、地址、联系方式、贮存条件等内容"⟩
theorem rule_c22d4a6dd07b_21 (e : Evidence) :
    review check_c22d4a6dd07b_21 e = .supports ↔ e.scope check_c22d4a6dd07b_21.lead = .yes ∧
      e.subject check_c22d4a6dd07b_21.lead = .yes ∧ frameMatches check_c22d4a6dd07b_21 e = .yes ∧ e.excepted = .no ∧
      found check_c22d4a6dd07b_21 e true = true ∧ found check_c22d4a6dd07b_21 e false = false :=
  support_iff check_c22d4a6dd07b_21 e
example : tests check_c22d4a6dd07b_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
