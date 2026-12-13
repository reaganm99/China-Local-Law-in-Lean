import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《宿迁市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
原文节选
第二十七条（节选）　市、县（区）人民政府制定的突发生态环境事件应急预案，应当包含工业危险废物应急处置内容，并纳入政府应急响应体系。
明确要求的主语或事项与履行记录
-/
def check_ba91a7143633_27 : Rule :=
  ⟨"市、县（区）人民政府制定的突发生态环境事件应急预案，", .subject, "应当包含工业危险废物应急处置内容，并纳入政府应急响应体系"⟩
theorem rule_ba91a7143633_27 (e : Evidence) :
    review check_ba91a7143633_27 e = .supports ↔ e.scope check_ba91a7143633_27.lead = .yes ∧
      e.subject check_ba91a7143633_27.lead = .yes ∧ frameMatches check_ba91a7143633_27 e = .yes ∧ e.excepted = .no ∧
      found check_ba91a7143633_27 e true = true ∧ found check_ba91a7143633_27 e false = false :=
  support_iff check_ba91a7143633_27 e
example : tests check_ba91a7143633_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
