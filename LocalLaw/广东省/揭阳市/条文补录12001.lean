import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第七条（节选）　市人民政府设立揭阳古城保护专家咨询委员会，负责对揭阳古城保护规划、保护名录、保护措施以及建设管理等重大事项进行论证和评审，提出咨询意见和决策建议。
委员会的设立记录
-/
def check_be9b879c95b4_7 : Rule :=
  ⟨"市人民政府", "揭阳古城保护专家咨询委员会", .committee, false⟩
theorem rule_be9b879c95b4_7 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_be9b879c95b4_7 e ↔ e.authority "市人民政府" = .yes ∧ e.sameTarget "揭阳古城保护专家咨询委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_be9b879c95b4_7, recorded, h]
example : tests check_be9b879c95b4_7 =
    [true, false, false, false, true, true, false, true, false] := by rfl

end LocalLaw.Supplement
