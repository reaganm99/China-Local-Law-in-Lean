import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第二十五条（节选）　公安机关负责对本省行政区域毗邻海域开展巡查，防范和查处涉及海域内的水下文物的违法犯罪行为。
职责主体与前置条件
-/
def check_a0463a945a8f_25 : Rule :=
  ⟨"公安机关", "对本省行政区域毗邻海域开展巡查", .responsible⟩
def applies_a0463a945a8f_25 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_a0463a945a8f_25 e == .carriedOut
theorem rule_a0463a945a8f_25 (s : String → Bool) (e : Evidence) :
    applies_a0463a945a8f_25 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "公安机关" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "对本省行政区域毗邻海域开展巡查" = .yes ∧ e.conditions = .yes ∧ e.action "公安机关" "对本省行政区域毗邻海域开展巡查" = .yes := by
  unfold applies_a0463a945a8f_25
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_a0463a945a8f_25 e
example : tests check_a0463a945a8f_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_a0463a945a8f_25 (fun _ => false) e = false := rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第四条（节选）　防洪工作实行政府行政首长负责制，实行统一指挥、分级分部门负责实施和流域管理与区域管理相结合的制度。
职责主体与前置条件
-/
def check_f0948cd3f72e_4 : Rule :=
  ⟨"实行统一指挥、分级分部门", "实施和流域管理与区域管理相结合的制度", .responsible⟩
def applies_f0948cd3f72e_4 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "防洪工作实行政府行政首长负责制" && review check_f0948cd3f72e_4 e == .carriedOut
theorem rule_f0948cd3f72e_4 (s : String → Bool) (e : Evidence) :
    applies_f0948cd3f72e_4 s e = true ↔ s "防洪工作实行政府行政首长负责制" = true ∧
    e.sameCase = true ∧ e.identity "实行统一指挥、分级分部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "实施和流域管理与区域管理相结合的制度" = .yes ∧ e.conditions = .yes ∧ e.action "实行统一指挥、分级分部门" "实施和流域管理与区域管理相结合的制度" = .yes := by
  unfold applies_f0948cd3f72e_4
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_f0948cd3f72e_4 e
example : tests check_f0948cd3f72e_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_f0948cd3f72e_4 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
