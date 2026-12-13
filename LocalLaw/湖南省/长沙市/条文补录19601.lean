import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第五条（节选）　宁乡市人民政府设立的沩山风景名胜区管理机构具体负责沩山风景名胜区资源的保护、利用和统一管理工作。
职责主体与前置条件
-/
def check_169b04385274_5 : Rule :=
  ⟨"宁乡市人民政府设立的沩山风景名胜区管理机构", "沩山风景名胜区资源的保护、利用和统一管理工作", .responsible⟩
def applies_169b04385274_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_169b04385274_5 e == .carriedOut
theorem rule_169b04385274_5 (s : String → Bool) (e : Evidence) :
    applies_169b04385274_5 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "宁乡市人民政府设立的沩山风景名胜区管理机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "沩山风景名胜区资源的保护、利用和统一管理工作" = .yes ∧ e.conditions = .yes ∧ e.action "宁乡市人民政府设立的沩山风景名胜区管理机构" "沩山风景名胜区资源的保护、利用和统一管理工作" = .yes := by
  unfold applies_169b04385274_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_169b04385274_5 e
example : tests check_169b04385274_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_169b04385274_5 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
