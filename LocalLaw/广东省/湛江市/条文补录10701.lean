import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第二十二条（节选）　业主委员会委员职务的终止，应当允许该委员提出申辩并记录归档。
主语或事项与履行记录
-/
def check_fe565ba2ea69_22 : Rule :=
  ⟨"业主委员会委员职务的终止，", .subject, "应当允许该委员提出申辩并记录归档"⟩
theorem rule_fe565ba2ea69_22 (e : Evidence) :
    review check_fe565ba2ea69_22 e = .supports ↔ e.scope check_fe565ba2ea69_22.lead = .yes ∧
      e.subject check_fe565ba2ea69_22.lead = .yes ∧ frameMatches check_fe565ba2ea69_22 e = .yes ∧ e.excepted = .no ∧
      found check_fe565ba2ea69_22 e true = true ∧ found check_fe565ba2ea69_22 e false = false :=
  support_iff check_fe565ba2ea69_22 e
example : tests check_fe565ba2ea69_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
