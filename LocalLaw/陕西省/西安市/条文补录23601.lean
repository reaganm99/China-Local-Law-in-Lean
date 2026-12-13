import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第二十九条（节选）　市人民政府统计机构设置统计检查机构，区、县人民政府统计机构配备专职统计检查员，依法行使统计检查监督职权，负责检查监督统计法律、法规和统计制度的执行情况，查处统计违法行为。
明示公职主体的承办范围
-/
def check_96b0e35bfeda_29 : Rule :=
  ⟨"市人民政府统计机构", "设置统计检查机构，区、县人民政府统计机构配备专职统计检查员，依法行使统计检查监督职权，负责检查监督统计法律、法规和统计制度的执行情况，查处统计违法行为", .responsible⟩
def applies_96b0e35bfeda_29 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_96b0e35bfeda_29 e == .carriedOut
theorem rule_96b0e35bfeda_29 (s : String → Bool) (e : Evidence) :
    applies_96b0e35bfeda_29 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "市人民政府统计机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "设置统计检查机构，区、县人民政府统计机构配备专职统计检查员，依法行使统计检查监督职权，负责检查监督统计法律、法规和统计制度的执行情况，查处统计违法行为" = .yes ∧ e.conditions = .yes ∧ e.action "市人民政府统计机构" "设置统计检查机构，区、县人民政府统计机构配备专职统计检查员，依法行使统计检查监督职权，负责检查监督统计法律、法规和统计制度的执行情况，查处统计违法行为" = .yes := by
  unfold applies_96b0e35bfeda_29
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_96b0e35bfeda_29 e
example : tests check_96b0e35bfeda_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_96b0e35bfeda_29 (fun _ => false) e = false := rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第五十八条（节选）　违反本条例第三十三条规定，在道路上进行市容保洁、市政维修、绿化养护等作业的机动车及人员不按规定作业的，影响道路交通安全的，由公安机关交通管理部门责令改正，拒不改正的，拖移车辆。
指定单位办理及其前提
-/
def check_7a974c3dd5b4_58 : Rule :=
  ⟨"公安机关交通管理部门", "责令改正，拒不改正的，拖移车辆", .responsible⟩
def applies_7a974c3dd5b4_58 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "违反本条例第三十三条规定，在道路上进行市容保洁、市政维修、绿化养护等作业的机动车及人员不按规定作业的，影响道路交通安全的" && review check_7a974c3dd5b4_58 e == .carriedOut
theorem rule_7a974c3dd5b4_58 (s : String → Bool) (e : Evidence) :
    applies_7a974c3dd5b4_58 s e = true ↔ s "违反本条例第三十三条规定，在道路上进行市容保洁、市政维修、绿化养护等作业的机动车及人员不按规定作业的，影响道路交通安全的" = true ∧
    e.sameCase = true ∧ e.identity "公安机关交通管理部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "责令改正，拒不改正的，拖移车辆" = .yes ∧ e.conditions = .yes ∧ e.action "公安机关交通管理部门" "责令改正，拒不改正的，拖移车辆" = .yes := by
  unfold applies_7a974c3dd5b4_58
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_7a974c3dd5b4_58 e
example : tests check_7a974c3dd5b4_58 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_7a974c3dd5b4_58 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
