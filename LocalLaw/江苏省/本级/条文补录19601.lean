import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第十九条（节选）　核电厂场内核事故应急预案由核电厂营运单位按照规定编制和报批，报省核应急委员会和所在地设区的市人民政府备案。
指定办理主体与事项
-/
def check_933d4736365f_19 : Rule :=
  ⟨"核电厂营运单位", "按照规定编制和报批", .responsible⟩
def applies_933d4736365f_19 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "核电厂场内核事故应急预案" && review check_933d4736365f_19 e == .carriedOut
theorem rule_933d4736365f_19 (s : String → Bool) (e : Evidence) :
    applies_933d4736365f_19 s e = true ↔ s "核电厂场内核事故应急预案" = true ∧
    e.sameCase = true ∧ e.identity "核电厂营运单位" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "按照规定编制和报批" = .yes ∧ e.conditions = .yes ∧ e.action "核电厂营运单位" "按照规定编制和报批" = .yes := by
  unfold applies_933d4736365f_19
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_933d4736365f_19 e
example : tests check_933d4736365f_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_933d4736365f_19 (fun _ => false) e = false := rfl

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第十条（节选）　各级各类档案馆由同级档案主管部门依据国务院有关规定统筹规划，各级综合档案馆、专门档案馆和专业主管部门设置的部门档案馆，由同级人民政府批准设立。
指定办理主体与事项
-/
def check_65364a9ef3d4_10 : Rule :=
  ⟨"同级人民政府", "批准设立", .responsible⟩
def applies_65364a9ef3d4_10 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "各级各类档案馆由同级档案主管部门依据国务院有关规定统筹规划，各级综合档案馆、专门档案馆和专业主管部门设置的部门档案馆" && review check_65364a9ef3d4_10 e == .carriedOut
theorem rule_65364a9ef3d4_10 (s : String → Bool) (e : Evidence) :
    applies_65364a9ef3d4_10 s e = true ↔ s "各级各类档案馆由同级档案主管部门依据国务院有关规定统筹规划，各级综合档案馆、专门档案馆和专业主管部门设置的部门档案馆" = true ∧
    e.sameCase = true ∧ e.identity "同级人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "批准设立" = .yes ∧ e.conditions = .yes ∧ e.action "同级人民政府" "批准设立" = .yes := by
  unfold applies_65364a9ef3d4_10
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_65364a9ef3d4_10 e
example : tests check_65364a9ef3d4_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_65364a9ef3d4_10 (fun _ => false) e = false := rfl

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第四条（节选）　省、设区的市献血办公室和县（市、区）卫生健康行政部门设立或者指定的专门机构负责本行政区域内的献血日常工作。
职责主体与前置条件
-/
def check_1d40a7474914_4 : Rule :=
  ⟨"省、设区的市献血办公室和县（市、区）卫生健康行政部门设立或者指定的专门机构", "本行政区域内的献血日常工作", .responsible⟩
def applies_1d40a7474914_4 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_1d40a7474914_4 e == .carriedOut
theorem rule_1d40a7474914_4 (s : String → Bool) (e : Evidence) :
    applies_1d40a7474914_4 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "省、设区的市献血办公室和县（市、区）卫生健康行政部门设立或者指定的专门机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "本行政区域内的献血日常工作" = .yes ∧ e.conditions = .yes ∧ e.action "省、设区的市献血办公室和县（市、区）卫生健康行政部门设立或者指定的专门机构" "本行政区域内的献血日常工作" = .yes := by
  unfold applies_1d40a7474914_4
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_1d40a7474914_4 e
example : tests check_1d40a7474914_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_1d40a7474914_4 (fun _ => false) e = false := rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第五条（节选）　高速公路治安管理，由高速交警机构负责实施，其治安管理职权由省公安机关依照国家有关规定决定。
指定事项与负责主体
-/
def check_c88e4faede7c_5 : Rule :=
  ⟨"高速交警机构", "高速公路治安管理", .responsible⟩
def applies_c88e4faede7c_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "高速公路治安管理" && review check_c88e4faede7c_5 e == .carriedOut
theorem rule_c88e4faede7c_5 (s : String → Bool) (e : Evidence) :
    applies_c88e4faede7c_5 s e = true ↔ s "高速公路治安管理" = true ∧
    e.sameCase = true ∧ e.identity "高速交警机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "高速公路治安管理" = .yes ∧ e.conditions = .yes ∧ e.action "高速交警机构" "高速公路治安管理" = .yes := by
  unfold applies_c88e4faede7c_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_c88e4faede7c_5 e
example : tests check_c88e4faede7c_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_c88e4faede7c_5 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
