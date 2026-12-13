import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《海南省各级人民代表大会常务委员会信访工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e2fac4e99
原文节选
第二条（节选）　各级人民代表大会常务委员会(以下简称人大常委会)的信访工作为人大常委会履行法律赋予的各项职权服务，为促进民主与法制建设服务，为人民群众服务。
职责分配中的具体承办事项
-/
def check_c556b32112ac_2 : Rule :=
  ⟨"各级人民代表大会常务委员会(以下简称人大常委会)的信访工作为人大常委会", "履行法律赋予的各项职权服务", .responsible⟩
def applies_c556b32112ac_2 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_c556b32112ac_2 e == .carriedOut
theorem rule_c556b32112ac_2 (s : String → Bool) (e : Evidence) :
    applies_c556b32112ac_2 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "各级人民代表大会常务委员会(以下简称人大常委会)的信访工作为人大常委会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "履行法律赋予的各项职权服务" = .yes ∧ e.conditions = .yes ∧ e.action "各级人民代表大会常务委员会(以下简称人大常委会)的信访工作为人大常委会" "履行法律赋予的各项职权服务" = .yes := by
  unfold applies_c556b32112ac_2
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_c556b32112ac_2 e
example : tests check_c556b32112ac_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_c556b32112ac_2 (fun _ => false) e = false := rfl

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
原文节选
第二条（节选）　县级以上人民政府语言文字工作部门管理和监督本行政区域内国家通用语言文字的使用，其办事机构设在同级教育行政部门。
监督、指导与职权范围
-/
def check_93a2bf78f879_2 : Rule :=
  ⟨"县级以上人民政府语言文字工作部门", "管理和监督本行政区域内国家通用语言文字的使用", .responsible⟩
def applies_93a2bf78f879_2 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_93a2bf78f879_2 e == .carriedOut
theorem rule_93a2bf78f879_2 (s : String → Bool) (e : Evidence) :
    applies_93a2bf78f879_2 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府语言文字工作部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "管理和监督本行政区域内国家通用语言文字的使用" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府语言文字工作部门" "管理和监督本行政区域内国家通用语言文字的使用" = .yes := by
  unfold applies_93a2bf78f879_2
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_93a2bf78f879_2 e
example : tests check_93a2bf78f879_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_93a2bf78f879_2 (fun _ => false) e = false := rfl

/- 《海南省综合行政执法条例（试行）》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90a16f742f43
原文节选
第四条（节选）　市、县、自治县人民政府综合行政执法部门（以下简称综合行政执法部门）负责本行政区域综合行政执法具体工作。
职责分配中的具体承办事项
-/
def check_bd65ed9b2f8e_4 : Rule :=
  ⟨"市、县、自治县人民政府综合行政执法部门（以下简称综合行政执法部门）", "负责本行政区域综合行政执法具体工作", .responsible⟩
def applies_bd65ed9b2f8e_4 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_bd65ed9b2f8e_4 e == .carriedOut
theorem rule_bd65ed9b2f8e_4 (s : String → Bool) (e : Evidence) :
    applies_bd65ed9b2f8e_4 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "市、县、自治县人民政府综合行政执法部门（以下简称综合行政执法部门）" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责本行政区域综合行政执法具体工作" = .yes ∧ e.conditions = .yes ∧ e.action "市、县、自治县人民政府综合行政执法部门（以下简称综合行政执法部门）" "负责本行政区域综合行政执法具体工作" = .yes := by
  unfold applies_bd65ed9b2f8e_4
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_bd65ed9b2f8e_4 e
example : tests check_bd65ed9b2f8e_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_bd65ed9b2f8e_4 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
