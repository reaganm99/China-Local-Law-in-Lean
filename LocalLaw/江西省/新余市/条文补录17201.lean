import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《新余市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070
原文节选
第十二条（节选）　一般管理区内饲养大型犬、烈性犬的，应当圈养或者拴养，设置醒目的警示标志并采取有效防范措施。
明确要求的前件与履行记录
-/
def check_c14790ea3bc6_12 : Rule :=
  ⟨"一般管理区内饲养大型犬、烈性犬的，", .condition, "应当圈养或者拴养，设置醒目的警示标志并采取有效防范措施"⟩
theorem rule_c14790ea3bc6_12 (e : Evidence) :
    review check_c14790ea3bc6_12 e = .supports ↔ e.scope check_c14790ea3bc6_12.lead = .yes ∧
      e.subject check_c14790ea3bc6_12.lead = .yes ∧ frameMatches check_c14790ea3bc6_12 e = .yes ∧ e.excepted = .no ∧
      found check_c14790ea3bc6_12 e true = true ∧ found check_c14790ea3bc6_12 e false = false :=
  support_iff check_c14790ea3bc6_12 e
example : tests check_c14790ea3bc6_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

end LocalLaw.Supplement
