import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第二十四条（节选）　供热单位对供热设施的安全运行进行检查，热用户应当积极配合。
主语或事项与履行记录
-/
def check_81004d15fdac_24 : Rule :=
  ⟨"供热单位对供热设施的安全运行进行检查，热用户", .subject, "应当积极配合"⟩
theorem rule_81004d15fdac_24 (e : Evidence) :
    review check_81004d15fdac_24 e = .supports ↔ e.scope check_81004d15fdac_24.lead = .yes ∧
      e.subject check_81004d15fdac_24.lead = .yes ∧ frameMatches check_81004d15fdac_24 e = .yes ∧ e.excepted = .no ∧
      found check_81004d15fdac_24 e true = true ∧ found check_81004d15fdac_24 e false = false :=
  support_iff check_81004d15fdac_24 e
example : tests check_81004d15fdac_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
