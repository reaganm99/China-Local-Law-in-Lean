import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《福州市科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8
原文节选
第二十条（节选）　市人民政府设立科技型中小企业技术创新资金，资助科技型中小企业开展技术创新。
基金或专项资金的设立记录
-/
def check_22c06a0b0122_20 : Rule :=
  ⟨"市人民政府", "科技型中小企业技术创新资金", .fund, false⟩
theorem rule_22c06a0b0122_20 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_22c06a0b0122_20 e ↔ e.authority "市人民政府" = .yes ∧ e.sameTarget "科技型中小企业技术创新资金" = .yes ∧
      e.fundCreated = .yes := by
  simp [hasRecord, check_22c06a0b0122_20, recorded, h]
example : tests check_22c06a0b0122_20 =
    [true, false, false, false, true, false, true, true, false] := by rfl

end LocalLaw.Supplement
