import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《拉萨市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e
原文节选
第七条（节选）　举行集会、游行、示威，必须有负责人。
主语或事项与履行记录
-/
def check_4ea976024e74_7 : Rule :=
  ⟨"举行集会、游行、示威，", .subject, "必须有负责人"⟩
theorem rule_4ea976024e74_7 (e : Evidence) :
    review check_4ea976024e74_7 e = .supports ↔ e.scope check_4ea976024e74_7.lead = .yes ∧
      e.subject check_4ea976024e74_7.lead = .yes ∧ frameMatches check_4ea976024e74_7 e = .yes ∧ e.excepted = .no ∧
      found check_4ea976024e74_7 e true = true ∧ found check_4ea976024e74_7 e false = false :=
  support_iff check_4ea976024e74_7 e
example : tests check_4ea976024e74_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
