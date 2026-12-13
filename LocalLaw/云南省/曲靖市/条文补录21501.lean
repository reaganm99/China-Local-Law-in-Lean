import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第九条（节选）　市人民代表大会专门委员会、市人大常委会工作委员会（以下统称有关委员会）依法行使审议、研究地方性法规案的职权。
职责分配中的具体承办事项
-/
def check_79d7e9ae22cb_9 : Rule :=
  ⟨"市人民代表大会专门委员会、市人大常委会工作委员会（以下统称有关委员会）", "依法行使审议、研究地方性法规案的职权", .responsible⟩
def applies_79d7e9ae22cb_9 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_79d7e9ae22cb_9 e == .carriedOut
theorem rule_79d7e9ae22cb_9 (s : String → Bool) (e : Evidence) :
    applies_79d7e9ae22cb_9 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "市人民代表大会专门委员会、市人大常委会工作委员会（以下统称有关委员会）" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依法行使审议、研究地方性法规案的职权" = .yes ∧ e.conditions = .yes ∧ e.action "市人民代表大会专门委员会、市人大常委会工作委员会（以下统称有关委员会）" "依法行使审议、研究地方性法规案的职权" = .yes := by
  unfold applies_79d7e9ae22cb_9
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_79d7e9ae22cb_9 e
example : tests check_79d7e9ae22cb_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_79d7e9ae22cb_9 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
