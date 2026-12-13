import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第三十六条（节选）　常务委员会设立代表资格审查委员会，负责审查代表的选举是否符合法律规定。
委员会的设立记录
-/
def check_07c7abefa00e_36 : Rule :=
  ⟨"常务委员会", "代表资格审查委员会", .committee, false⟩
theorem rule_07c7abefa00e_36 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_07c7abefa00e_36 e ↔ e.authority "常务委员会" = .yes ∧ e.sameTarget "代表资格审查委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_07c7abefa00e_36, recorded, h]
example : tests check_07c7abefa00e_36 =
    [true, false, false, false, true, true, false, true, false] := by rfl

end LocalLaw.Supplement
