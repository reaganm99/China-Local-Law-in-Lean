import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第十条（节选）　跨行政区域的涑水河流域生态修复与保护纠纷，由流域内县（市、区）人民政府协商解决，协商不成的由市人民政府协调解决。
指定办理主体与事项
-/
def check_9e1b5bf1216a_10 : Rule :=
  ⟨"流域内县（市、区）人民政府", "协商解决", .responsible⟩
def applies_9e1b5bf1216a_10 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "跨行政区域的涑水河流域生态修复与保护纠纷" && review check_9e1b5bf1216a_10 e == .carriedOut
theorem rule_9e1b5bf1216a_10 (s : String → Bool) (e : Evidence) :
    applies_9e1b5bf1216a_10 s e = true ↔ s "跨行政区域的涑水河流域生态修复与保护纠纷" = true ∧
    e.sameCase = true ∧ e.identity "流域内县（市、区）人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "协商解决" = .yes ∧ e.conditions = .yes ∧ e.action "流域内县（市、区）人民政府" "协商解决" = .yes := by
  unfold applies_9e1b5bf1216a_10
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_9e1b5bf1216a_10 e
example : tests check_9e1b5bf1216a_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_9e1b5bf1216a_10 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
