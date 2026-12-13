import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《山东省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ea786ccc
原文节选
第十九条（节选）　前款所规定场所的具体周边距离，依照《集会游行示威法》由省人民政府规定。
指定办理主体与事项
-/
def check_97c81e100efc_19 : Rule :=
  ⟨"省人民政府", "规定", .responsible⟩
def applies_97c81e100efc_19 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "前款所规定场所的具体周边距离，依照《集会游行示威法》" && review check_97c81e100efc_19 e == .carriedOut
theorem rule_97c81e100efc_19 (s : String → Bool) (e : Evidence) :
    applies_97c81e100efc_19 s e = true ↔ s "前款所规定场所的具体周边距离，依照《集会游行示威法》" = true ∧
    e.sameCase = true ∧ e.identity "省人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "规定" = .yes ∧ e.conditions = .yes ∧ e.action "省人民政府" "规定" = .yes := by
  unfold applies_97c81e100efc_19
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_97c81e100efc_19 e
example : tests check_97c81e100efc_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_97c81e100efc_19 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
