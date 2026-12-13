import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《西藏自治区人民代表大会常务委员会地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856bd2c1613
原文节选
第二条（节选）　自治区人民代表大会常务委员会设立地区工作委员会。
委员会的设立记录
-/
def check_0e96f363da99_2 : Rule :=
  ⟨"自治区人民代表大会常务委员会", "地区工作委员会", .committee, false⟩
theorem rule_0e96f363da99_2 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_0e96f363da99_2 e ↔ e.authority "自治区人民代表大会常务委员会" = .yes ∧ e.sameTarget "地区工作委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_0e96f363da99_2, recorded, h]
example : tests check_0e96f363da99_2 =
    [true, false, false, false, true, true, false, true, false] := by rfl

end LocalLaw.Supplement
