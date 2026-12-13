import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第四条（节选）　审议议案，讨论决定事项，进行选举等，应当充分发扬民主，严格依法办事，集体行使宪法、法律赋予的职权。
主语或事项与履行记录
-/
def check_6c7a4130b23d_4 : Rule :=
  ⟨"审议议案，讨论决定事项，进行选举等，", .subject, "应当充分发扬民主，严格依法办事，集体行使宪法、法律赋予的职权"⟩
theorem rule_6c7a4130b23d_4 (e : Evidence) :
    review check_6c7a4130b23d_4 e = .supports ↔ e.scope check_6c7a4130b23d_4.lead = .yes ∧
      e.subject check_6c7a4130b23d_4.lead = .yes ∧ frameMatches check_6c7a4130b23d_4 e = .yes ∧ e.excepted = .no ∧
      found check_6c7a4130b23d_4 e true = true ∧ found check_6c7a4130b23d_4 e false = false :=
  support_iff check_6c7a4130b23d_4 e
example : tests check_6c7a4130b23d_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第七十三条（节选）　代表在自治州人民代表大会各种会议上发言，应当围绕会议确定的议题发表意见，遵守议事规则。
主语或事项与履行记录
-/
def check_6c7a4130b23d_73 : Rule :=
  ⟨"代表在自治州人民代表大会各种会议上发言，", .subject, "应当围绕会议确定的议题发表意见，遵守议事规则"⟩
theorem rule_6c7a4130b23d_73 (e : Evidence) :
    review check_6c7a4130b23d_73 e = .supports ↔ e.scope check_6c7a4130b23d_73.lead = .yes ∧
      e.subject check_6c7a4130b23d_73.lead = .yes ∧ frameMatches check_6c7a4130b23d_73 e = .yes ∧ e.excepted = .no ∧
      found check_6c7a4130b23d_73 e true = true ∧ found check_6c7a4130b23d_73 e false = false :=
  support_iff check_6c7a4130b23d_73 e
example : tests check_6c7a4130b23d_73 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昌吉回族自治州北庭故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a
原文节选
第三条（节选）　北庭故城遗址的保护、管理和利用，应当坚持保护为主、加强管理、挖掘价值、合理利用，让文物活起来的原则，确保遗址本体安全，维护遗址历史环境风貌，发挥遗址文化传承作用。
主语或事项与履行记录
-/
def check_557ac8777303_3 : Rule :=
  ⟨"北庭故城遗址的保护、管理和利用，", .subject, "应当坚持保护为主、加强管理、挖掘价值、合理利用，让文物活起来的原则，确保遗址本体安全，维护遗址历史环境风貌，发挥遗址文化传承作用"⟩
theorem rule_557ac8777303_3 (e : Evidence) :
    review check_557ac8777303_3 e = .supports ↔ e.scope check_557ac8777303_3.lead = .yes ∧
      e.subject check_557ac8777303_3.lead = .yes ∧ frameMatches check_557ac8777303_3 e = .yes ∧ e.excepted = .no ∧
      found check_557ac8777303_3 e true = true ∧ found check_557ac8777303_3 e false = false :=
  support_iff check_557ac8777303_3 e
example : tests check_557ac8777303_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
