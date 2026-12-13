import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第三条（节选）　县级以上人民政府设立母婴保健专项资金，并逐步增加投入，促进母婴保健事业发展。
基金或专项资金的设立记录
-/
def check_e2026acef7d8_3 : Rule :=
  ⟨"县级以上人民政府", "母婴保健专项资金", .fund, false⟩
theorem rule_e2026acef7d8_3 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_e2026acef7d8_3 e ↔ e.authority "县级以上人民政府" = .yes ∧ e.sameTarget "母婴保健专项资金" = .yes ∧
      e.fundCreated = .yes := by
  simp [hasRecord, check_e2026acef7d8_3, recorded, h]
example : tests check_e2026acef7d8_3 =
    [true, false, false, false, true, false, true, true, false] := by rfl

end LocalLaw.Supplement
