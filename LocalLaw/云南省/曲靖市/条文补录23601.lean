import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第六十三条（节选）　地方性法规解释草案由法制工作委员会研究拟订，提请主任会议决定列入市人大常委会会议议程。
指定单位办理及其前提
-/
def check_79d7e9ae22cb_63 : Rule :=
  ⟨"法制工作委员会", "研究拟订，提请主任会议决定列入市人大常委会会议议程", .responsible⟩
def applies_79d7e9ae22cb_63 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "地方性法规解释草案" && review check_79d7e9ae22cb_63 e == .carriedOut
theorem rule_79d7e9ae22cb_63 (s : String → Bool) (e : Evidence) :
    applies_79d7e9ae22cb_63 s e = true ↔ s "地方性法规解释草案" = true ∧
    e.sameCase = true ∧ e.identity "法制工作委员会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "研究拟订，提请主任会议决定列入市人大常委会会议议程" = .yes ∧ e.conditions = .yes ∧ e.action "法制工作委员会" "研究拟订，提请主任会议决定列入市人大常委会会议议程" = .yes := by
  unfold applies_79d7e9ae22cb_63
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_79d7e9ae22cb_63 e
example : tests check_79d7e9ae22cb_63 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_79d7e9ae22cb_63 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
