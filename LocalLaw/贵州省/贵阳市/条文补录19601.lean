import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《贵阳市捐献遗体和角膜办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d130b27642
原文节选
第十二条（节选）　捐献的遗体由接受单位负责处理，只捐献角膜的遗体由执行人处理。
指定办理主体与事项
-/
def check_9ac3a00d9317_12 : Rule :=
  ⟨"接受单位", "负责处理", .responsible⟩
def applies_9ac3a00d9317_12 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "捐献的遗体" && review check_9ac3a00d9317_12 e == .carriedOut
theorem rule_9ac3a00d9317_12 (s : String → Bool) (e : Evidence) :
    applies_9ac3a00d9317_12 s e = true ↔ s "捐献的遗体" = true ∧
    e.sameCase = true ∧ e.identity "接受单位" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责处理" = .yes ∧ e.conditions = .yes ∧ e.action "接受单位" "负责处理" = .yes := by
  unfold applies_9ac3a00d9317_12
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_9ac3a00d9317_12 e
example : tests check_9ac3a00d9317_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_9ac3a00d9317_12 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
