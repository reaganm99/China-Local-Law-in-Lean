import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《甘肃省实施《集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f99c143a58
原文节选
第二十四条（节选）　本办法执行中的具体问题由省公安厅负责解释。
指定办理主体与事项
-/
def check_2076942d25df_24 : Rule :=
  ⟨"省公安厅", "负责解释", .responsible⟩
def applies_2076942d25df_24 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本办法执行中的具体问题" && review check_2076942d25df_24 e == .carriedOut
theorem rule_2076942d25df_24 (s : String → Bool) (e : Evidence) :
    applies_2076942d25df_24 s e = true ↔ s "本办法执行中的具体问题" = true ∧
    e.sameCase = true ∧ e.identity "省公安厅" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责解释" = .yes ∧ e.conditions = .yes ∧ e.action "省公安厅" "负责解释" = .yes := by
  unfold applies_2076942d25df_24
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_2076942d25df_24 e
example : tests check_2076942d25df_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_2076942d25df_24 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
