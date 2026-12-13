import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第三十六条（节选）　综合管廊运行维护和管理由综合管廊运营单位负责，入廊管线运行维护和日常管理由管线权属单位负责。
指定承办关系与权限
-/
def check_7b5d1b11c9b6_36 : Rule :=
  ⟨"综合管廊运营单位", "综合管廊运行维护和管理", .responsible⟩
def applies_7b5d1b11c9b6_36 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_7b5d1b11c9b6_36 e == .carriedOut
theorem rule_7b5d1b11c9b6_36 (s : String → Bool) (e : Evidence) :
    applies_7b5d1b11c9b6_36 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "综合管廊运营单位" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "综合管廊运行维护和管理" = .yes ∧ e.conditions = .yes ∧ e.action "综合管廊运营单位" "综合管廊运行维护和管理" = .yes := by
  unfold applies_7b5d1b11c9b6_36
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_7b5d1b11c9b6_36 e
example : tests check_7b5d1b11c9b6_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_7b5d1b11c9b6_36 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
