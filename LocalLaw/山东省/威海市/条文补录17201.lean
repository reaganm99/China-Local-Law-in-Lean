import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第二十二条（节选）　市、区（县级市）人民政府农业农村主管部门应当采取有效措施，指导农业生产者科学、合理施用化肥和农药，推广测土配方施肥技术和高效低毒低残留农药，控制化肥和农药的过量使用，降低农业面源污染。
明确要求的主语或事项与履行记录
-/
def check_ccbaa8488601_22 : Rule :=
  ⟨"市、区（县级市）人民政府农业农村主管部门", .subject, "应当采取有效措施，指导农业生产者科学、合理施用化肥和农药，推广测土配方施肥技术和高效低毒低残留农药，控制化肥和农药的过量使用，降低农业面源污染"⟩
theorem rule_ccbaa8488601_22 (e : Evidence) :
    review check_ccbaa8488601_22 e = .supports ↔ e.scope check_ccbaa8488601_22.lead = .yes ∧
      e.subject check_ccbaa8488601_22.lead = .yes ∧ frameMatches check_ccbaa8488601_22 e = .yes ∧ e.excepted = .no ∧
      found check_ccbaa8488601_22 e true = true ∧ found check_ccbaa8488601_22 e false = false :=
  support_iff check_ccbaa8488601_22 e
example : tests check_ccbaa8488601_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
