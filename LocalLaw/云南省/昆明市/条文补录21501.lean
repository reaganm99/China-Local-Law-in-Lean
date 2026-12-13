import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第七条（节选）　市人民代表大会专门委员会、常务委员会工作委员会（以下简称有关委员会）依法行使审议、研究地方性法规案的职权。
职责分配中的具体承办事项
-/
def check_ad2f08168a05_7 : Rule :=
  ⟨"市人民代表大会专门委员会、常务委员会工作委员会（以下简称有关委员会）", "依法行使审议、研究地方性法规案的职权", .responsible⟩
def applies_ad2f08168a05_7 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_ad2f08168a05_7 e == .carriedOut
theorem rule_ad2f08168a05_7 (s : String → Bool) (e : Evidence) :
    applies_ad2f08168a05_7 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "市人民代表大会专门委员会、常务委员会工作委员会（以下简称有关委员会）" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依法行使审议、研究地方性法规案的职权" = .yes ∧ e.conditions = .yes ∧ e.action "市人民代表大会专门委员会、常务委员会工作委员会（以下简称有关委员会）" "依法行使审议、研究地方性法规案的职权" = .yes := by
  unfold applies_ad2f08168a05_7
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_ad2f08168a05_7 e
example : tests check_ad2f08168a05_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_ad2f08168a05_7 (fun _ => false) e = false := rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第三十二条（节选）　城市公共供水设施设备的维护和管理由城市公共供水单位负责。
指定承办关系与权限
-/
def check_bc9b53592022_32 : Rule :=
  ⟨"城市公共供水单位", "城市公共供水设施设备的维护和管理", .responsible⟩
def applies_bc9b53592022_32 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_bc9b53592022_32 e == .carriedOut
theorem rule_bc9b53592022_32 (s : String → Bool) (e : Evidence) :
    applies_bc9b53592022_32 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "城市公共供水单位" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "城市公共供水设施设备的维护和管理" = .yes ∧ e.conditions = .yes ∧ e.action "城市公共供水单位" "城市公共供水设施设备的维护和管理" = .yes := by
  unfold applies_bc9b53592022_32
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_bc9b53592022_32 e
example : tests check_bc9b53592022_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_bc9b53592022_32 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
