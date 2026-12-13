import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第八条（节选）　市、县（市、区）爱卫会由同级人民政府相关部门、社会团体及有关单位组成，具体成员单位及职责分工由同级政府确定，实行动态管理。
指定办理主体与事项
-/
def check_a3af22f897c6_8 : Rule :=
  ⟨"同级政府", "确定", .responsible⟩
def applies_a3af22f897c6_8 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "市、县（市、区）爱卫会由同级人民政府相关部门、社会团体及有关单位组成，具体成员单位及职责分工" && review check_a3af22f897c6_8 e == .carriedOut
theorem rule_a3af22f897c6_8 (s : String → Bool) (e : Evidence) :
    applies_a3af22f897c6_8 s e = true ↔ s "市、县（市、区）爱卫会由同级人民政府相关部门、社会团体及有关单位组成，具体成员单位及职责分工" = true ∧
    e.sameCase = true ∧ e.identity "同级政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "确定" = .yes ∧ e.conditions = .yes ∧ e.action "同级政府" "确定" = .yes := by
  unfold applies_a3af22f897c6_8
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_a3af22f897c6_8 e
example : tests check_a3af22f897c6_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_a3af22f897c6_8 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
