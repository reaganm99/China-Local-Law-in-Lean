import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第三条（节选）　本市行政区域内从事能源开发、利用、经营、管理以及与节能相关的活动，应当遵守本条例。
主语或事项与履行记录
-/
def check_95c5e029e881_3 : Rule :=
  ⟨"本市行政区域内从事能源开发、利用、经营、管理以及与节能相关的活动，", .subject, "应当遵守本条例"⟩
theorem rule_95c5e029e881_3 (e : Evidence) :
    review check_95c5e029e881_3 e = .supports ↔ e.scope check_95c5e029e881_3.lead = .yes ∧
      e.subject check_95c5e029e881_3.lead = .yes ∧ frameMatches check_95c5e029e881_3 e = .yes ∧ e.excepted = .no ∧
      found check_95c5e029e881_3 e true = true ∧ found check_95c5e029e881_3 e false = false :=
  support_iff check_95c5e029e881_3 e
example : tests check_95c5e029e881_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
