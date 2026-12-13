import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第二十四条（节选）　历史地段应当重点保护整体风貌，延续历史文脉，增强历史地段经济社会发展的活力。
主语或事项与履行记录
-/
def check_cb9e1d1b3a21_24 : Rule :=
  ⟨"历史地段", .subject, "应当重点保护整体风貌，延续历史文脉，增强历史地段经济社会发展的活力"⟩
theorem rule_cb9e1d1b3a21_24 (e : Evidence) :
    review check_cb9e1d1b3a21_24 e = .supports ↔ e.scope check_cb9e1d1b3a21_24.lead = .yes ∧
      e.subject check_cb9e1d1b3a21_24.lead = .yes ∧ frameMatches check_cb9e1d1b3a21_24 e = .yes ∧ e.excepted = .no ∧
      found check_cb9e1d1b3a21_24 e true = true ∧ found check_cb9e1d1b3a21_24 e false = false :=
  support_iff check_cb9e1d1b3a21_24 e
example : tests check_cb9e1d1b3a21_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文节选
第十五条（节选）　全社会应当关爱和尊重残疾人、老年人，推进无障碍环境建设、老年宜居环境建设，为保障残疾人、老年人平等参与社会生活提供便利。
主语或事项与履行记录
-/
def check_a13ccf2e9f5c_15 : Rule :=
  ⟨"全社会", .subject, "应当关爱和尊重残疾人、老年人，推进无障碍环境建设、老年宜居环境建设，为保障残疾人、老年人平等参与社会生活提供便利"⟩
theorem rule_a13ccf2e9f5c_15 (e : Evidence) :
    review check_a13ccf2e9f5c_15 e = .supports ↔ e.scope check_a13ccf2e9f5c_15.lead = .yes ∧
      e.subject check_a13ccf2e9f5c_15.lead = .yes ∧ frameMatches check_a13ccf2e9f5c_15 e = .yes ∧ e.excepted = .no ∧
      found check_a13ccf2e9f5c_15 e true = true ∧ found check_a13ccf2e9f5c_15 e false = false :=
  support_iff check_a13ccf2e9f5c_15 e
example : tests check_a13ccf2e9f5c_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《镇江市非物质文化遗产项目代表性传承人条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a
原文节选
第十条（节选）　市非遗代表性传承人应当在辖市（区）非遗代表性传承人中产生。
主语或事项与履行记录
-/
def check_7da007a04c20_10 : Rule :=
  ⟨"市非遗代表性传承人", .subject, "应当在辖市（区）非遗代表性传承人中产生"⟩
theorem rule_7da007a04c20_10 (e : Evidence) :
    review check_7da007a04c20_10 e = .supports ↔ e.scope check_7da007a04c20_10.lead = .yes ∧
      e.subject check_7da007a04c20_10.lead = .yes ∧ frameMatches check_7da007a04c20_10 e = .yes ∧ e.excepted = .no ∧
      found check_7da007a04c20_10 e true = true ∧ found check_7da007a04c20_10 e false = false :=
  support_iff check_7da007a04c20_10 e
example : tests check_7da007a04c20_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
