import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第四十一条（节选）　县级以上人民政府组织应急管理、林业草原、公安等有关部门密切配合做好草原火灾的科学预防、扑救和处置工作。
明示公职主体的承办范围
-/
def check_8d22e6f31869_41 : Rule :=
  ⟨"县级以上人民政府", "组织应急管理、林业草原、公安等有关部门密切配合做好草原火灾的科学预防、扑救和处置工作", .responsible⟩
def applies_8d22e6f31869_41 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_8d22e6f31869_41 e == .carriedOut
theorem rule_8d22e6f31869_41 (s : String → Bool) (e : Evidence) :
    applies_8d22e6f31869_41 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "组织应急管理、林业草原、公安等有关部门密切配合做好草原火灾的科学预防、扑救和处置工作" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府" "组织应急管理、林业草原、公安等有关部门密切配合做好草原火灾的科学预防、扑救和处置工作" = .yes := by
  unfold applies_8d22e6f31869_41
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_8d22e6f31869_41 e
example : tests check_8d22e6f31869_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_8d22e6f31869_41 (fun _ => false) e = false := rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第二十条（节选）　（二）属自治区重点保护野生动物由市（地）人民政府野生动物行政主管部门审核，报自治区人民政府野生动物行政主管部门批准发放；
指定单位办理及其前提
-/
def check_87584af74f84_20 : Rule :=
  ⟨"市（地）人民政府野生动物行政主管部门", "审核，报自治区人民政府野生动物行政主管部门批准发放", .responsible⟩
def applies_87584af74f84_20 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "（二）属自治区重点保护野生动物" && review check_87584af74f84_20 e == .carriedOut
theorem rule_87584af74f84_20 (s : String → Bool) (e : Evidence) :
    applies_87584af74f84_20 s e = true ↔ s "（二）属自治区重点保护野生动物" = true ∧
    e.sameCase = true ∧ e.identity "市（地）人民政府野生动物行政主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "审核，报自治区人民政府野生动物行政主管部门批准发放" = .yes ∧ e.conditions = .yes ∧ e.action "市（地）人民政府野生动物行政主管部门" "审核，报自治区人民政府野生动物行政主管部门批准发放" = .yes := by
  unfold applies_87584af74f84_20
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_87584af74f84_20 e
example : tests check_87584af74f84_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_87584af74f84_20 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
