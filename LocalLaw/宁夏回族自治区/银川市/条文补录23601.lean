import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《银川经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815dfd956a9
原文节选
第十七条（节选）　开发区管委会设立专利资助资金，用于资助开发区内企事业单位及个人开展科技创新、申请专利及实施专利。
列明单位的具体履职事项
-/
def check_d8d1d272783e_17 : Rule :=
  ⟨"开发区管委会", "设立专利资助资金，用于资助开发区内企事业单位及个人开展科技创新、申请专利及实施专利", .responsible⟩
def applies_d8d1d272783e_17 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_d8d1d272783e_17 e == .carriedOut
theorem rule_d8d1d272783e_17 (s : String → Bool) (e : Evidence) :
    applies_d8d1d272783e_17 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "开发区管委会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "设立专利资助资金，用于资助开发区内企事业单位及个人开展科技创新、申请专利及实施专利" = .yes ∧ e.conditions = .yes ∧ e.action "开发区管委会" "设立专利资助资金，用于资助开发区内企事业单位及个人开展科技创新、申请专利及实施专利" = .yes := by
  unfold applies_d8d1d272783e_17
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_d8d1d272783e_17 e
example : tests check_d8d1d272783e_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_d8d1d272783e_17 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
