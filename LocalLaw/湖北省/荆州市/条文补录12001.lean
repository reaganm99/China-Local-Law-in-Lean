import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第六条（节选）　市人民政府设立古城保护专家委员会。
委员会的设立记录
-/
def check_be6abbd573cf_6 : Rule :=
  ⟨"市人民政府", "古城保护专家委员会", .committee, false⟩
theorem rule_be6abbd573cf_6 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_be6abbd573cf_6 e ↔ e.authority "市人民政府" = .yes ∧ e.sameTarget "古城保护专家委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_be6abbd573cf_6, recorded, h]
example : tests check_be6abbd573cf_6 =
    [true, false, false, false, true, true, false, true, false] := by rfl

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第三十四条（节选）　市人民政府设立古城保护利用专项资金，鼓励和引导社会资本参与古城保护利用。
基金或专项资金的设立记录
-/
def check_be6abbd573cf_34 : Rule :=
  ⟨"市人民政府", "古城保护利用专项资金", .fund, false⟩
theorem rule_be6abbd573cf_34 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_be6abbd573cf_34 e ↔ e.authority "市人民政府" = .yes ∧ e.sameTarget "古城保护利用专项资金" = .yes ∧
      e.fundCreated = .yes := by
  simp [hasRecord, check_be6abbd573cf_34, recorded, h]
example : tests check_be6abbd573cf_34 =
    [true, false, false, false, true, false, true, true, false] := by rfl

end LocalLaw.Supplement
