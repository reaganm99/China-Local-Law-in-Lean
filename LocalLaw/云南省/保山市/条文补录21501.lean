import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《保山市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a
原文节选
第九条（节选）　村（居）民负责其入户道路、住宅庭院、房前屋后、承包管理的田地、林地、水池（窖）、坝塘等区域的清洁。
职责分配中的具体承办事项
-/
def check_84cd01a5f514_9 : Rule :=
  ⟨"村（居）民", "负责其入户道路、住宅庭院、房前屋后、承包管理的田地、林地、水池（窖）、坝塘等区域的清洁", .responsible⟩
def applies_84cd01a5f514_9 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_84cd01a5f514_9 e == .carriedOut
theorem rule_84cd01a5f514_9 (s : String → Bool) (e : Evidence) :
    applies_84cd01a5f514_9 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "村（居）民" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责其入户道路、住宅庭院、房前屋后、承包管理的田地、林地、水池（窖）、坝塘等区域的清洁" = .yes ∧ e.conditions = .yes ∧ e.action "村（居）民" "负责其入户道路、住宅庭院、房前屋后、承包管理的田地、林地、水池（窖）、坝塘等区域的清洁" = .yes := by
  unfold applies_84cd01a5f514_9
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_84cd01a5f514_9 e
example : tests check_84cd01a5f514_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_84cd01a5f514_9 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
