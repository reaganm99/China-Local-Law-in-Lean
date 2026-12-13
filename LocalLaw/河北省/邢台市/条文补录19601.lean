import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文节选
第二十九条（节选）　犬只收容所由市、县级人民政府设立，用于收容走失犬、无主犬、送交犬和没收犬。
指定办理主体与事项
-/
def check_b4d157941a6c_29 : Rule :=
  ⟨"市、县级人民政府", "设立", .responsible⟩
def applies_b4d157941a6c_29 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "犬只收容所" && review check_b4d157941a6c_29 e == .carriedOut
theorem rule_b4d157941a6c_29 (s : String → Bool) (e : Evidence) :
    applies_b4d157941a6c_29 s e = true ↔ s "犬只收容所" = true ∧
    e.sameCase = true ∧ e.identity "市、县级人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "设立" = .yes ∧ e.conditions = .yes ∧ e.action "市、县级人民政府" "设立" = .yes := by
  unfold applies_b4d157941a6c_29
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_b4d157941a6c_29 e
example : tests check_b4d157941a6c_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_b4d157941a6c_29 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
