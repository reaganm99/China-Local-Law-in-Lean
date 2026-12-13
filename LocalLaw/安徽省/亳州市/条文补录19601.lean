import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《亳州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08507f38a2ae3
原文节选
第四条（节选）　市、县（区）精神文明建设指导委员会统筹指导本行政区域内的文明行为促进工作，研究制定相关政策措施，协调解决有关问题，其办事机构负责宣传教育、组织协调和督促检查等具体工作。
职责主体与前置条件
-/
def check_6f4199595f01_4 : Rule :=
  ⟨"其办事机构", "宣传教育、组织协调和督促检查等具体工作", .responsible⟩
def applies_6f4199595f01_4 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "市、县（区）精神文明建设指导委员会统筹指导本行政区域内的文明行为促进工作，研究制定相关政策措施，协调解决有关问题" && review check_6f4199595f01_4 e == .carriedOut
theorem rule_6f4199595f01_4 (s : String → Bool) (e : Evidence) :
    applies_6f4199595f01_4 s e = true ↔ s "市、县（区）精神文明建设指导委员会统筹指导本行政区域内的文明行为促进工作，研究制定相关政策措施，协调解决有关问题" = true ∧
    e.sameCase = true ∧ e.identity "其办事机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "宣传教育、组织协调和督促检查等具体工作" = .yes ∧ e.conditions = .yes ∧ e.action "其办事机构" "宣传教育、组织协调和督促检查等具体工作" = .yes := by
  unfold applies_6f4199595f01_4
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_6f4199595f01_4 e
example : tests check_6f4199595f01_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_6f4199595f01_4 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
