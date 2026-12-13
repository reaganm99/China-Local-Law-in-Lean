import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文节选
第三十一条（节选）　公共场所、单位和居民住宅区的管理者负责区域内电动自行车停放秩序和充电安全管理，及时劝阻和制止违规停放、充电的行为。
职责主体与前置条件
-/
def check_b2dfcd624314_31 : Rule :=
  ⟨"公共场所、单位和居民住宅区的管理者", "区域内电动自行车停放秩序和充电安全管理", .responsible⟩
def applies_b2dfcd624314_31 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_b2dfcd624314_31 e == .carriedOut
theorem rule_b2dfcd624314_31 (s : String → Bool) (e : Evidence) :
    applies_b2dfcd624314_31 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "公共场所、单位和居民住宅区的管理者" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "区域内电动自行车停放秩序和充电安全管理" = .yes ∧ e.conditions = .yes ∧ e.action "公共场所、单位和居民住宅区的管理者" "区域内电动自行车停放秩序和充电安全管理" = .yes := by
  unfold applies_b2dfcd624314_31
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_b2dfcd624314_31 e
example : tests check_b2dfcd624314_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_b2dfcd624314_31 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
