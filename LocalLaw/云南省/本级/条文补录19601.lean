import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第十六条（节选）　代表名额由县级人大常委会决定。
指定办理主体与事项
-/
def check_dbd3652ddcc7_16 : Rule :=
  ⟨"县级人大常委会", "决定", .responsible⟩
def applies_dbd3652ddcc7_16 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "代表名额" && review check_dbd3652ddcc7_16 e == .carriedOut
theorem rule_dbd3652ddcc7_16 (s : String → Bool) (e : Evidence) :
    applies_dbd3652ddcc7_16 s e = true ↔ s "代表名额" = true ∧
    e.sameCase = true ∧ e.identity "县级人大常委会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "决定" = .yes ∧ e.conditions = .yes ∧ e.action "县级人大常委会" "决定" = .yes := by
  unfold applies_dbd3652ddcc7_16
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_dbd3652ddcc7_16 e
example : tests check_dbd3652ddcc7_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_dbd3652ddcc7_16 (fun _ => false) e = false := rfl

/- 《云南省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019292f403f12c67
原文节选
第四条（节选）　省人民政府水行政主管部门是全省水文工作的主管部门，其直属的省水文机构具体负责组织实施管理工作。
职责主体与前置条件
-/
def check_233b9ca539c8_4 : Rule :=
  ⟨"其直属的省水文机构", "组织实施管理工作", .responsible⟩
def applies_233b9ca539c8_4 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "省人民政府水行政主管部门是全省水文工作的主管部门" && review check_233b9ca539c8_4 e == .carriedOut
theorem rule_233b9ca539c8_4 (s : String → Bool) (e : Evidence) :
    applies_233b9ca539c8_4 s e = true ↔ s "省人民政府水行政主管部门是全省水文工作的主管部门" = true ∧
    e.sameCase = true ∧ e.identity "其直属的省水文机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "组织实施管理工作" = .yes ∧ e.conditions = .yes ∧ e.action "其直属的省水文机构" "组织实施管理工作" = .yes := by
  unfold applies_233b9ca539c8_4
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_233b9ca539c8_4 e
example : tests check_233b9ca539c8_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_233b9ca539c8_4 (fun _ => false) e = false := rfl

/- 《云南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da00a118e7
原文节选
第十八条（节选）　法制宣传教育实行领导负责制和目标管理责任制，各地区、各单位的主要负责人具体负责本地、本单位的法制宣传教育工作。
职责主体与前置条件
-/
def check_1b19e59470e3_18 : Rule :=
  ⟨"各地区、各单位的主要负责人", "本地、本单位的法制宣传教育工作", .responsible⟩
def applies_1b19e59470e3_18 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "法制宣传教育实行领导负责制和目标管理责任制" && review check_1b19e59470e3_18 e == .carriedOut
theorem rule_1b19e59470e3_18 (s : String → Bool) (e : Evidence) :
    applies_1b19e59470e3_18 s e = true ↔ s "法制宣传教育实行领导负责制和目标管理责任制" = true ∧
    e.sameCase = true ∧ e.identity "各地区、各单位的主要负责人" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "本地、本单位的法制宣传教育工作" = .yes ∧ e.conditions = .yes ∧ e.action "各地区、各单位的主要负责人" "本地、本单位的法制宣传教育工作" = .yes := by
  unfold applies_1b19e59470e3_18
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_1b19e59470e3_18 e
example : tests check_1b19e59470e3_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_1b19e59470e3_18 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
