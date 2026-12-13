import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第二十六条（节选）　采取交通管理措施，应当提前向社会公告。
主语或事项与履行记录
-/
def check_58a46af76686_26 : Rule :=
  ⟨"采取交通管理措施，", .subject, "应当提前向社会公告"⟩
theorem rule_58a46af76686_26 (e : Evidence) :
    review check_58a46af76686_26 e = .supports ↔ e.scope check_58a46af76686_26.lead = .yes ∧
      e.subject check_58a46af76686_26.lead = .yes ∧ frameMatches check_58a46af76686_26 e = .yes ∧ e.excepted = .no ∧
      found check_58a46af76686_26 e true = true ∧ found check_58a46af76686_26 e false = false :=
  support_iff check_58a46af76686_26 e
example : tests check_58a46af76686_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
