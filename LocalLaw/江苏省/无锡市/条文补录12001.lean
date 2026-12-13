import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第十条（节选）　市人民政府设立自然科学基金，资助开展基础研究与应用基础研究。
基金或专项资金的设立记录
-/
def check_89eadd110cc4_10 : Rule :=
  ⟨"市人民政府", "自然科学基金", .fund, false⟩
theorem rule_89eadd110cc4_10 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_89eadd110cc4_10 e ↔ e.authority "市人民政府" = .yes ∧ e.sameTarget "自然科学基金" = .yes ∧
      e.fundCreated = .yes := by
  simp [hasRecord, check_89eadd110cc4_10, recorded, h]
example : tests check_89eadd110cc4_10 =
    [true, false, false, false, true, false, true, true, false] := by rfl

end LocalLaw.Supplement
