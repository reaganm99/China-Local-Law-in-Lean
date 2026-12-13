import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第十六条（节选）　医务人员应当文明行医，履行防病治病、救死扶伤、保护人民健康的职责，因病施治、合理医疗；
明确要求的主语或事项与履行记录
-/
def check_144c768c5c3d_16 : Rule :=
  ⟨"医务人员", .subject, "应当文明行医，履行防病治病、救死扶伤、保护人民健康的职责，因病施治、合理医疗"⟩
theorem rule_144c768c5c3d_16 (e : Evidence) :
    review check_144c768c5c3d_16 e = .supports ↔ e.scope check_144c768c5c3d_16.lead = .yes ∧
      e.subject check_144c768c5c3d_16.lead = .yes ∧ frameMatches check_144c768c5c3d_16 e = .yes ∧ e.excepted = .no ∧
      found check_144c768c5c3d_16 e true = true ∧ found check_144c768c5c3d_16 e false = false :=
  support_iff check_144c768c5c3d_16 e
example : tests check_144c768c5c3d_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
