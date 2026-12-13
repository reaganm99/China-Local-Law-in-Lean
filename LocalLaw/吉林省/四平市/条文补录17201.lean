import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《四平市物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b712ead29a1
原文节选
第十三条（节选）　对已有的污染设施，应当限期治理；
明确要求的主语或事项与履行记录
-/
def check_acbcc32b65b7_13 : Rule :=
  ⟨"对已有的污染设施，", .subject, "应当限期治理"⟩
theorem rule_acbcc32b65b7_13 (e : Evidence) :
    review check_acbcc32b65b7_13 e = .supports ↔ e.scope check_acbcc32b65b7_13.lead = .yes ∧
      e.subject check_acbcc32b65b7_13.lead = .yes ∧ frameMatches check_acbcc32b65b7_13 e = .yes ∧ e.excepted = .no ∧
      found check_acbcc32b65b7_13 e true = true ∧ found check_acbcc32b65b7_13 e false = false :=
  support_iff check_acbcc32b65b7_13 e
example : tests check_acbcc32b65b7_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
