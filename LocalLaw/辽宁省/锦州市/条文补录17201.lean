import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《锦州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9e01a779cb
原文节选
第十六条（节选）　市、县（市、区）人民政府农业农村等有关部门应当在各自职责范围内推广高效低毒低残留农药和测土配方施肥技术，指导农业生产经营者科学合理使用农药和化肥，减少大气污染物排放。
明确要求的主语或事项与履行记录
-/
def check_a29ee4c416a5_16 : Rule :=
  ⟨"市、县（市、区）人民政府农业农村等有关部门", .subject, "应当在各自职责范围内推广高效低毒低残留农药和测土配方施肥技术，指导农业生产经营者科学合理使用农药和化肥，减少大气污染物排放"⟩
theorem rule_a29ee4c416a5_16 (e : Evidence) :
    review check_a29ee4c416a5_16 e = .supports ↔ e.scope check_a29ee4c416a5_16.lead = .yes ∧
      e.subject check_a29ee4c416a5_16.lead = .yes ∧ frameMatches check_a29ee4c416a5_16 e = .yes ∧ e.excepted = .no ∧
      found check_a29ee4c416a5_16 e true = true ∧ found check_a29ee4c416a5_16 e false = false :=
  support_iff check_a29ee4c416a5_16 e
example : tests check_a29ee4c416a5_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
