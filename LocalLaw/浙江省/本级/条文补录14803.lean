import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《浙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8
原文节选
第十六条（节选）　新建、扩建、改建建设工程，应当达到抗震设防要求。
主语或事项与履行记录
-/
def check_3c5f1e60fb23_16 : Rule :=
  ⟨"新建、扩建、改建建设工程，", .subject, "应当达到抗震设防要求"⟩
theorem rule_3c5f1e60fb23_16 (e : Evidence) :
    review check_3c5f1e60fb23_16 e = .supports ↔ e.scope check_3c5f1e60fb23_16.lead = .yes ∧
      e.subject check_3c5f1e60fb23_16.lead = .yes ∧ frameMatches check_3c5f1e60fb23_16 e = .yes ∧ e.excepted = .no ∧
      found check_3c5f1e60fb23_16 e true = true ∧ found check_3c5f1e60fb23_16 e false = false :=
  support_iff check_3c5f1e60fb23_16 e
example : tests check_3c5f1e60fb23_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
