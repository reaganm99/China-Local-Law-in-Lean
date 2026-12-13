import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第十八条（节选）　市卫生健康部门负责组织研究突发公共卫生事件应急医疗救治方案，并按照方案开展医疗救治的指导培训。
明示公职主体的承办范围
-/
def check_d0d3c410d074_18 : Rule :=
  ⟨"市卫生健康部门", "负责组织研究突发公共卫生事件应急医疗救治方案，并按照方案开展医疗救治的指导培训", .responsible⟩
def applies_d0d3c410d074_18 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_d0d3c410d074_18 e == .carriedOut
theorem rule_d0d3c410d074_18 (s : String → Bool) (e : Evidence) :
    applies_d0d3c410d074_18 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "市卫生健康部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责组织研究突发公共卫生事件应急医疗救治方案，并按照方案开展医疗救治的指导培训" = .yes ∧ e.conditions = .yes ∧ e.action "市卫生健康部门" "负责组织研究突发公共卫生事件应急医疗救治方案，并按照方案开展医疗救治的指导培训" = .yes := by
  unfold applies_d0d3c410d074_18
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_d0d3c410d074_18 e
example : tests check_d0d3c410d074_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_d0d3c410d074_18 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
