import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第五十四条（节选）　市城市供热主管部门、区人民政府、开发区管委会负责应急接管方案的制定和组织实施。
明示公职主体的承办范围
-/
def check_8899824e13c3_54 : Rule :=
  ⟨"市城市供热主管部门、区人民政府、开发区管委会", "负责应急接管方案的制定和组织实施", .responsible⟩
def applies_8899824e13c3_54 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_8899824e13c3_54 e == .carriedOut
theorem rule_8899824e13c3_54 (s : String → Bool) (e : Evidence) :
    applies_8899824e13c3_54 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "市城市供热主管部门、区人民政府、开发区管委会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责应急接管方案的制定和组织实施" = .yes ∧ e.conditions = .yes ∧ e.action "市城市供热主管部门、区人民政府、开发区管委会" "负责应急接管方案的制定和组织实施" = .yes := by
  unfold applies_8899824e13c3_54
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_8899824e13c3_54 e
example : tests check_8899824e13c3_54 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_8899824e13c3_54 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
