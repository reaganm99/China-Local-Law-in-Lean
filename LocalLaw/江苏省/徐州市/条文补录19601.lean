import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文节选
第十一条（节选）　具有重要地理方位意义的交通运输、水利、电力、通信、气象、市政、文化旅游等设施的命名、更名，由国家和省规定的主体提出申请，由有关部门根据情况，征求市或者相关县（市、区）人民政府意见后批准。
指定办理主体与事项
-/
def check_9d4a8e95732d_11 : Rule :=
  ⟨"有关部门", "根据情况", .responsible⟩
def applies_9d4a8e95732d_11 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "具有重要地理方位意义的交通运输、水利、电力、通信、气象、市政、文化旅游等设施的命名、更名，由国家和省规定的主体提出申请" && review check_9d4a8e95732d_11 e == .carriedOut
theorem rule_9d4a8e95732d_11 (s : String → Bool) (e : Evidence) :
    applies_9d4a8e95732d_11 s e = true ↔ s "具有重要地理方位意义的交通运输、水利、电力、通信、气象、市政、文化旅游等设施的命名、更名，由国家和省规定的主体提出申请" = true ∧
    e.sameCase = true ∧ e.identity "有关部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "根据情况" = .yes ∧ e.conditions = .yes ∧ e.action "有关部门" "根据情况" = .yes := by
  unfold applies_9d4a8e95732d_11
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_9d4a8e95732d_11 e
example : tests check_9d4a8e95732d_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_9d4a8e95732d_11 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
