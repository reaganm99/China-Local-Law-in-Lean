import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第三十四条（节选）　公园内的各类标牌应当规范清晰、整洁完整，文字、图形符合国家标准。
主语或事项与履行记录
-/
def check_8f2a63b7cb35_34 : Rule :=
  ⟨"公园内的各类标牌", .subject, "应当规范清晰、整洁完整，文字、图形符合国家标准"⟩
theorem rule_8f2a63b7cb35_34 (e : Evidence) :
    review check_8f2a63b7cb35_34 e = .supports ↔ e.scope check_8f2a63b7cb35_34.lead = .yes ∧
      e.subject check_8f2a63b7cb35_34.lead = .yes ∧ frameMatches check_8f2a63b7cb35_34 e = .yes ∧ e.excepted = .no ∧
      found check_8f2a63b7cb35_34 e true = true ∧ found check_8f2a63b7cb35_34 e false = false :=
  support_iff check_8f2a63b7cb35_34 e
example : tests check_8f2a63b7cb35_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第三十四条（节选）　法律援助机构对符合法律援助条件的老年人，应当简化审批程序，优先提供法律援助。
主语或事项与履行记录
-/
def check_cf29c02bb1a5_34 : Rule :=
  ⟨"法律援助机构对符合法律援助条件的老年人，", .subject, "应当简化审批程序，优先提供法律援助"⟩
theorem rule_cf29c02bb1a5_34 (e : Evidence) :
    review check_cf29c02bb1a5_34 e = .supports ↔ e.scope check_cf29c02bb1a5_34.lead = .yes ∧
      e.subject check_cf29c02bb1a5_34.lead = .yes ∧ frameMatches check_cf29c02bb1a5_34 e = .yes ∧ e.excepted = .no ∧
      found check_cf29c02bb1a5_34 e true = true ∧ found check_cf29c02bb1a5_34 e false = false :=
  support_iff check_cf29c02bb1a5_34 e
example : tests check_cf29c02bb1a5_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
