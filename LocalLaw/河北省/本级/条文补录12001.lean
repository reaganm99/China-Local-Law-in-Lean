import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第二十五条（节选）　乡镇人民代表大会设立代表资格审查委员会。
委员会的设立记录
-/
def check_adb475454362_25 : Rule :=
  ⟨"乡镇人民代表大会", "代表资格审查委员会", .committee, false⟩
theorem rule_adb475454362_25 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_adb475454362_25 e ↔ e.authority "乡镇人民代表大会" = .yes ∧ e.sameTarget "代表资格审查委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_adb475454362_25, recorded, h]
example : tests check_adb475454362_25 =
    [true, false, false, false, true, true, false, true, false] := by rfl

end LocalLaw.Supplement
