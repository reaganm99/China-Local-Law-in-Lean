import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《晋中市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7
原文节选
第十九条（节选）　市、县（市、区）人民政府农业农村主管部门和其他有关部门，应当采取措施，指导农业生产者科学、合理地施用化肥和农药，推广测土配方施肥技术和高效低毒低残留农药，控制化肥和农药的过量使用；
明确要求的主语或事项与履行记录
-/
def check_fab9b548bbe1_19 : Rule :=
  ⟨"市、县（市、区）人民政府农业农村主管部门和其他有关部门，", .subject, "应当采取措施，指导农业生产者科学、合理地施用化肥和农药，推广测土配方施肥技术和高效低毒低残留农药，控制化肥和农药的过量使用"⟩
theorem rule_fab9b548bbe1_19 (e : Evidence) :
    review check_fab9b548bbe1_19 e = .supports ↔ e.scope check_fab9b548bbe1_19.lead = .yes ∧
      e.subject check_fab9b548bbe1_19.lead = .yes ∧ frameMatches check_fab9b548bbe1_19 e = .yes ∧ e.excepted = .no ∧
      found check_fab9b548bbe1_19 e true = true ∧ found check_fab9b548bbe1_19 e false = false :=
  support_iff check_fab9b548bbe1_19 e
example : tests check_fab9b548bbe1_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
