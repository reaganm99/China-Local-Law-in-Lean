import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《菏泽市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3
原文节选
第二十六条（节选）　本条例施行前已经饲养的烈性犬和大型犬，养犬人应当自本条例施行之日起一个月内妥善处置。
明确要求的主语或事项与履行记录
-/
def check_617c9c77aa82_26 : Rule :=
  ⟨"本条例施行前已经饲养的烈性犬和大型犬，养犬人", .subject, "应当自本条例施行之日起一个月内妥善处置"⟩
theorem rule_617c9c77aa82_26 (e : Evidence) :
    review check_617c9c77aa82_26 e = .supports ↔ e.scope check_617c9c77aa82_26.lead = .yes ∧
      e.subject check_617c9c77aa82_26.lead = .yes ∧ frameMatches check_617c9c77aa82_26 e = .yes ∧ e.excepted = .no ∧
      found check_617c9c77aa82_26 e true = true ∧ found check_617c9c77aa82_26 e false = false :=
  support_iff check_617c9c77aa82_26 e
example : tests check_617c9c77aa82_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第十八条（节选）　具备条件的室外公共停车场，应当配植庇荫乔木、建设绿化隔离带、铺设植草地坪。
明确要求的主语或事项与履行记录
-/
def check_599dd72c644a_18 : Rule :=
  ⟨"具备条件的室外公共停车场，", .subject, "应当配植庇荫乔木、建设绿化隔离带、铺设植草地坪"⟩
theorem rule_599dd72c644a_18 (e : Evidence) :
    review check_599dd72c644a_18 e = .supports ↔ e.scope check_599dd72c644a_18.lead = .yes ∧
      e.subject check_599dd72c644a_18.lead = .yes ∧ frameMatches check_599dd72c644a_18 e = .yes ∧ e.excepted = .no ∧
      found check_599dd72c644a_18 e true = true ∧ found check_599dd72c644a_18 e false = false :=
  support_iff check_599dd72c644a_18 e
example : tests check_599dd72c644a_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
