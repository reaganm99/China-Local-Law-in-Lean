import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文节选
第十七条（节选）　电梯使用单位是电梯使用安全的责任主体，应当对电梯使用安全负责。
主语或事项与履行记录
-/
def check_27f5de6fba15_17 : Rule :=
  ⟨"电梯使用单位是电梯使用安全的责任主体，", .subject, "应当对电梯使用安全负责"⟩
theorem rule_27f5de6fba15_17 (e : Evidence) :
    review check_27f5de6fba15_17 e = .supports ↔ e.scope check_27f5de6fba15_17.lead = .yes ∧
      e.subject check_27f5de6fba15_17.lead = .yes ∧ frameMatches check_27f5de6fba15_17 e = .yes ∧ e.excepted = .no ∧
      found check_27f5de6fba15_17 e true = true ∧ found check_27f5de6fba15_17 e false = false :=
  support_iff check_27f5de6fba15_17 e
example : tests check_27f5de6fba15_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
