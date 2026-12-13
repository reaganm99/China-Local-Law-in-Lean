import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文节选
第二十六条（节选）　接到报告的单位，应当及时采取临时隔离控制等必要措施，并及时按照规定程序上报。
明确要求的主语或事项与履行记录
-/
def check_87a1d7fc743c_26 : Rule :=
  ⟨"接到报告的单位，", .subject, "应当及时采取临时隔离控制等必要措施，并及时按照规定程序上报"⟩
theorem rule_87a1d7fc743c_26 (e : Evidence) :
    review check_87a1d7fc743c_26 e = .supports ↔ e.scope check_87a1d7fc743c_26.lead = .yes ∧
      e.subject check_87a1d7fc743c_26.lead = .yes ∧ frameMatches check_87a1d7fc743c_26 e = .yes ∧ e.excepted = .no ∧
      found check_87a1d7fc743c_26 e true = true ∧ found check_87a1d7fc743c_26 e false = false :=
  support_iff check_87a1d7fc743c_26 e
example : tests check_87a1d7fc743c_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
