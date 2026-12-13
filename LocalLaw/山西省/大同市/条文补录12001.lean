import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第三十一条（节选）　乡、镇人民代表大会设立代表资格审查委员会。
委员会的设立记录
-/
def check_5b8472ceeae1_31 : Rule :=
  ⟨"乡、镇人民代表大会", "代表资格审查委员会", .committee, false⟩
theorem rule_5b8472ceeae1_31 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_5b8472ceeae1_31 e ↔ e.authority "乡、镇人民代表大会" = .yes ∧ e.sameTarget "代表资格审查委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_5b8472ceeae1_31, recorded, h]
example : tests check_5b8472ceeae1_31 =
    [true, false, false, false, true, true, false, true, false] := by rfl

end LocalLaw.Supplement
