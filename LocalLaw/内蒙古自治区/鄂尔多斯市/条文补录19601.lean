import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第四条（节选）　市、旗区宣传思想文化领导小组统一领导本行政区域内的文明行为促进工作，精神文明建设工作机构负责本行政区域内文明行为促进工作的指导协调、督促检查、评估考核。
职责主体与前置条件
-/
def check_23258f84f155_4 : Rule :=
  ⟨"精神文明建设工作机构", "本行政区域内文明行为促进工作的指导协调、督促检查、评估考核", .responsible⟩
def applies_23258f84f155_4 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "市、旗区宣传思想文化领导小组统一领导本行政区域内的文明行为促进工作" && review check_23258f84f155_4 e == .carriedOut
theorem rule_23258f84f155_4 (s : String → Bool) (e : Evidence) :
    applies_23258f84f155_4 s e = true ↔ s "市、旗区宣传思想文化领导小组统一领导本行政区域内的文明行为促进工作" = true ∧
    e.sameCase = true ∧ e.identity "精神文明建设工作机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "本行政区域内文明行为促进工作的指导协调、督促检查、评估考核" = .yes ∧ e.conditions = .yes ∧ e.action "精神文明建设工作机构" "本行政区域内文明行为促进工作的指导协调、督促检查、评估考核" = .yes := by
  unfold applies_23258f84f155_4
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_23258f84f155_4 e
example : tests check_23258f84f155_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_23258f84f155_4 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
