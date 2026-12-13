import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第二十三条（节选）　市、县两级人民政府农业农村及其他有关部门，应当采取措施，指导农业生产者科学、合理地使用化肥和农药，组织推广生物防治、物理防治、测土配方施肥技术和使用高效低毒低残留农药，控制化肥和农药过量使用，科学处置农用薄膜、农作物秸秆等农业废弃物，防止造成水体污染。
明确要求的主语或事项与履行记录
-/
def check_8f5c0d76b74b_23 : Rule :=
  ⟨"市、县两级人民政府农业农村及其他有关部门，", .subject, "应当采取措施，指导农业生产者科学、合理地使用化肥和农药，组织推广生物防治、物理防治、测土配方施肥技术和使用高效低毒低残留农药，控制化肥和农药过量使用，科学处置农用薄膜、农作物秸秆等农业废弃物，防止造成水体污染"⟩
theorem rule_8f5c0d76b74b_23 (e : Evidence) :
    review check_8f5c0d76b74b_23 e = .supports ↔ e.scope check_8f5c0d76b74b_23.lead = .yes ∧
      e.subject check_8f5c0d76b74b_23.lead = .yes ∧ frameMatches check_8f5c0d76b74b_23 e = .yes ∧ e.excepted = .no ∧
      found check_8f5c0d76b74b_23 e true = true ∧ found check_8f5c0d76b74b_23 e false = false :=
  support_iff check_8f5c0d76b74b_23 e
example : tests check_8f5c0d76b74b_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
