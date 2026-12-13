import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第二十四条（节选）　管制、缓刑、假释、监（所）外执行等人员的考察、监督和改造工作，由公安机关主管，劳改、劳教单位和居住地的村（居）民委员会配合，人民检察院负责依法检察监督。
职责主体与前置条件
-/
def check_fae13ab59e26_24 : Rule :=
  ⟨"人民检察院", "依法检察监督", .responsible⟩
def applies_fae13ab59e26_24 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "管制、缓刑、假释、监（所）外执行等人员的考察、监督和改造工作，由公安机关主管，劳改、劳教单位和居住地的村（居）民委员会配合" && review check_fae13ab59e26_24 e == .carriedOut
theorem rule_fae13ab59e26_24 (s : String → Bool) (e : Evidence) :
    applies_fae13ab59e26_24 s e = true ↔ s "管制、缓刑、假释、监（所）外执行等人员的考察、监督和改造工作，由公安机关主管，劳改、劳教单位和居住地的村（居）民委员会配合" = true ∧
    e.sameCase = true ∧ e.identity "人民检察院" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依法检察监督" = .yes ∧ e.conditions = .yes ∧ e.action "人民检察院" "依法检察监督" = .yes := by
  unfold applies_fae13ab59e26_24
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_fae13ab59e26_24 e
example : tests check_fae13ab59e26_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_fae13ab59e26_24 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
