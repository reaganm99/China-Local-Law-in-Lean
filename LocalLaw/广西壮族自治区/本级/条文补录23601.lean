import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282238f56420
原文节选
第五条（节选）　（五）人民来信来访集中反映的问题，由常委会负责信访工作的部门整理提出；
指定单位办理及其前提
-/
def check_4bcaa70420bf_5 : Rule :=
  ⟨"常委会", "负责信访工作的部门整理提出", .responsible⟩
def applies_4bcaa70420bf_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "（五）人民来信来访集中反映的问题" && review check_4bcaa70420bf_5 e == .carriedOut
theorem rule_4bcaa70420bf_5 (s : String → Bool) (e : Evidence) :
    applies_4bcaa70420bf_5 s e = true ↔ s "（五）人民来信来访集中反映的问题" = true ∧
    e.sameCase = true ∧ e.identity "常委会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责信访工作的部门整理提出" = .yes ∧ e.conditions = .yes ∧ e.action "常委会" "负责信访工作的部门整理提出" = .yes := by
  unfold applies_4bcaa70420bf_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_4bcaa70420bf_5 e
example : tests check_4bcaa70420bf_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_4bcaa70420bf_5 (fun _ => false) e = false := rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第四十八条（节选）　违反本条例第二十六条第一款第四项、第五项规定，乘客乘用电梯时强行开启轿厢门、层门，拆除、毁坏电梯的部件或者标志、标识、安全监测装置、应急处置设备、设施的，由特种设备安全监督管理部门责令修理或者恢复原状，处二千元以上一万元以下罚款。
指定单位办理及其前提
-/
def check_aa9480b84d91_48 : Rule :=
  ⟨"特种设备安全监督管理部门", "责令修理或者恢复原状，处二千元以上一万元以下罚款", .responsible⟩
def applies_aa9480b84d91_48 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "违反本条例第二十六条第一款第四项、第五项规定，乘客乘用电梯时强行开启轿厢门、层门，拆除、毁坏电梯的部件或者标志、标识、安全监测装置、应急处置设备、设施的" && review check_aa9480b84d91_48 e == .carriedOut
theorem rule_aa9480b84d91_48 (s : String → Bool) (e : Evidence) :
    applies_aa9480b84d91_48 s e = true ↔ s "违反本条例第二十六条第一款第四项、第五项规定，乘客乘用电梯时强行开启轿厢门、层门，拆除、毁坏电梯的部件或者标志、标识、安全监测装置、应急处置设备、设施的" = true ∧
    e.sameCase = true ∧ e.identity "特种设备安全监督管理部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "责令修理或者恢复原状，处二千元以上一万元以下罚款" = .yes ∧ e.conditions = .yes ∧ e.action "特种设备安全监督管理部门" "责令修理或者恢复原状，处二千元以上一万元以下罚款" = .yes := by
  unfold applies_aa9480b84d91_48
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_aa9480b84d91_48 e
example : tests check_aa9480b84d91_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_aa9480b84d91_48 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
