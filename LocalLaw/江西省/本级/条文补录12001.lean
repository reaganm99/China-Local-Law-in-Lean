import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第二十七条（节选）　乡镇人民代表大会设立代表资格审查委员会，其任期与本届人民代表大会任期相同。
委员会的设立记录
-/
def check_7056a9596333_27 : Rule :=
  ⟨"乡镇人民代表大会", "代表资格审查委员会", .committee, false⟩
theorem rule_7056a9596333_27 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_7056a9596333_27 e ↔ e.authority "乡镇人民代表大会" = .yes ∧ e.sameTarget "代表资格审查委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_7056a9596333_27, recorded, h]
example : tests check_7056a9596333_27 =
    [true, false, false, false, true, true, false, true, false] := by rfl

end LocalLaw.Supplement
