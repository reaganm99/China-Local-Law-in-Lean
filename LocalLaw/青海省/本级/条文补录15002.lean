import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第五条（节选）　绿化工作应当遵循自然规律，尊重科学，因地制宜，宜林则林，宜草则草。
主语或事项与履行记录
-/
def check_485e4db4bdc5_5 : Rule :=
  ⟨"绿化工作", .subject, "应当遵循自然规律，尊重科学，因地制宜，宜林则林，宜草则草"⟩
theorem rule_485e4db4bdc5_5 (e : Evidence) :
    review check_485e4db4bdc5_5 e = .supports ↔ e.scope check_485e4db4bdc5_5.lead = .yes ∧
      e.subject check_485e4db4bdc5_5.lead = .yes ∧ frameMatches check_485e4db4bdc5_5 e = .yes ∧ e.excepted = .no ∧
      found check_485e4db4bdc5_5 e true = true ∧ found check_485e4db4bdc5_5 e false = false :=
  support_iff check_485e4db4bdc5_5 e
example : tests check_485e4db4bdc5_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
