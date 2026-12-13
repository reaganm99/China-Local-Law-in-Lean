import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第四条（节选）　州、县（市）精神文明建设指导委员会统筹推进本行政区域内的文明行为促进工作，其办事机构具体负责本行政区域内的文明行为促进的指导、协调、监督和检查工作。
职责主体与前置条件
-/
def check_41ac4967feaa_4 : Rule :=
  ⟨"其办事机构", "本行政区域内的文明行为促进的指导、协调、监督和检查工作", .responsible⟩
def applies_41ac4967feaa_4 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "州、县（市）精神文明建设指导委员会统筹推进本行政区域内的文明行为促进工作" && review check_41ac4967feaa_4 e == .carriedOut
theorem rule_41ac4967feaa_4 (s : String → Bool) (e : Evidence) :
    applies_41ac4967feaa_4 s e = true ↔ s "州、县（市）精神文明建设指导委员会统筹推进本行政区域内的文明行为促进工作" = true ∧
    e.sameCase = true ∧ e.identity "其办事机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "本行政区域内的文明行为促进的指导、协调、监督和检查工作" = .yes ∧ e.conditions = .yes ∧ e.action "其办事机构" "本行政区域内的文明行为促进的指导、协调、监督和检查工作" = .yes := by
  unfold applies_41ac4967feaa_4
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_41ac4967feaa_4 e
example : tests check_41ac4967feaa_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_41ac4967feaa_4 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
