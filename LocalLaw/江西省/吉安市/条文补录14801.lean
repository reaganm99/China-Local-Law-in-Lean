import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第十五条（节选）　吉安武功山景区内的交通、服务等项目，应当由安福武功山管委会依照有关法律、法规和武功山风景名胜区规划，通过招标等公平竞争的方式确定经营者。
主语或事项与履行记录
-/
def check_1c5f80e3536d_15 : Rule :=
  ⟨"吉安武功山景区内的交通、服务等项目，", .subject, "应当由安福武功山管委会依照有关法律、法规和武功山风景名胜区规划，通过招标等公平竞争的方式确定经营者"⟩
theorem rule_1c5f80e3536d_15 (e : Evidence) :
    review check_1c5f80e3536d_15 e = .supports ↔ e.scope check_1c5f80e3536d_15.lead = .yes ∧
      e.subject check_1c5f80e3536d_15.lead = .yes ∧ frameMatches check_1c5f80e3536d_15 e = .yes ∧ e.excepted = .no ∧
      found check_1c5f80e3536d_15 e true = true ∧ found check_1c5f80e3536d_15 e false = false :=
  support_iff check_1c5f80e3536d_15 e
example : tests check_1c5f80e3536d_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第十六条（节选）　经依法批准从事摆摊、设点等活动的经营者，应当按照安全、卫生、环保等要求，在安福武功山管委会确定的地点和范围内开展经营活动。
主语或事项与履行记录
-/
def check_1c5f80e3536d_16 : Rule :=
  ⟨"经依法批准从事摆摊、设点等活动的经营者，", .subject, "应当按照安全、卫生、环保等要求，在安福武功山管委会确定的地点和范围内开展经营活动"⟩
theorem rule_1c5f80e3536d_16 (e : Evidence) :
    review check_1c5f80e3536d_16 e = .supports ↔ e.scope check_1c5f80e3536d_16.lead = .yes ∧
      e.subject check_1c5f80e3536d_16.lead = .yes ∧ frameMatches check_1c5f80e3536d_16 e = .yes ∧ e.excepted = .no ∧
      found check_1c5f80e3536d_16 e true = true ∧ found check_1c5f80e3536d_16 e false = false :=
  support_iff check_1c5f80e3536d_16 e
example : tests check_1c5f80e3536d_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第二十五条（节选）　在吉安武功山景区内的建设活动应当符合武功山风景名胜区规划要求。
主语或事项与履行记录
-/
def check_1c5f80e3536d_25 : Rule :=
  ⟨"在吉安武功山景区内的建设活动", .subject, "应当符合武功山风景名胜区规划要求"⟩
theorem rule_1c5f80e3536d_25 (e : Evidence) :
    review check_1c5f80e3536d_25 e = .supports ↔ e.scope check_1c5f80e3536d_25.lead = .yes ∧
      e.subject check_1c5f80e3536d_25.lead = .yes ∧ frameMatches check_1c5f80e3536d_25 e = .yes ∧ e.excepted = .no ∧
      found check_1c5f80e3536d_25 e true = true ∧ found check_1c5f80e3536d_25 e false = false :=
  support_iff check_1c5f80e3536d_25 e
example : tests check_1c5f80e3536d_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
