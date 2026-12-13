import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第二十五条（节选）　园林行政主管部门负责制定公园管理规范，指导、监督公园管理机构的日常管理和服务工作。
职责主体与前置条件
-/
def check_7f49e8eb3eca_25 : Rule :=
  ⟨"园林行政主管部门", "制定公园管理规范", .responsible⟩
def applies_7f49e8eb3eca_25 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_7f49e8eb3eca_25 e == .carriedOut
theorem rule_7f49e8eb3eca_25 (s : String → Bool) (e : Evidence) :
    applies_7f49e8eb3eca_25 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "园林行政主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "制定公园管理规范" = .yes ∧ e.conditions = .yes ∧ e.action "园林行政主管部门" "制定公园管理规范" = .yes := by
  unfold applies_7f49e8eb3eca_25
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_7f49e8eb3eca_25 e
example : tests check_7f49e8eb3eca_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_7f49e8eb3eca_25 (fun _ => false) e = false := rfl

/- 《广州市殡葬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
原文节选
第十四条（节选）　信奉伊斯兰教的少数民族人员死亡后，由民族事务部门出具证明，市伊斯兰教协会殡葬服务人员方可直接从医院或者家中收运遗体安葬。
指定办理主体与事项
-/
def check_32b2fa54186e_14 : Rule :=
  ⟨"民族事务部门", "出具证明", .responsible⟩
def applies_32b2fa54186e_14 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "信奉伊斯兰教的少数民族人员死亡后" && review check_32b2fa54186e_14 e == .carriedOut
theorem rule_32b2fa54186e_14 (s : String → Bool) (e : Evidence) :
    applies_32b2fa54186e_14 s e = true ↔ s "信奉伊斯兰教的少数民族人员死亡后" = true ∧
    e.sameCase = true ∧ e.identity "民族事务部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "出具证明" = .yes ∧ e.conditions = .yes ∧ e.action "民族事务部门" "出具证明" = .yes := by
  unfold applies_32b2fa54186e_14
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_32b2fa54186e_14 e
example : tests check_32b2fa54186e_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_32b2fa54186e_14 (fun _ => false) e = false := rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第二十五条（节选）　市社会科学普及基地由市社会科学界联合会组织有关单位、专家评审，报主管机关认定。
指定办理主体与事项
-/
def check_4b067e99f7ea_25 : Rule :=
  ⟨"市社会科学界联合会", "组织有关单位、专家评审", .responsible⟩
def applies_4b067e99f7ea_25 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "市社会科学普及基地" && review check_4b067e99f7ea_25 e == .carriedOut
theorem rule_4b067e99f7ea_25 (s : String → Bool) (e : Evidence) :
    applies_4b067e99f7ea_25 s e = true ↔ s "市社会科学普及基地" = true ∧
    e.sameCase = true ∧ e.identity "市社会科学界联合会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "组织有关单位、专家评审" = .yes ∧ e.conditions = .yes ∧ e.action "市社会科学界联合会" "组织有关单位、专家评审" = .yes := by
  unfold applies_4b067e99f7ea_25
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_4b067e99f7ea_25 e
example : tests check_4b067e99f7ea_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_4b067e99f7ea_25 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
