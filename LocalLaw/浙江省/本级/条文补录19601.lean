import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第三十五条（节选）　维护由县（市、区）、乡镇负责。
指定事项与负责主体
-/
def check_572cf33c114c_35 : Rule :=
  ⟨"县（市、区）、乡镇", "维护", .responsible⟩
def applies_572cf33c114c_35 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "维护" && review check_572cf33c114c_35 e == .carriedOut
theorem rule_572cf33c114c_35 (s : String → Bool) (e : Evidence) :
    applies_572cf33c114c_35 s e = true ↔ s "维护" = true ∧
    e.sameCase = true ∧ e.identity "县（市、区）、乡镇" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "维护" = .yes ∧ e.conditions = .yes ∧ e.action "县（市、区）、乡镇" "维护" = .yes := by
  unfold applies_572cf33c114c_35
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_572cf33c114c_35 e
example : tests check_572cf33c114c_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_572cf33c114c_35 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
