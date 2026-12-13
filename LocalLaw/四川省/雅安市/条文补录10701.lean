import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第十七条（节选）　年度立法计划应当包含地方立法项目、提案人、送审时间、提出审议意见的市人民代表大会专门委员会或者提出审查意见的常务委员会工作机构等内容。
主语或事项与履行记录
-/
def check_6a796ffe9ec2_17 : Rule :=
  ⟨"年度立法计划", .subject, "应当包含地方立法项目、提案人、送审时间、提出审议意见的市人民代表大会专门委员会或者提出审查意见的常务委员会工作机构等内容"⟩
theorem rule_6a796ffe9ec2_17 (e : Evidence) :
    review check_6a796ffe9ec2_17 e = .supports ↔ e.scope check_6a796ffe9ec2_17.lead = .yes ∧
      e.subject check_6a796ffe9ec2_17.lead = .yes ∧ frameMatches check_6a796ffe9ec2_17 e = .yes ∧ e.excepted = .no ∧
      found check_6a796ffe9ec2_17 e true = true ∧ found check_6a796ffe9ec2_17 e false = false :=
  support_iff check_6a796ffe9ec2_17 e
example : tests check_6a796ffe9ec2_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
