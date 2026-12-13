import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文节选
第八条（节选）　市人民政府设立名人文化资源保护利用专家库，发挥专家在名人文化资源调查认定、保护管理和合理利用中的咨询、论证、评审等作用。
专家库的设立记录
-/
def check_2a953d9968cd_8 : Rule :=
  ⟨"市人民政府", "名人文化资源保护利用专家库", .panel, false⟩
theorem rule_2a953d9968cd_8 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_2a953d9968cd_8 e ↔ e.authority "市人民政府" = .yes ∧ e.sameTarget "名人文化资源保护利用专家库" = .yes ∧
      e.panelCreated = .yes := by
  simp [hasRecord, check_2a953d9968cd_8, recorded, h]
example : tests check_2a953d9968cd_8 =
    [true, false, false, false, true, true, true, false, false] := by rfl

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文节选
第七条（节选）　市人民政府设立浙东唐诗之路文化资源保护利用专家咨询委员会，为本市编制浙东唐诗之路文化资源保护利用规划、建立资源名录等事项提供咨询意见。
委员会的设立记录
-/
def check_4f57cfc90048_7 : Rule :=
  ⟨"市人民政府", "浙东唐诗之路文化资源保护利用专家咨询委员会", .committee, false⟩
theorem rule_4f57cfc90048_7 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_4f57cfc90048_7 e ↔ e.authority "市人民政府" = .yes ∧ e.sameTarget "浙东唐诗之路文化资源保护利用专家咨询委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_4f57cfc90048_7, recorded, h]
example : tests check_4f57cfc90048_7 =
    [true, false, false, false, true, true, false, true, false] := by rfl

end LocalLaw.Supplement
