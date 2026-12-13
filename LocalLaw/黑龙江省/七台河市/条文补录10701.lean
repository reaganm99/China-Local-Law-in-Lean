import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第五十条（节选）　常务委员会会议审议地方性法规案，应当依照会议议程逐案审议，且有充足的时间保证。
主语或事项与履行记录
-/
def check_d623301e6458_50 : Rule :=
  ⟨"常务委员会会议审议地方性法规案，", .subject, "应当依照会议议程逐案审议，且有充足的时间保证"⟩
theorem rule_d623301e6458_50 (e : Evidence) :
    review check_d623301e6458_50 e = .supports ↔ e.scope check_d623301e6458_50.lead = .yes ∧
      e.subject check_d623301e6458_50.lead = .yes ∧ frameMatches check_d623301e6458_50 e = .yes ∧ e.excepted = .no ∧
      found check_d623301e6458_50 e true = true ∧ found check_d623301e6458_50 e false = false :=
  support_iff check_d623301e6458_50 e
example : tests check_d623301e6458_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
