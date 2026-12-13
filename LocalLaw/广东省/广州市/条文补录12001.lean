import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第五十四条（节选）　市人民政府设立知识产权发展专项资金，用于知识产权的创造、运用、保护和管理，引导企业加大对知识产权的投入。
基金或专项资金的设立记录
-/
def check_ff3556877d73_54 : Rule :=
  ⟨"市人民政府", "知识产权发展专项资金", .fund, false⟩
theorem rule_ff3556877d73_54 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_ff3556877d73_54 e ↔ e.authority "市人民政府" = .yes ∧ e.sameTarget "知识产权发展专项资金" = .yes ∧
      e.fundCreated = .yes := by
  simp [hasRecord, check_ff3556877d73_54, recorded, h]
example : tests check_ff3556877d73_54 =
    [true, false, false, false, true, false, true, true, false] := by rfl

end LocalLaw.Supplement
