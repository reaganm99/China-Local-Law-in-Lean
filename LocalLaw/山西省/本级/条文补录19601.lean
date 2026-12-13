import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第十五条（节选）　常务委员会全体会议、联组会议由主任或者副主任主持。
指定办理主体与事项
-/
def check_b7c33371cae0_15 : Rule :=
  ⟨"主任或者副主任", "主持", .responsible⟩
def applies_b7c33371cae0_15 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "常务委员会全体会议、联组会议" && review check_b7c33371cae0_15 e == .carriedOut
theorem rule_b7c33371cae0_15 (s : String → Bool) (e : Evidence) :
    applies_b7c33371cae0_15 s e = true ↔ s "常务委员会全体会议、联组会议" = true ∧
    e.sameCase = true ∧ e.identity "主任或者副主任" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "主持" = .yes ∧ e.conditions = .yes ∧ e.action "主任或者副主任" "主持" = .yes := by
  unfold applies_b7c33371cae0_15
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_b7c33371cae0_15 e
example : tests check_b7c33371cae0_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_b7c33371cae0_15 (fun _ => false) e = false := rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第三十七条（节选）　职工董事、职工监事由职工（代表）大会选举产生，其候选人由企业工会负责在工会工作人员和职工中组织推选。
指定办理主体与事项
-/
def check_eae9ad3893a9_37 : Rule :=
  ⟨"企业工会", "负责在工会工作人员和职工中组织推选", .responsible⟩
def applies_eae9ad3893a9_37 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "职工董事、职工监事由职工（代表）大会选举产生，其候选人" && review check_eae9ad3893a9_37 e == .carriedOut
theorem rule_eae9ad3893a9_37 (s : String → Bool) (e : Evidence) :
    applies_eae9ad3893a9_37 s e = true ↔ s "职工董事、职工监事由职工（代表）大会选举产生，其候选人" = true ∧
    e.sameCase = true ∧ e.identity "企业工会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责在工会工作人员和职工中组织推选" = .yes ∧ e.conditions = .yes ∧ e.action "企业工会" "负责在工会工作人员和职工中组织推选" = .yes := by
  unfold applies_eae9ad3893a9_37
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_eae9ad3893a9_37 e
example : tests check_eae9ad3893a9_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_eae9ad3893a9_37 (fun _ => false) e = false := rfl

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文节选
第三十一条（节选）　本办法具体应用中的问题，由省公安厅负责解释。
指定办理主体与事项
-/
def check_0e4272cdcfeb_31 : Rule :=
  ⟨"省公安厅", "负责解释", .responsible⟩
def applies_0e4272cdcfeb_31 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本办法具体应用中的问题" && review check_0e4272cdcfeb_31 e == .carriedOut
theorem rule_0e4272cdcfeb_31 (s : String → Bool) (e : Evidence) :
    applies_0e4272cdcfeb_31 s e = true ↔ s "本办法具体应用中的问题" = true ∧
    e.sameCase = true ∧ e.identity "省公安厅" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责解释" = .yes ∧ e.conditions = .yes ∧ e.action "省公安厅" "负责解释" = .yes := by
  unfold applies_0e4272cdcfeb_31
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_0e4272cdcfeb_31 e
example : tests check_0e4272cdcfeb_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_0e4272cdcfeb_31 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
