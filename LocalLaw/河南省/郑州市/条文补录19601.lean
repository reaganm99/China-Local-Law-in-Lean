import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《郑州市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6
原文节选
第十条（节选）　专职督学由本级人民政府任免，兼职督学由本级人民政府聘任。
指定办理主体与事项
-/
def check_e4da6c259e93_10 : Rule :=
  ⟨"本级人民政府", "任免", .responsible⟩
def applies_e4da6c259e93_10 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "专职督学" && review check_e4da6c259e93_10 e == .carriedOut
theorem rule_e4da6c259e93_10 (s : String → Bool) (e : Evidence) :
    applies_e4da6c259e93_10 s e = true ↔ s "专职督学" = true ∧
    e.sameCase = true ∧ e.identity "本级人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "任免" = .yes ∧ e.conditions = .yes ∧ e.action "本级人民政府" "任免" = .yes := by
  unfold applies_e4da6c259e93_10
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_e4da6c259e93_10 e
example : tests check_e4da6c259e93_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_e4da6c259e93_10 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
