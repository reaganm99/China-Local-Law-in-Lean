import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第三十一条（节选）　城区内运输渣土的车辆，应当按照城市管理执法部门指定的路线、时间行驶。
主语或事项与履行记录
-/
def check_61f000019b6e_31 : Rule :=
  ⟨"城区内运输渣土的车辆，", .subject, "应当按照城市管理执法部门指定的路线、时间行驶"⟩
theorem rule_61f000019b6e_31 (e : Evidence) :
    review check_61f000019b6e_31 e = .supports ↔ e.scope check_61f000019b6e_31.lead = .yes ∧
      e.subject check_61f000019b6e_31.lead = .yes ∧ frameMatches check_61f000019b6e_31 e = .yes ∧ e.excepted = .no ∧
      found check_61f000019b6e_31 e true = true ∧ found check_61f000019b6e_31 e false = false :=
  support_iff check_61f000019b6e_31 e
example : tests check_61f000019b6e_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
