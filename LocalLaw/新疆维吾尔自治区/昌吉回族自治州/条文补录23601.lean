import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《昌吉回族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a
原文节选
第二十四条（节选）　违反本条例第十三条第八项规定，非电动汽车占用公共电动汽车充电车位的，由公安机关交通管理部门责令改正，拒不改正的，处五十元以上二百元以下罚款。
指定单位办理及其前提
-/
def check_99fc2cf806ac_24 : Rule :=
  ⟨"公安机关交通管理部门", "责令改正，拒不改正的，处五十元以上二百元以下罚款", .responsible⟩
def applies_99fc2cf806ac_24 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "违反本条例第十三条第八项规定，非电动汽车占用公共电动汽车充电车位的" && review check_99fc2cf806ac_24 e == .carriedOut
theorem rule_99fc2cf806ac_24 (s : String → Bool) (e : Evidence) :
    applies_99fc2cf806ac_24 s e = true ↔ s "违反本条例第十三条第八项规定，非电动汽车占用公共电动汽车充电车位的" = true ∧
    e.sameCase = true ∧ e.identity "公安机关交通管理部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "责令改正，拒不改正的，处五十元以上二百元以下罚款" = .yes ∧ e.conditions = .yes ∧ e.action "公安机关交通管理部门" "责令改正，拒不改正的，处五十元以上二百元以下罚款" = .yes := by
  unfold applies_99fc2cf806ac_24
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_99fc2cf806ac_24 e
example : tests check_99fc2cf806ac_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_99fc2cf806ac_24 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
