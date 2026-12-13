import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文节选
第十六条（节选）　对传统村落保护范围内的传统建筑等保护对象，应当区分不同情况，采取相应措施，实行分类保护。
主语或事项与履行记录
-/
def check_e9ff96859dd0_16 : Rule :=
  ⟨"对传统村落保护范围内的传统建筑等保护对象，", .subject, "应当区分不同情况，采取相应措施，实行分类保护"⟩
theorem rule_e9ff96859dd0_16 (e : Evidence) :
    review check_e9ff96859dd0_16 e = .supports ↔ e.scope check_e9ff96859dd0_16.lead = .yes ∧
      e.subject check_e9ff96859dd0_16.lead = .yes ∧ frameMatches check_e9ff96859dd0_16 e = .yes ∧ e.excepted = .no ∧
      found check_e9ff96859dd0_16 e true = true ∧ found check_e9ff96859dd0_16 e false = false :=
  support_iff check_e9ff96859dd0_16 e
example : tests check_e9ff96859dd0_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
