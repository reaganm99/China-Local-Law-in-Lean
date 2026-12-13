import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第二十五条（节选）　道路交通安全设施的规划、设计、验收，应当征求公安机关交通管理部门的意见。
明确要求的主语或事项与履行记录
-/
def check_5d7f81370d13_25 : Rule :=
  ⟨"道路交通安全设施的规划、设计、验收，", .subject, "应当征求公安机关交通管理部门的意见"⟩
theorem rule_5d7f81370d13_25 (e : Evidence) :
    review check_5d7f81370d13_25 e = .supports ↔ e.scope check_5d7f81370d13_25.lead = .yes ∧
      e.subject check_5d7f81370d13_25.lead = .yes ∧ frameMatches check_5d7f81370d13_25 e = .yes ∧ e.excepted = .no ∧
      found check_5d7f81370d13_25 e true = true ∧ found check_5d7f81370d13_25 e false = false :=
  support_iff check_5d7f81370d13_25 e
example : tests check_5d7f81370d13_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
