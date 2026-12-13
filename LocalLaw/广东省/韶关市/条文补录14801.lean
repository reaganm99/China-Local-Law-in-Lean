import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文节选
第二十八条（节选）　农村饮用水水源保护区（范围）内河（湖）长，应当在各自职责范围内，具体负责组织领导农村饮用水水源保护、水域岸线管理、水污染防治、水环境治理等工作。
主语或事项与履行记录
-/
def check_8221f45b0d5c_28 : Rule :=
  ⟨"农村饮用水水源保护区（范围）内河（湖）长，", .subject, "应当在各自职责范围内，具体负责组织领导农村饮用水水源保护、水域岸线管理、水污染防治、水环境治理等工作"⟩
theorem rule_8221f45b0d5c_28 (e : Evidence) :
    review check_8221f45b0d5c_28 e = .supports ↔ e.scope check_8221f45b0d5c_28.lead = .yes ∧
      e.subject check_8221f45b0d5c_28.lead = .yes ∧ frameMatches check_8221f45b0d5c_28 e = .yes ∧ e.excepted = .no ∧
      found check_8221f45b0d5c_28 e true = true ∧ found check_8221f45b0d5c_28 e false = false :=
  support_iff check_8221f45b0d5c_28 e
example : tests check_8221f45b0d5c_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
