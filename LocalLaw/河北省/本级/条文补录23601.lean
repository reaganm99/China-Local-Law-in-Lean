import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
原文节选
第二十六条（节选）　实施本办法第十二条第（一）项行为的，由工商、城建行政管理部门责令其改正，并依法予以处罚。
指定单位办理及其前提
-/
def check_49adac10ca29_26 : Rule :=
  ⟨"工商、城建行政管理部门", "责令其改正，并依法予以处罚", .responsible⟩
def applies_49adac10ca29_26 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "实施本办法第十二条第（一）项行为的" && review check_49adac10ca29_26 e == .carriedOut
theorem rule_49adac10ca29_26 (s : String → Bool) (e : Evidence) :
    applies_49adac10ca29_26 s e = true ↔ s "实施本办法第十二条第（一）项行为的" = true ∧
    e.sameCase = true ∧ e.identity "工商、城建行政管理部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "责令其改正，并依法予以处罚" = .yes ∧ e.conditions = .yes ∧ e.action "工商、城建行政管理部门" "责令其改正，并依法予以处罚" = .yes := by
  unfold applies_49adac10ca29_26
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_49adac10ca29_26 e
example : tests check_49adac10ca29_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_49adac10ca29_26 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
