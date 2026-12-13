import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第十条（节选）　自治州人民政府负责制定自治州城镇管理目标，并对本级人民政府相关工作部门和各县（市）人民政府的城镇管理工作进行监督考核。
职责主体与前置条件
-/
def check_925c3ed63582_10 : Rule :=
  ⟨"自治州人民政府", "制定自治州城镇管理目标", .responsible⟩
def applies_925c3ed63582_10 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_925c3ed63582_10 e == .carriedOut
theorem rule_925c3ed63582_10 (s : String → Bool) (e : Evidence) :
    applies_925c3ed63582_10 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "自治州人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "制定自治州城镇管理目标" = .yes ∧ e.conditions = .yes ∧ e.action "自治州人民政府" "制定自治州城镇管理目标" = .yes := by
  unfold applies_925c3ed63582_10
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_925c3ed63582_10 e
example : tests check_925c3ed63582_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_925c3ed63582_10 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
