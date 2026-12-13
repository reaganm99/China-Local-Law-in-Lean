import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《忻州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
原文节选
第二十四条（节选）　机动车驾驶人在公共停车场停车时，应当规范有序停放车辆，按照标准缴纳停车费。
办理场合与履行记录
-/
def check_e15bc0ea569d_24 : Rule :=
  ⟨"机动车驾驶人在公共停车场停车时，", .event, "应当规范有序停放车辆，按照标准缴纳停车费"⟩
theorem rule_e15bc0ea569d_24 (e : Evidence) :
    review check_e15bc0ea569d_24 e = .supports ↔ e.scope check_e15bc0ea569d_24.lead = .yes ∧
      e.subject check_e15bc0ea569d_24.lead = .yes ∧ frameMatches check_e15bc0ea569d_24 e = .yes ∧ e.excepted = .no ∧
      found check_e15bc0ea569d_24 e true = true ∧ found check_e15bc0ea569d_24 e false = false :=
  support_iff check_e15bc0ea569d_24 e
example : tests check_e15bc0ea569d_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

end LocalLaw.Supplement
