import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文节选
第七条（节选）　公安机关主管养犬管理工作，负责养犬登记，查处无证养犬、饲养烈性犬和大型犬等违法养犬行为。
职责分配中的具体承办事项
-/
def check_3802efd37c2e_7 : Rule :=
  ⟨"公安机关", "主管养犬管理工作", .responsible⟩
def applies_3802efd37c2e_7 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_3802efd37c2e_7 e == .carriedOut
theorem rule_3802efd37c2e_7 (s : String → Bool) (e : Evidence) :
    applies_3802efd37c2e_7 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "公安机关" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "主管养犬管理工作" = .yes ∧ e.conditions = .yes ∧ e.action "公安机关" "主管养犬管理工作" = .yes := by
  unfold applies_3802efd37c2e_7
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_3802efd37c2e_7 e
example : tests check_3802efd37c2e_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_3802efd37c2e_7 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
