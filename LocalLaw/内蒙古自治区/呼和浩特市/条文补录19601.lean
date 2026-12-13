import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第三十七条（节选）　本条例规定的绿地补偿费，由城市管理综合执法部门按照相关标准统一收取，由财政部门专户存储，用于补建、增加和恢复绿地。
指定办理主体与事项
-/
def check_e4c762e9c138_37 : Rule :=
  ⟨"城市管理综合执法部门", "按照相关标准统一收取", .responsible⟩
def applies_e4c762e9c138_37 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条例规定的绿地补偿费" && review check_e4c762e9c138_37 e == .carriedOut
theorem rule_e4c762e9c138_37 (s : String → Bool) (e : Evidence) :
    applies_e4c762e9c138_37 s e = true ↔ s "本条例规定的绿地补偿费" = true ∧
    e.sameCase = true ∧ e.identity "城市管理综合执法部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "按照相关标准统一收取" = .yes ∧ e.conditions = .yes ∧ e.action "城市管理综合执法部门" "按照相关标准统一收取" = .yes := by
  unfold applies_e4c762e9c138_37
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_e4c762e9c138_37 e
example : tests check_e4c762e9c138_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_e4c762e9c138_37 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
