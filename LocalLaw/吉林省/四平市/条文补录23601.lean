import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《四平市物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b712ead29a1
原文节选
第十一条（节选）　（二）消防救援机构负责指导物质文化遗产保护责任人开展消防安全工作；
列明单位的具体履职事项
-/
def check_acbcc32b65b7_11 : Rule :=
  ⟨"（二）消防救援机构", "负责指导物质文化遗产保护责任人开展消防安全工作", .responsible⟩
def applies_acbcc32b65b7_11 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_acbcc32b65b7_11 e == .carriedOut
theorem rule_acbcc32b65b7_11 (s : String → Bool) (e : Evidence) :
    applies_acbcc32b65b7_11 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "（二）消防救援机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责指导物质文化遗产保护责任人开展消防安全工作" = .yes ∧ e.conditions = .yes ∧ e.action "（二）消防救援机构" "负责指导物质文化遗产保护责任人开展消防安全工作" = .yes := by
  unfold applies_acbcc32b65b7_11
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_acbcc32b65b7_11 e
example : tests check_acbcc32b65b7_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_acbcc32b65b7_11 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
