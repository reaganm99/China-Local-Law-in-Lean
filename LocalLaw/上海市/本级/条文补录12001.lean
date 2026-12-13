import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第十二条（节选）　市、区人民代表大会常务委员会设立代表工作委员会，作为常务委员会的工作机构。
委员会的设立记录
-/
def check_862463fa6200_12 : Rule :=
  ⟨"市、区人民代表大会常务委员会", "代表工作委员会", .committee, false⟩
theorem rule_862463fa6200_12 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_862463fa6200_12 e ↔ e.authority "市、区人民代表大会常务委员会" = .yes ∧ e.sameTarget "代表工作委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_862463fa6200_12, recorded, h]
example : tests check_862463fa6200_12 =
    [true, false, false, false, true, true, false, true, false] := by rfl

end LocalLaw.Supplement
