import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文节选
第七条（节选）　市人民政府设立浙东唐诗之路文化资源保护利用专家咨询委员会，为本市编制浙东唐诗之路文化资源保护利用规划、建立资源名录等事项提供咨询意见。
委员会的设立记录
-/
def check_ac19a48ff19b_7 : Rule :=
  ⟨"市人民政府", "浙东唐诗之路文化资源保护利用专家咨询委员会", .committee, false⟩
theorem rule_ac19a48ff19b_7 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_ac19a48ff19b_7 e ↔ e.authority "市人民政府" = .yes ∧ e.sameTarget "浙东唐诗之路文化资源保护利用专家咨询委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_ac19a48ff19b_7, recorded, h]
example : tests check_ac19a48ff19b_7 =
    [true, false, false, false, true, true, false, true, false] := by rfl

end LocalLaw.Supplement
