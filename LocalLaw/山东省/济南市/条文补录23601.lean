import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第六条（节选）　工会组织和教育职工依法行使民主权利；
列明单位的具体履职事项
-/
def check_8565113714bb_6 : Rule :=
  ⟨"工会", "组织和教育职工依法行使民主权利", .responsible⟩
def applies_8565113714bb_6 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_8565113714bb_6 e == .carriedOut
theorem rule_8565113714bb_6 (s : String → Bool) (e : Evidence) :
    applies_8565113714bb_6 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "工会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "组织和教育职工依法行使民主权利" = .yes ∧ e.conditions = .yes ∧ e.action "工会" "组织和教育职工依法行使民主权利" = .yes := by
  unfold applies_8565113714bb_6
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_8565113714bb_6 e
example : tests check_8565113714bb_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_8565113714bb_6 (fun _ => false) e = false := rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第四十条（节选）　县级以上人民政府及其有关部门具体履行与工会法律、法规相关的行政执法职责。
明示公职主体的承办范围
-/
def check_8565113714bb_40 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "具体履行与工会法律、法规相关的行政执法职责", .responsible⟩
def applies_8565113714bb_40 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_8565113714bb_40 e == .carriedOut
theorem rule_8565113714bb_40 (s : String → Bool) (e : Evidence) :
    applies_8565113714bb_40 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府及其有关部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "具体履行与工会法律、法规相关的行政执法职责" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府及其有关部门" "具体履行与工会法律、法规相关的行政执法职责" = .yes := by
  unfold applies_8565113714bb_40
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_8565113714bb_40 e
example : tests check_8565113714bb_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_8565113714bb_40 (fun _ => false) e = false := rfl

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第五条（节选）　市卫生健康行政部门主管本市行政区域内的院前医疗急救工作，将院前医疗急救事业纳入全市卫生健康事业发展规划，对全市各类急救站实施统一规划布局、统一服务规范、统一监督管理，负责组织、协调、监督管理院前医疗急救服务活动。
明示公职主体的承办范围
-/
def check_cbf5d8cc7190_5 : Rule :=
  ⟨"市卫生健康行政部门", "主管本市行政区域内的院前医疗急救工作，将院前医疗急救事业纳入全市卫生健康事业发展规划，对全市各类急救站实施统一规划布局、统一服务规范、统一监督管理，负责组织、协调、监督管理院前医疗急救服务活动", .responsible⟩
def applies_cbf5d8cc7190_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_cbf5d8cc7190_5 e == .carriedOut
theorem rule_cbf5d8cc7190_5 (s : String → Bool) (e : Evidence) :
    applies_cbf5d8cc7190_5 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "市卫生健康行政部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "主管本市行政区域内的院前医疗急救工作，将院前医疗急救事业纳入全市卫生健康事业发展规划，对全市各类急救站实施统一规划布局、统一服务规范、统一监督管理，负责组织、协调、监督管理院前医疗急救服务活动" = .yes ∧ e.conditions = .yes ∧ e.action "市卫生健康行政部门" "主管本市行政区域内的院前医疗急救工作，将院前医疗急救事业纳入全市卫生健康事业发展规划，对全市各类急救站实施统一规划布局、统一服务规范、统一监督管理，负责组织、协调、监督管理院前医疗急救服务活动" = .yes := by
  unfold applies_cbf5d8cc7190_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_cbf5d8cc7190_5 e
example : tests check_cbf5d8cc7190_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_cbf5d8cc7190_5 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
