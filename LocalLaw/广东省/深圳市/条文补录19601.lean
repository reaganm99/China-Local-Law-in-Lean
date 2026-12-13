import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第二十二条（节选）　除实行特种行业管理的回收企业外，其他再生资源回收企业的设立及管理办法，由市人民政府另行制定。
指定办理主体与事项
-/
def check_b8df6aa54308_22 : Rule :=
  ⟨"市人民政府", "另行制定", .responsible⟩
def applies_b8df6aa54308_22 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "除实行特种行业管理的回收企业外，其他再生资源回收企业的设立及管理办法" && review check_b8df6aa54308_22 e == .carriedOut
theorem rule_b8df6aa54308_22 (s : String → Bool) (e : Evidence) :
    applies_b8df6aa54308_22 s e = true ↔ s "除实行特种行业管理的回收企业外，其他再生资源回收企业的设立及管理办法" = true ∧
    e.sameCase = true ∧ e.identity "市人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "另行制定" = .yes ∧ e.conditions = .yes ∧ e.action "市人民政府" "另行制定" = .yes := by
  unfold applies_b8df6aa54308_22
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_b8df6aa54308_22 e
example : tests check_b8df6aa54308_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_b8df6aa54308_22 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
