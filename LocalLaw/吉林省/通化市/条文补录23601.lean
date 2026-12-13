import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第三条（节选）　主任会议处理常务委员会的重要日常工作。
列明单位的具体履职事项
-/
def check_9b4706e3e2e7_3 : Rule :=
  ⟨"主任会议", "处理常务委员会的重要日常工作", .responsible⟩
def applies_9b4706e3e2e7_3 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_9b4706e3e2e7_3 e == .carriedOut
theorem rule_9b4706e3e2e7_3 (s : String → Bool) (e : Evidence) :
    applies_9b4706e3e2e7_3 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "主任会议" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "处理常务委员会的重要日常工作" = .yes ∧ e.conditions = .yes ∧ e.action "主任会议" "处理常务委员会的重要日常工作" = .yes := by
  unfold applies_9b4706e3e2e7_3
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_9b4706e3e2e7_3 e
example : tests check_9b4706e3e2e7_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_9b4706e3e2e7_3 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
