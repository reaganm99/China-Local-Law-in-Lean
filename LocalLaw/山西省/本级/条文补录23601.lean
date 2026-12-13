import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《山西省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ae841245304
原文节选
第四十条（节选）　高等学校建设教学设施免缴城市基础设施配套费。
列明单位的具体履职事项
-/
def check_ebe976809862_40 : Rule :=
  ⟨"高等学校", "建设教学设施免缴城市基础设施配套费", .responsible⟩
def applies_ebe976809862_40 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_ebe976809862_40 e == .carriedOut
theorem rule_ebe976809862_40 (s : String → Bool) (e : Evidence) :
    applies_ebe976809862_40 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "高等学校" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "建设教学设施免缴城市基础设施配套费" = .yes ∧ e.conditions = .yes ∧ e.action "高等学校" "建设教学设施免缴城市基础设施配套费" = .yes := by
  unfold applies_ebe976809862_40
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_ebe976809862_40 e
example : tests check_ebe976809862_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_ebe976809862_40 (fun _ => false) e = false := rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第九条（节选）　防震减灾领导机构检查、督促、协调和指导本行政区域内的防震减灾工作，其办事机构设在同级地震工作主管部门。
列明单位的具体履职事项
-/
def check_b45f786b6136_9 : Rule :=
  ⟨"防震减灾领导机构", "检查、督促、协调和指导本行政区域内的防震减灾工作，其办事机构设在同级地震工作主管部门", .responsible⟩
def applies_b45f786b6136_9 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_b45f786b6136_9 e == .carriedOut
theorem rule_b45f786b6136_9 (s : String → Bool) (e : Evidence) :
    applies_b45f786b6136_9 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "防震减灾领导机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "检查、督促、协调和指导本行政区域内的防震减灾工作，其办事机构设在同级地震工作主管部门" = .yes ∧ e.conditions = .yes ∧ e.action "防震减灾领导机构" "检查、督促、协调和指导本行政区域内的防震减灾工作，其办事机构设在同级地震工作主管部门" = .yes := by
  unfold applies_b45f786b6136_9
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_b45f786b6136_9 e
example : tests check_b45f786b6136_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_b45f786b6136_9 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
