import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文节选
第二十九条（节选）　养犬人、经营单位发现或者怀疑犬只有狂犬病时，应当对犬只采取必要的隔离措施，并及时报告所在地农业农村主管部门或者公安机关。
明确要求的办理场合与履行记录
-/
def check_10b47653f684_29 : Rule :=
  ⟨"养犬人、经营单位发现或者怀疑犬只有狂犬病时，", .event, "应当对犬只采取必要的隔离措施，并及时报告所在地农业农村主管部门或者公安机关"⟩
theorem rule_10b47653f684_29 (e : Evidence) :
    review check_10b47653f684_29 e = .supports ↔ e.scope check_10b47653f684_29.lead = .yes ∧
      e.subject check_10b47653f684_29.lead = .yes ∧ frameMatches check_10b47653f684_29 e = .yes ∧ e.excepted = .no ∧
      found check_10b47653f684_29 e true = true ∧ found check_10b47653f684_29 e false = false :=
  support_iff check_10b47653f684_29 e
example : tests check_10b47653f684_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

end LocalLaw.Supplement
