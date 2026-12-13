import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第十三条（节选）　用人单位安排劳动者参加上岗前培训、学习的，劳动关系自劳动者参加之日起建立。
列明单位的具体履职事项
-/
def check_8878110c6bcf_13 : Rule :=
  ⟨"用人单位", "安排劳动者参加上岗前培训、学习的，劳动关系自劳动者参加之日起建立", .responsible⟩
def applies_8878110c6bcf_13 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_8878110c6bcf_13 e == .carriedOut
theorem rule_8878110c6bcf_13 (s : String → Bool) (e : Evidence) :
    applies_8878110c6bcf_13 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "用人单位" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "安排劳动者参加上岗前培训、学习的，劳动关系自劳动者参加之日起建立" = .yes ∧ e.conditions = .yes ∧ e.action "用人单位" "安排劳动者参加上岗前培训、学习的，劳动关系自劳动者参加之日起建立" = .yes := by
  unfold applies_8878110c6bcf_13
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_8878110c6bcf_13 e
example : tests check_8878110c6bcf_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_8878110c6bcf_13 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
