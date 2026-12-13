import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文节选
第六条（节选）　市人民政府设立襄阳古城保护专家咨询委员会，负责对古城保护规划、保护名录编制、调整，古城修缮以及建设管理等重大事项进行评估论证，提出决策咨询意见。
委员会的设立记录
-/
def check_afa446c5bbe6_6 : Rule :=
  ⟨"市人民政府", "襄阳古城保护专家咨询委员会", .committee, false⟩
theorem rule_afa446c5bbe6_6 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_afa446c5bbe6_6 e ↔ e.authority "市人民政府" = .yes ∧ e.sameTarget "襄阳古城保护专家咨询委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_afa446c5bbe6_6, recorded, h]
example : tests check_afa446c5bbe6_6 =
    [true, false, false, false, true, true, false, true, false] := by rfl

end LocalLaw.Supplement
