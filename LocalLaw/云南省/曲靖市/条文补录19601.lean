import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第五十七条（节选）　报请批准的地方性法规，省人民代表大会常务委员会审议、审查后退回修改的，由法制委员会根据省人民代表大会常务委员会提出的修改意见进行审议、修改，提出报告，经主任会议决定，由市人民代表大会或者市人大常委会审议通过后，重新报请批准。
指定办理主体与事项
-/
def check_79d7e9ae22cb_57 : Rule :=
  ⟨"法制委员会", "根据省人民代表大会常务委员会提出的修改意见进行审议、修改", .responsible⟩
def applies_79d7e9ae22cb_57 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "报请批准的地方性法规，省人民代表大会常务委员会审议、审查后退回修改的" && review check_79d7e9ae22cb_57 e == .carriedOut
theorem rule_79d7e9ae22cb_57 (s : String → Bool) (e : Evidence) :
    applies_79d7e9ae22cb_57 s e = true ↔ s "报请批准的地方性法规，省人民代表大会常务委员会审议、审查后退回修改的" = true ∧
    e.sameCase = true ∧ e.identity "法制委员会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "根据省人民代表大会常务委员会提出的修改意见进行审议、修改" = .yes ∧ e.conditions = .yes ∧ e.action "法制委员会" "根据省人民代表大会常务委员会提出的修改意见进行审议、修改" = .yes := by
  unfold applies_79d7e9ae22cb_57
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_79d7e9ae22cb_57 e
example : tests check_79d7e9ae22cb_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_79d7e9ae22cb_57 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
