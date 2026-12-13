import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第五十一条（节选）　法规解释草案由常务委员会法制工作机构研究拟订，由主任会议决定列入常务委员会会议议程。
指定办理主体与事项
-/
def check_e18200e5f990_51 : Rule :=
  ⟨"主任会议", "决定列入常务委员会会议议程", .responsible⟩
def applies_e18200e5f990_51 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "法规解释草案由常务委员会法制工作机构研究拟订" && review check_e18200e5f990_51 e == .carriedOut
theorem rule_e18200e5f990_51 (s : String → Bool) (e : Evidence) :
    applies_e18200e5f990_51 s e = true ↔ s "法规解释草案由常务委员会法制工作机构研究拟订" = true ∧
    e.sameCase = true ∧ e.identity "主任会议" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "决定列入常务委员会会议议程" = .yes ∧ e.conditions = .yes ∧ e.action "主任会议" "决定列入常务委员会会议议程" = .yes := by
  unfold applies_e18200e5f990_51
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_e18200e5f990_51 e
example : tests check_e18200e5f990_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_e18200e5f990_51 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
