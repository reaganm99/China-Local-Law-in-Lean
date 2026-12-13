import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第十六条（节选）　辅警用人计划由县级以上人民政府公安机关提出，经同级机构编制、财政、人力资源社会保障等部门审核后，报本级人民政府审批，并报上一级人民政府公安机关备案。
指定单位办理及其前提
-/
def check_ef64308d471f_16 : Rule :=
  ⟨"县级以上人民政府公安机关", "提出，经同级机构编制、财政、人力资源社会保障等部门审核后，报本级人民政府审批，并报上一级人民政府公安机关备案", .responsible⟩
def applies_ef64308d471f_16 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "辅警用人计划" && review check_ef64308d471f_16 e == .carriedOut
theorem rule_ef64308d471f_16 (s : String → Bool) (e : Evidence) :
    applies_ef64308d471f_16 s e = true ↔ s "辅警用人计划" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府公安机关" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "提出，经同级机构编制、财政、人力资源社会保障等部门审核后，报本级人民政府审批，并报上一级人民政府公安机关备案" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府公安机关" "提出，经同级机构编制、财政、人力资源社会保障等部门审核后，报本级人民政府审批，并报上一级人民政府公安机关备案" = .yes := by
  unfold applies_ef64308d471f_16
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_ef64308d471f_16 e
example : tests check_ef64308d471f_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_ef64308d471f_16 (fun _ => false) e = false := rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第三条（节选）　审计机关依法独立行使审计监督权，不受其他行政机关、社会团体和个人的干涉。
明示公职主体的承办范围
-/
def check_21f3867fc71d_3 : Rule :=
  ⟨"审计机关", "依法独立行使审计监督权，不受其他行政机关、社会团体和个人的干涉", .responsible⟩
def applies_21f3867fc71d_3 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_21f3867fc71d_3 e == .carriedOut
theorem rule_21f3867fc71d_3 (s : String → Bool) (e : Evidence) :
    applies_21f3867fc71d_3 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "审计机关" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依法独立行使审计监督权，不受其他行政机关、社会团体和个人的干涉" = .yes ∧ e.conditions = .yes ∧ e.action "审计机关" "依法独立行使审计监督权，不受其他行政机关、社会团体和个人的干涉" = .yes := by
  unfold applies_21f3867fc71d_3
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_21f3867fc71d_3 e
example : tests check_21f3867fc71d_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_21f3867fc71d_3 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
