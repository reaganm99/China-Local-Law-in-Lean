import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文节选
第二十八条（节选）　市、县级人民政府应当建立健全现代山地特色高效农业自然灾害、重大动植物疫病、农业生物灾害、农产品质量安全等风险监测、预警和应急处置机制，统筹做好灾害处置、疫病防控、市场调控、灾后恢复生产和救助帮扶工作。
明确要求的主语或事项与履行记录
-/
def check_6e353f3c5383_28 : Rule :=
  ⟨"市、县级人民政府", .subject, "应当建立健全现代山地特色高效农业自然灾害、重大动植物疫病、农业生物灾害、农产品质量安全等风险监测、预警和应急处置机制，统筹做好灾害处置、疫病防控、市场调控、灾后恢复生产和救助帮扶工作"⟩
theorem rule_6e353f3c5383_28 (e : Evidence) :
    review check_6e353f3c5383_28 e = .supports ↔ e.scope check_6e353f3c5383_28.lead = .yes ∧
      e.subject check_6e353f3c5383_28.lead = .yes ∧ frameMatches check_6e353f3c5383_28 e = .yes ∧ e.excepted = .no ∧
      found check_6e353f3c5383_28 e true = true ∧ found check_6e353f3c5383_28 e false = false :=
  support_iff check_6e353f3c5383_28 e
example : tests check_6e353f3c5383_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
