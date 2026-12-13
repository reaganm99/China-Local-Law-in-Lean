import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第十条（节选）　自治州、县（市）文化主管部门应当对境外组织或者个人经依法批准，在自治州境内开展的非物质文化遗产调查活动实施监督和管理。
主语或事项与履行记录
-/
def check_5ec0b2def8e8_10 : Rule :=
  ⟨"自治州、县（市）文化主管部门", .subject, "应当对境外组织或者个人经依法批准，在自治州境内开展的非物质文化遗产调查活动实施监督和管理"⟩
theorem rule_5ec0b2def8e8_10 (e : Evidence) :
    review check_5ec0b2def8e8_10 e = .supports ↔ e.scope check_5ec0b2def8e8_10.lead = .yes ∧
      e.subject check_5ec0b2def8e8_10.lead = .yes ∧ frameMatches check_5ec0b2def8e8_10 e = .yes ∧ e.excepted = .no ∧
      found check_5ec0b2def8e8_10 e true = true ∧ found check_5ec0b2def8e8_10 e false = false :=
  support_iff check_5ec0b2def8e8_10 e
example : tests check_5ec0b2def8e8_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
