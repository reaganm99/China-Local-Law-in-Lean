import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文节选
第二十五条（节选）　居住区内规划用于停车的车位、车库应当首先满足业主的需要。
主语或事项与履行记录
-/
def check_e272a4ac54cd_25 : Rule :=
  ⟨"居住区内规划用于停车的车位、车库", .subject, "应当首先满足业主的需要"⟩
theorem rule_e272a4ac54cd_25 (e : Evidence) :
    review check_e272a4ac54cd_25 e = .supports ↔ e.scope check_e272a4ac54cd_25.lead = .yes ∧
      e.subject check_e272a4ac54cd_25.lead = .yes ∧ frameMatches check_e272a4ac54cd_25 e = .yes ∧ e.excepted = .no ∧
      found check_e272a4ac54cd_25 e true = true ∧ found check_e272a4ac54cd_25 e false = false :=
  support_iff check_e272a4ac54cd_25 e
example : tests check_e272a4ac54cd_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第十八条（节选）　北之江流域应当严格依照国家、自治区规定的重点水污染物排放总量控制指标和自治区规定的其他水污染物排放实行总量控制。
主语或事项与履行记录
-/
def check_657404751534_18 : Rule :=
  ⟨"北之江流域", .subject, "应当严格依照国家、自治区规定的重点水污染物排放总量控制指标和自治区规定的其他水污染物排放实行总量控制"⟩
theorem rule_657404751534_18 (e : Evidence) :
    review check_657404751534_18 e = .supports ↔ e.scope check_657404751534_18.lead = .yes ∧
      e.subject check_657404751534_18.lead = .yes ∧ frameMatches check_657404751534_18 e = .yes ∧ e.excepted = .no ∧
      found check_657404751534_18 e true = true ∧ found check_657404751534_18 e false = false :=
  support_iff check_657404751534_18 e
example : tests check_657404751534_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
