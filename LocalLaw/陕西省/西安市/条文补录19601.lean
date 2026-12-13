import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第二十九条（节选）　市公园行政主管部门负责制定本市公园管理服务规范和技术养护规范，指导公园管理单位的日常管理服务和养护工作。
职责主体与前置条件
-/
def check_429505fb179b_29 : Rule :=
  ⟨"市公园行政主管部门", "制定本市公园管理服务规范和技术养护规范", .responsible⟩
def applies_429505fb179b_29 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_429505fb179b_29 e == .carriedOut
theorem rule_429505fb179b_29 (s : String → Bool) (e : Evidence) :
    applies_429505fb179b_29 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "市公园行政主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "制定本市公园管理服务规范和技术养护规范" = .yes ∧ e.conditions = .yes ∧ e.action "市公园行政主管部门" "制定本市公园管理服务规范和技术养护规范" = .yes := by
  unfold applies_429505fb179b_29
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_429505fb179b_29 e
example : tests check_429505fb179b_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_429505fb179b_29 (fun _ => false) e = false := rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第二十五条（节选）　除城管和交通部门负责管理维护以外的其他道路，由产权管理单位负责管护和保洁。
职责主体与前置条件
-/
def check_725e4391ea74_25 : Rule :=
  ⟨"除城管和交通部门", "管理维护以外的其他道路", .responsible⟩
def applies_725e4391ea74_25 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_725e4391ea74_25 e == .carriedOut
theorem rule_725e4391ea74_25 (s : String → Bool) (e : Evidence) :
    applies_725e4391ea74_25 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "除城管和交通部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "管理维护以外的其他道路" = .yes ∧ e.conditions = .yes ∧ e.action "除城管和交通部门" "管理维护以外的其他道路" = .yes := by
  unfold applies_725e4391ea74_25
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_725e4391ea74_25 e
example : tests check_725e4391ea74_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_725e4391ea74_25 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
