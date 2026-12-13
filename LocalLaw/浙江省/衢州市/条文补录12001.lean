import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第十一条（节选）　市人民政府设立南孔文化资源保护专家咨询委员会，为南孔文化资源的审查、认定以及建立和调整资源名录等事项提供咨询意见。
委员会的设立记录
-/
def check_a7216d840af1_11 : Rule :=
  ⟨"市人民政府", "南孔文化资源保护专家咨询委员会", .committee, false⟩
theorem rule_a7216d840af1_11 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_a7216d840af1_11 e ↔ e.authority "市人民政府" = .yes ∧ e.sameTarget "南孔文化资源保护专家咨询委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_a7216d840af1_11, recorded, h]
example : tests check_a7216d840af1_11 =
    [true, false, false, false, true, true, false, true, false] := by rfl

end LocalLaw.Supplement
