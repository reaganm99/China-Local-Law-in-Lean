import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《绥化市规模以下畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019467bb0e5e6014
原文节选
第十七条（节选）　在江河、湖泊、水库等水域发现的死亡畜禽，依法由所在地县（市、区）人民政府组织收集、处理并溯源。
指定办理主体与事项
-/
def check_7b4c070c6a9b_17 : Rule :=
  ⟨"所在地县（市、区）人民政府", "组织收集、处理并溯源", .responsible⟩
def applies_7b4c070c6a9b_17 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "在江河、湖泊、水库等水域发现的死亡畜禽，依法" && review check_7b4c070c6a9b_17 e == .carriedOut
theorem rule_7b4c070c6a9b_17 (s : String → Bool) (e : Evidence) :
    applies_7b4c070c6a9b_17 s e = true ↔ s "在江河、湖泊、水库等水域发现的死亡畜禽，依法" = true ∧
    e.sameCase = true ∧ e.identity "所在地县（市、区）人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "组织收集、处理并溯源" = .yes ∧ e.conditions = .yes ∧ e.action "所在地县（市、区）人民政府" "组织收集、处理并溯源" = .yes := by
  unfold applies_7b4c070c6a9b_17
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_7b4c070c6a9b_17 e
example : tests check_7b4c070c6a9b_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_7b4c070c6a9b_17 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
