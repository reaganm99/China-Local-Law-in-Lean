import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《博尔塔拉蒙古自治州农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611591b824f47
原文节选
第五条（节选）　自治州、县（市）人民政府林业和草原主管部门负责本行政区域内农田防护林的规划、建设、保护和监督管理工作。
明示公职主体的承办范围
-/
def check_89e37bd3c846_5 : Rule :=
  ⟨"自治州、县（市）人民政府林业和草原主管部门", "负责本行政区域内农田防护林的规划、建设、保护和监督管理工作", .responsible⟩
def applies_89e37bd3c846_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_89e37bd3c846_5 e == .carriedOut
theorem rule_89e37bd3c846_5 (s : String → Bool) (e : Evidence) :
    applies_89e37bd3c846_5 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "自治州、县（市）人民政府林业和草原主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责本行政区域内农田防护林的规划、建设、保护和监督管理工作" = .yes ∧ e.conditions = .yes ∧ e.action "自治州、县（市）人民政府林业和草原主管部门" "负责本行政区域内农田防护林的规划、建设、保护和监督管理工作" = .yes := by
  unfold applies_89e37bd3c846_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_89e37bd3c846_5 e
example : tests check_89e37bd3c846_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_89e37bd3c846_5 (fun _ => false) e = false := rfl

/- 《博尔塔拉蒙古自治州农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611591b824f47
原文节选
第十四条（节选）　农田防护林由县（市）林业和草原主管部门负责建后管护；
指定单位办理及其前提
-/
def check_89e37bd3c846_14 : Rule :=
  ⟨"县（市）林业和草原主管部门", "负责建后管护", .responsible⟩
def applies_89e37bd3c846_14 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "农田防护林" && review check_89e37bd3c846_14 e == .carriedOut
theorem rule_89e37bd3c846_14 (s : String → Bool) (e : Evidence) :
    applies_89e37bd3c846_14 s e = true ↔ s "农田防护林" = true ∧
    e.sameCase = true ∧ e.identity "县（市）林业和草原主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责建后管护" = .yes ∧ e.conditions = .yes ∧ e.action "县（市）林业和草原主管部门" "负责建后管护" = .yes := by
  unfold applies_89e37bd3c846_14
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_89e37bd3c846_14 e
example : tests check_89e37bd3c846_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_89e37bd3c846_14 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
