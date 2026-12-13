import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第十四条（节选）　市生态环境行政主管部门负责制定古淮河水污染事故应急预案，建立水体水质监测体系和监测数据共享平台，定期向社会公布监测结果。
职责主体与前置条件
-/
def check_886a0c835495_14 : Rule :=
  ⟨"市生态环境行政主管部门", "制定古淮河水污染事故应急预案", .responsible⟩
def applies_886a0c835495_14 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_886a0c835495_14 e == .carriedOut
theorem rule_886a0c835495_14 (s : String → Bool) (e : Evidence) :
    applies_886a0c835495_14 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "市生态环境行政主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "制定古淮河水污染事故应急预案" = .yes ∧ e.conditions = .yes ∧ e.action "市生态环境行政主管部门" "制定古淮河水污染事故应急预案" = .yes := by
  unfold applies_886a0c835495_14
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_886a0c835495_14 e
example : tests check_886a0c835495_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_886a0c835495_14 (fun _ => false) e = false := rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第二十九条（节选）　市农业农村行政主管部门负责制定并实施生态农业建设规划，会同古淮河沿线县（区）人民政府做好化肥农药减施等面源污染防治工作。
职责主体与前置条件
-/
def check_886a0c835495_29 : Rule :=
  ⟨"市农业农村行政主管部门", "制定并实施生态农业建设规划", .responsible⟩
def applies_886a0c835495_29 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_886a0c835495_29 e == .carriedOut
theorem rule_886a0c835495_29 (s : String → Bool) (e : Evidence) :
    applies_886a0c835495_29 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "市农业农村行政主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "制定并实施生态农业建设规划" = .yes ∧ e.conditions = .yes ∧ e.action "市农业农村行政主管部门" "制定并实施生态农业建设规划" = .yes := by
  unfold applies_886a0c835495_29
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_886a0c835495_29 e
example : tests check_886a0c835495_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_886a0c835495_29 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
