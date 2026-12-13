import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第五条（节选）　常务委员会设立代表资格审查委员会，负责省人民代表大会代表资格的审查，并提请常务委员会确认。
委员会的设立记录
-/
def check_091aa65d4696_5 : Rule :=
  ⟨"常务委员会", "代表资格审查委员会", .committee, false⟩
theorem rule_091aa65d4696_5 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_091aa65d4696_5 e ↔ e.authority "常务委员会" = .yes ∧ e.sameTarget "代表资格审查委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_091aa65d4696_5, recorded, h]
example : tests check_091aa65d4696_5 =
    [true, false, false, false, true, true, false, true, false] := by rfl

/- 《山西省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c417cd591ba3
原文节选
第四条（节选）　县级以上人民政府设立政府教育督导委员会，负责统筹、协调、指导本行政区域的教育督导工作，审议教育督导工作的重大事项，督促解决教育督导工作中的重大问题。
委员会的设立记录
-/
def check_27bb3d4d71c2_4 : Rule :=
  ⟨"县级以上人民政府", "政府教育督导委员会", .committee, false⟩
theorem rule_27bb3d4d71c2_4 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_27bb3d4d71c2_4 e ↔ e.authority "县级以上人民政府" = .yes ∧ e.sameTarget "政府教育督导委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_27bb3d4d71c2_4, recorded, h]
example : tests check_27bb3d4d71c2_4 =
    [true, false, false, false, true, true, false, true, false] := by rfl

end LocalLaw.Supplement
