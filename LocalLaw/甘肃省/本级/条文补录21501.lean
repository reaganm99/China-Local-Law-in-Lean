import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《甘肃省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ff5022e14
原文节选
第十三条（节选）　教师进修院校承担教师的培训任务。
职责分配中的具体承办事项
-/
def check_3ffcf0a7a46a_13 : Rule :=
  ⟨"教师进修院校", "承担教师的培训任务", .responsible⟩
def applies_3ffcf0a7a46a_13 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_3ffcf0a7a46a_13 e == .carriedOut
theorem rule_3ffcf0a7a46a_13 (s : String → Bool) (e : Evidence) :
    applies_3ffcf0a7a46a_13 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "教师进修院校" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "承担教师的培训任务" = .yes ∧ e.conditions = .yes ∧ e.action "教师进修院校" "承担教师的培训任务" = .yes := by
  unfold applies_3ffcf0a7a46a_13
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_3ffcf0a7a46a_13 e
example : tests check_3ffcf0a7a46a_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_3ffcf0a7a46a_13 (fun _ => false) e = false := rfl

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第五条（节选）　县级以上人民政府住房和城乡建设主管部门或者政府确定的主管部门（以下统称燃气主管部门）负责本行政区域内的燃气管理工作。
职责分配中的具体承办事项
-/
def check_35cd305b4b5f_5 : Rule :=
  ⟨"县级以上人民政府住房和城乡建设主管部门或者政府确定的主管部门（以下统称燃气主管部门）", "负责本行政区域内的燃气管理工作", .responsible⟩
def applies_35cd305b4b5f_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_35cd305b4b5f_5 e == .carriedOut
theorem rule_35cd305b4b5f_5 (s : String → Bool) (e : Evidence) :
    applies_35cd305b4b5f_5 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府住房和城乡建设主管部门或者政府确定的主管部门（以下统称燃气主管部门）" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责本行政区域内的燃气管理工作" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府住房和城乡建设主管部门或者政府确定的主管部门（以下统称燃气主管部门）" "负责本行政区域内的燃气管理工作" = .yes := by
  unfold applies_35cd305b4b5f_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_35cd305b4b5f_5 e
example : tests check_35cd305b4b5f_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_35cd305b4b5f_5 (fun _ => false) e = false := rfl

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第六条（节选）　上级红十字会指导下级红十字会工作。
监督、指导与职权范围
-/
def check_1fd4b000f950_6 : Rule :=
  ⟨"上级红十字会", "指导下级红十字会工作", .responsible⟩
def applies_1fd4b000f950_6 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_1fd4b000f950_6 e == .carriedOut
theorem rule_1fd4b000f950_6 (s : String → Bool) (e : Evidence) :
    applies_1fd4b000f950_6 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "上级红十字会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "指导下级红十字会工作" = .yes ∧ e.conditions = .yes ∧ e.action "上级红十字会" "指导下级红十字会工作" = .yes := by
  unfold applies_1fd4b000f950_6
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_1fd4b000f950_6 e
example : tests check_1fd4b000f950_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_1fd4b000f950_6 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
