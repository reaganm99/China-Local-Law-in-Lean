import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第四十条（节选）　违反本条例第二十条第（五）项规定，瓶装液化石油气经营企业的配送车辆未安装卫星定位装置的，由交通运输部门责令改正并给予警告。
指定单位办理及其前提
-/
def check_4025f028eb97_40 : Rule :=
  ⟨"交通运输部门", "责令改正并给予警告", .responsible⟩
def applies_4025f028eb97_40 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "违反本条例第二十条第（五）项规定，瓶装液化石油气经营企业的配送车辆未安装卫星定位装置的" && review check_4025f028eb97_40 e == .carriedOut
theorem rule_4025f028eb97_40 (s : String → Bool) (e : Evidence) :
    applies_4025f028eb97_40 s e = true ↔ s "违反本条例第二十条第（五）项规定，瓶装液化石油气经营企业的配送车辆未安装卫星定位装置的" = true ∧
    e.sameCase = true ∧ e.identity "交通运输部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "责令改正并给予警告" = .yes ∧ e.conditions = .yes ∧ e.action "交通运输部门" "责令改正并给予警告" = .yes := by
  unfold applies_4025f028eb97_40
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_4025f028eb97_40 e
example : tests check_4025f028eb97_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_4025f028eb97_40 (fun _ => false) e = false := rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第四十八条（节选）　违反本条例第七条第二款规定，未粘贴机动车环保检验合格标志的，由公安机关交通管理部门责令改正，拒不改正的，处以一百元罚款。
指定单位办理及其前提
-/
def check_c8b59d605363_48 : Rule :=
  ⟨"公安机关交通管理部门", "责令改正，拒不改正的，处以一百元罚款", .responsible⟩
def applies_c8b59d605363_48 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "违反本条例第七条第二款规定，未粘贴机动车环保检验合格标志的" && review check_c8b59d605363_48 e == .carriedOut
theorem rule_c8b59d605363_48 (s : String → Bool) (e : Evidence) :
    applies_c8b59d605363_48 s e = true ↔ s "违反本条例第七条第二款规定，未粘贴机动车环保检验合格标志的" = true ∧
    e.sameCase = true ∧ e.identity "公安机关交通管理部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "责令改正，拒不改正的，处以一百元罚款" = .yes ∧ e.conditions = .yes ∧ e.action "公安机关交通管理部门" "责令改正，拒不改正的，处以一百元罚款" = .yes := by
  unfold applies_c8b59d605363_48
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_c8b59d605363_48 e
example : tests check_c8b59d605363_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_c8b59d605363_48 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
