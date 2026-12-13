import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《大理白族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3
原文节选
第十三条（节选）　村民负责其住宅庭院、房前屋后、承包田地的清洁，按照要求处置生产生活垃圾、废弃物和污水，保持清洁卫生。
职责分配中的具体承办事项
-/
def check_aa0fa60bb8b3_13 : Rule :=
  ⟨"村民", "负责其住宅庭院、房前屋后、承包田地的清洁", .responsible⟩
def applies_aa0fa60bb8b3_13 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_aa0fa60bb8b3_13 e == .carriedOut
theorem rule_aa0fa60bb8b3_13 (s : String → Bool) (e : Evidence) :
    applies_aa0fa60bb8b3_13 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "村民" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责其住宅庭院、房前屋后、承包田地的清洁" = .yes ∧ e.conditions = .yes ∧ e.action "村民" "负责其住宅庭院、房前屋后、承包田地的清洁" = .yes := by
  unfold applies_aa0fa60bb8b3_13
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_aa0fa60bb8b3_13 e
example : tests check_aa0fa60bb8b3_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_aa0fa60bb8b3_13 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
