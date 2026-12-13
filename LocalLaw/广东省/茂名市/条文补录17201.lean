import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《茂名市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
原文节选
第二十三条（节选）　所在地公安派出所接到报备后，应当制定相关应急预案，有效排查和及时消除安全隐患。
明确要求的办理场合与履行记录
-/
def check_e8afcb552413_23 : Rule :=
  ⟨"所在地公安派出所接到报备后，", .event, "应当制定相关应急预案，有效排查和及时消除安全隐患"⟩
theorem rule_e8afcb552413_23 (e : Evidence) :
    review check_e8afcb552413_23 e = .supports ↔ e.scope check_e8afcb552413_23.lead = .yes ∧
      e.subject check_e8afcb552413_23.lead = .yes ∧ frameMatches check_e8afcb552413_23 e = .yes ∧ e.excepted = .no ∧
      found check_e8afcb552413_23 e true = true ∧ found check_e8afcb552413_23 e false = false :=
  support_iff check_e8afcb552413_23 e
example : tests check_e8afcb552413_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

end LocalLaw.Supplement
