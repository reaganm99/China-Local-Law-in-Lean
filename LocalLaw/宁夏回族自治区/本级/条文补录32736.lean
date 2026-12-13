import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第十五条（节选）　乡、镇人民代表大会代表向代表大会提出的建议、批评和意见，由主席团交有关机关和单位研究办理并负责答复。
指定单位办理及其前提
-/
def check_2cc02d9c2927_15 : Rule :=
  ⟨"主席团交有关机关和单位", "研究办理并负责答复", .responsible⟩
def applies_2cc02d9c2927_15 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "乡、镇人民代表大会代表向代表大会提出的建议、批评和意见" && review check_2cc02d9c2927_15 e == .carriedOut
theorem rule_2cc02d9c2927_15 (s : String → Bool) (e : Evidence) :
    applies_2cc02d9c2927_15 s e = true ↔ s "乡、镇人民代表大会代表向代表大会提出的建议、批评和意见" = true ∧
    e.sameCase = true ∧ e.identity "主席团交有关机关和单位" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "研究办理并负责答复" = .yes ∧ e.conditions = .yes ∧ e.action "主席团交有关机关和单位" "研究办理并负责答复" = .yes := by
  unfold applies_2cc02d9c2927_15
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_2cc02d9c2927_15 e
example : tests check_2cc02d9c2927_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_2cc02d9c2927_15 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
