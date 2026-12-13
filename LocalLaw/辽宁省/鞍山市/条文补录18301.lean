import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第二十条（节选）　新区建设和旧区改造的环卫设施，应按规划与小区建设同时设计、同时建设、同时投入使用，建设资金纳入工程概算。
单字义务词与主语或事项与履行记录
-/
def check_04c0d6be4552_20 : Rule :=
  ⟨"新区建设和旧区改造的环卫设施，", .subject, "应按规划与小区建设同时设计、同时建设、同时投入使用，建设资金纳入工程概算"⟩
theorem rule_04c0d6be4552_20 (e : Evidence) :
    review check_04c0d6be4552_20 e = .supports ↔ e.scope check_04c0d6be4552_20.lead = .yes ∧
      e.subject check_04c0d6be4552_20.lead = .yes ∧ frameMatches check_04c0d6be4552_20 e = .yes ∧ e.excepted = .no ∧
      found check_04c0d6be4552_20 e true = true ∧ found check_04c0d6be4552_20 e false = false :=
  support_iff check_04c0d6be4552_20 e
example : tests check_04c0d6be4552_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第二条（节选）　凡在鞍山市城市规划区国有土地范围内使用房产，从事房产交易，实施房产经营、管理的单位和个人，均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_0b7d940cc60a_2 : Rule :=
  ⟨"凡在鞍山市城市规划区国有土地范围内使用房产，从事房产交易，实施房产经营、管理的单位和个人，均", .subject, "须遵守本条例"⟩
theorem rule_0b7d940cc60a_2 (e : Evidence) :
    review check_0b7d940cc60a_2 e = .supports ↔ e.scope check_0b7d940cc60a_2.lead = .yes ∧
      e.subject check_0b7d940cc60a_2.lead = .yes ∧ frameMatches check_0b7d940cc60a_2 e = .yes ∧ e.excepted = .no ∧
      found check_0b7d940cc60a_2 e true = true ∧ found check_0b7d940cc60a_2 e false = false :=
  support_iff check_0b7d940cc60a_2 e
example : tests check_0b7d940cc60a_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第十八条（节选）　城镇规划区内因棚户区改造、违法建设拆除等腾出的闲置地块，应优先用于公园绿地建设。
单字义务词与主语或事项与履行记录
-/
def check_b6151985deb4_18 : Rule :=
  ⟨"城镇规划区内因棚户区改造、违法建设拆除等腾出的闲置地块，", .subject, "应优先用于公园绿地建设"⟩
theorem rule_b6151985deb4_18 (e : Evidence) :
    review check_b6151985deb4_18 e = .supports ↔ e.scope check_b6151985deb4_18.lead = .yes ∧
      e.subject check_b6151985deb4_18.lead = .yes ∧ frameMatches check_b6151985deb4_18 e = .yes ∧ e.excepted = .no ∧
      found check_b6151985deb4_18 e true = true ∧ found check_b6151985deb4_18 e false = false :=
  support_iff check_b6151985deb4_18 e
example : tests check_b6151985deb4_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第二十八条（节选）　机动车排放检验机构应与生态环境主管部门联网，实现检验数据实时共享。
单字义务词与主语或事项与履行记录
-/
def check_61235a447140_28 : Rule :=
  ⟨"机动车排放检验机构", .subject, "应与生态环境主管部门联网，实现检验数据实时共享"⟩
theorem rule_61235a447140_28 (e : Evidence) :
    review check_61235a447140_28 e = .supports ↔ e.scope check_61235a447140_28.lead = .yes ∧
      e.subject check_61235a447140_28.lead = .yes ∧ frameMatches check_61235a447140_28 e = .yes ∧ e.excepted = .no ∧
      found check_61235a447140_28 e true = true ∧ found check_61235a447140_28 e false = false :=
  support_iff check_61235a447140_28 e
example : tests check_61235a447140_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文节选
第三条（节选）　凡在玉佛山风景名胜区（以下简称风景区）及其保护区范围内从事相关活动的单位和个人，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_f9b6e26766b2_3 : Rule :=
  ⟨"凡在玉佛山风景名胜区（以下简称风景区）及其保护区范围内从事相关活动的单位和个人，均", .subject, "应遵守本条例"⟩
theorem rule_f9b6e26766b2_3 (e : Evidence) :
    review check_f9b6e26766b2_3 e = .supports ↔ e.scope check_f9b6e26766b2_3.lead = .yes ∧
      e.subject check_f9b6e26766b2_3.lead = .yes ∧ frameMatches check_f9b6e26766b2_3 e = .yes ∧ e.excepted = .no ∧
      found check_f9b6e26766b2_3 e true = true ∧ found check_f9b6e26766b2_3 e false = false :=
  support_iff check_f9b6e26766b2_3 e
example : tests check_f9b6e26766b2_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
