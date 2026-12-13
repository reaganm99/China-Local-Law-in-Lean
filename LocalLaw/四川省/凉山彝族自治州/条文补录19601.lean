import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《凉山彝族自治州中医药保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38
原文节选
第五条（节选）　自治州、县（市）人民政府卫生健康主管部门负责本行政区域内的中医药管理工作，统筹协调中医药资源配置，合理配备人员力量。
职责主体与前置条件
-/
def check_570e1d1c54eb_5 : Rule :=
  ⟨"自治州、县（市）人民政府卫生健康主管部门", "本行政区域内的中医药管理工作", .responsible⟩
def applies_570e1d1c54eb_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_570e1d1c54eb_5 e == .carriedOut
theorem rule_570e1d1c54eb_5 (s : String → Bool) (e : Evidence) :
    applies_570e1d1c54eb_5 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "自治州、县（市）人民政府卫生健康主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "本行政区域内的中医药管理工作" = .yes ∧ e.conditions = .yes ∧ e.action "自治州、县（市）人民政府卫生健康主管部门" "本行政区域内的中医药管理工作" = .yes := by
  unfold applies_570e1d1c54eb_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_570e1d1c54eb_5 e
example : tests check_570e1d1c54eb_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_570e1d1c54eb_5 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
