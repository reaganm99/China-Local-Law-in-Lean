import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第七条（节选）　市人民政府设立轨道交通建设发展专项资金，建立轨道交通建设和运营资金长效保障机制。
基金或专项资金的设立记录
-/
def check_29712bb6cde3_7 : Rule :=
  ⟨"市人民政府", "轨道交通建设发展专项资金", .fund, false⟩
theorem rule_29712bb6cde3_7 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_29712bb6cde3_7 e ↔ e.authority "市人民政府" = .yes ∧ e.sameTarget "轨道交通建设发展专项资金" = .yes ∧
      e.fundCreated = .yes := by
  simp [hasRecord, check_29712bb6cde3_7, recorded, h]
example : tests check_29712bb6cde3_7 =
    [true, false, false, false, true, false, true, true, false] := by rfl

end LocalLaw.Supplement
