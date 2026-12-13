import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第三十四条（节选）　市、区人民政府设立节能专项资金。
基金或专项资金的设立记录
-/
def check_ea9fad361c4a_34 : Rule :=
  ⟨"市、区人民政府", "节能专项资金", .fund, false⟩
theorem rule_ea9fad361c4a_34 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_ea9fad361c4a_34 e ↔ e.authority "市、区人民政府" = .yes ∧ e.sameTarget "节能专项资金" = .yes ∧
      e.fundCreated = .yes := by
  simp [hasRecord, check_ea9fad361c4a_34, recorded, h]
example : tests check_ea9fad361c4a_34 =
    [true, false, false, false, true, false, true, true, false] := by rfl

end LocalLaw.Supplement
