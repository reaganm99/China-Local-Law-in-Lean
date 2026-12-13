import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第四条（节选）　自治区保密工作领导机构领导全区保密工作。
监督、指导与职权范围
-/
def check_9e7a6b658a8c_4 : Rule :=
  ⟨"自治区保密工作领导机构", "领导全区保密工作", .responsible⟩
def applies_9e7a6b658a8c_4 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_9e7a6b658a8c_4 e == .carriedOut
theorem rule_9e7a6b658a8c_4 (s : String → Bool) (e : Evidence) :
    applies_9e7a6b658a8c_4 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "自治区保密工作领导机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "领导全区保密工作" = .yes ∧ e.conditions = .yes ∧ e.action "自治区保密工作领导机构" "领导全区保密工作" = .yes := by
  unfold applies_9e7a6b658a8c_4
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_9e7a6b658a8c_4 e
example : tests check_9e7a6b658a8c_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_9e7a6b658a8c_4 (fun _ => false) e = false := rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第二十八条（节选）　本办法具体应用中的问题由自治区民政厅负责解释。
职责分配中的具体承办事项
-/
def check_e7cb6bfaa6d1_28 : Rule :=
  ⟨"自治区民政厅", "负责解释", .responsible⟩
def applies_e7cb6bfaa6d1_28 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本办法具体应用中的问题" && review check_e7cb6bfaa6d1_28 e == .carriedOut
theorem rule_e7cb6bfaa6d1_28 (s : String → Bool) (e : Evidence) :
    applies_e7cb6bfaa6d1_28 s e = true ↔ s "本办法具体应用中的问题" = true ∧
    e.sameCase = true ∧ e.identity "自治区民政厅" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责解释" = .yes ∧ e.conditions = .yes ∧ e.action "自治区民政厅" "负责解释" = .yes := by
  unfold applies_e7cb6bfaa6d1_28
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_e7cb6bfaa6d1_28 e
example : tests check_e7cb6bfaa6d1_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_e7cb6bfaa6d1_28 (fun _ => false) e = false := rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第七条（节选）　县级以上人民政府发展和改革行政主管部门（以下简称节能主管部门）负责本行政区域内的节能综合监督管理工作。
职责分配中的具体承办事项
-/
def check_9c5d8ecfc70d_7 : Rule :=
  ⟨"县级以上人民政府发展和改革行政主管部门（以下简称节能主管部门）", "负责本行政区域内的节能综合监督管理工作", .responsible⟩
def applies_9c5d8ecfc70d_7 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_9c5d8ecfc70d_7 e == .carriedOut
theorem rule_9c5d8ecfc70d_7 (s : String → Bool) (e : Evidence) :
    applies_9c5d8ecfc70d_7 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府发展和改革行政主管部门（以下简称节能主管部门）" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责本行政区域内的节能综合监督管理工作" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府发展和改革行政主管部门（以下简称节能主管部门）" "负责本行政区域内的节能综合监督管理工作" = .yes := by
  unfold applies_9c5d8ecfc70d_7
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_9c5d8ecfc70d_7 e
example : tests check_9c5d8ecfc70d_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_9c5d8ecfc70d_7 (fun _ => false) e = false := rfl

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第十条（节选）　开发区管委会履行开发区建筑市场和建筑活动的监督管理职责，负责开发区内的建设项目的工程报建、招投标、质量监督、安全施工和文明施工的管理，颁发许可证。
职责分配中的具体承办事项
-/
def check_a07bc7351f03_10 : Rule :=
  ⟨"开发区管委会", "履行开发区建筑市场和建筑活动的监督管理职责", .responsible⟩
def applies_a07bc7351f03_10 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_a07bc7351f03_10 e == .carriedOut
theorem rule_a07bc7351f03_10 (s : String → Bool) (e : Evidence) :
    applies_a07bc7351f03_10 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "开发区管委会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "履行开发区建筑市场和建筑活动的监督管理职责" = .yes ∧ e.conditions = .yes ∧ e.action "开发区管委会" "履行开发区建筑市场和建筑活动的监督管理职责" = .yes := by
  unfold applies_a07bc7351f03_10
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_a07bc7351f03_10 e
example : tests check_a07bc7351f03_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_a07bc7351f03_10 (fun _ => false) e = false := rfl

/- 《阿拉尔经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4
原文节选
第八条（节选）　管委会负责开发区建筑市场和建筑活动的监督，受委托办理建设项目的建设规划选址意见书、建设用地规划许可证、建设工程规划许可证和施工许可证。
职责分配中的具体承办事项
-/
def check_5e04ada246c0_8 : Rule :=
  ⟨"管委会", "负责开发区建筑市场和建筑活动的监督", .responsible⟩
def applies_5e04ada246c0_8 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_5e04ada246c0_8 e == .carriedOut
theorem rule_5e04ada246c0_8 (s : String → Bool) (e : Evidence) :
    applies_5e04ada246c0_8 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "管委会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责开发区建筑市场和建筑活动的监督" = .yes ∧ e.conditions = .yes ∧ e.action "管委会" "负责开发区建筑市场和建筑活动的监督" = .yes := by
  unfold applies_5e04ada246c0_8
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_5e04ada246c0_8 e
example : tests check_5e04ada246c0_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_5e04ada246c0_8 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
