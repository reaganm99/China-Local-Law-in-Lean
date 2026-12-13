import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第四十一条（节选）　常务委员会秘书长负责处理常务委员会机关的日常工作和主任会议交付的工作。
职责分配中的具体承办事项
-/
def check_091aa65d4696_41 : Rule :=
  ⟨"常务委员会秘书长", "负责处理常务委员会机关的日常工作和主任会议交付的工作", .responsible⟩
def applies_091aa65d4696_41 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_091aa65d4696_41 e == .carriedOut
theorem rule_091aa65d4696_41 (s : String → Bool) (e : Evidence) :
    applies_091aa65d4696_41 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "常务委员会秘书长" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责处理常务委员会机关的日常工作和主任会议交付的工作" = .yes ∧ e.conditions = .yes ∧ e.action "常务委员会秘书长" "负责处理常务委员会机关的日常工作和主任会议交付的工作" = .yes := by
  unfold applies_091aa65d4696_41
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_091aa65d4696_41 e
example : tests check_091aa65d4696_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_091aa65d4696_41 (fun _ => false) e = false := rfl

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第四条（节选）　县级以上人民政府经济和信息化主管部门（以下简称信息化主管部门）负责本行政区域内信息化建设和发展的统筹推进、指导协调和监督管理。
职责分配中的具体承办事项
-/
def check_5116096802ad_4 : Rule :=
  ⟨"县级以上人民政府经济和信息化主管部门（以下简称信息化主管部门）", "负责本行政区域内信息化建设和发展的统筹推进、指导协调和监督管理", .responsible⟩
def applies_5116096802ad_4 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_5116096802ad_4 e == .carriedOut
theorem rule_5116096802ad_4 (s : String → Bool) (e : Evidence) :
    applies_5116096802ad_4 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府经济和信息化主管部门（以下简称信息化主管部门）" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责本行政区域内信息化建设和发展的统筹推进、指导协调和监督管理" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府经济和信息化主管部门（以下简称信息化主管部门）" "负责本行政区域内信息化建设和发展的统筹推进、指导协调和监督管理" = .yes := by
  unfold applies_5116096802ad_4
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_5116096802ad_4 e
example : tests check_5116096802ad_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_5116096802ad_4 (fun _ => false) e = false := rfl

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第三十三条（节选）　本条例具体应用中的问题，由山西省水利厅负责解释。
职责分配中的具体承办事项
-/
def check_3de1d05ccfc0_33 : Rule :=
  ⟨"山西省水利厅", "负责解释", .responsible⟩
def applies_3de1d05ccfc0_33 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条例具体应用中的问题" && review check_3de1d05ccfc0_33 e == .carriedOut
theorem rule_3de1d05ccfc0_33 (s : String → Bool) (e : Evidence) :
    applies_3de1d05ccfc0_33 s e = true ↔ s "本条例具体应用中的问题" = true ∧
    e.sameCase = true ∧ e.identity "山西省水利厅" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责解释" = .yes ∧ e.conditions = .yes ∧ e.action "山西省水利厅" "负责解释" = .yes := by
  unfold applies_3de1d05ccfc0_33
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_3de1d05ccfc0_33 e
example : tests check_3de1d05ccfc0_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_3de1d05ccfc0_33 (fun _ => false) e = false := rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第七条（节选）　上级红十字会指导下级红十字会的工作，下级红十字会向上级红十字会报告重要事项。
监督、指导与职权范围
-/
def check_ff18f64d3188_7 : Rule :=
  ⟨"上级红十字会", "指导下级红十字会的工作", .responsible⟩
def applies_ff18f64d3188_7 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_ff18f64d3188_7 e == .carriedOut
theorem rule_ff18f64d3188_7 (s : String → Bool) (e : Evidence) :
    applies_ff18f64d3188_7 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "上级红十字会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "指导下级红十字会的工作" = .yes ∧ e.conditions = .yes ∧ e.action "上级红十字会" "指导下级红十字会的工作" = .yes := by
  unfold applies_ff18f64d3188_7
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_ff18f64d3188_7 e
example : tests check_ff18f64d3188_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_ff18f64d3188_7 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
