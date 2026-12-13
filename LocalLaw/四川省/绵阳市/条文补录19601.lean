import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第三十九条（节选）　无人领养的无主犬，由收容留检场所处理，具体办法由县（市、区）人民政府制定。
指定办理主体与事项
-/
def check_f16a70cecd1a_39 : Rule :=
  ⟨"县（市、区）人民政府", "制定", .responsible⟩
def applies_f16a70cecd1a_39 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "无人领养的无主犬，由收容留检场所处理，具体办法" && review check_f16a70cecd1a_39 e == .carriedOut
theorem rule_f16a70cecd1a_39 (s : String → Bool) (e : Evidence) :
    applies_f16a70cecd1a_39 s e = true ↔ s "无人领养的无主犬，由收容留检场所处理，具体办法" = true ∧
    e.sameCase = true ∧ e.identity "县（市、区）人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "制定" = .yes ∧ e.conditions = .yes ∧ e.action "县（市、区）人民政府" "制定" = .yes := by
  unfold applies_f16a70cecd1a_39
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_f16a70cecd1a_39 e
example : tests check_f16a70cecd1a_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_f16a70cecd1a_39 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
