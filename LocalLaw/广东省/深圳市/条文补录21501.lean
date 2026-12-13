import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第六条（节选）　深圳市义工联合会（以下简称市义工联）负责组织、协调全市义工服务活动，各区义工联合会（以下简称区义工联）负责组织、协调本行政区域内的义工服务活动。
职责分配中的具体承办事项
-/
def check_859ead5dff3e_6 : Rule :=
  ⟨"深圳市义工联合会（以下简称市义工联）", "负责组织、协调全市义工服务活动", .responsible⟩
def applies_859ead5dff3e_6 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_859ead5dff3e_6 e == .carriedOut
theorem rule_859ead5dff3e_6 (s : String → Bool) (e : Evidence) :
    applies_859ead5dff3e_6 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "深圳市义工联合会（以下简称市义工联）" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责组织、协调全市义工服务活动" = .yes ∧ e.conditions = .yes ∧ e.action "深圳市义工联合会（以下简称市义工联）" "负责组织、协调全市义工服务活动" = .yes := by
  unfold applies_859ead5dff3e_6
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_859ead5dff3e_6 e
example : tests check_859ead5dff3e_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_859ead5dff3e_6 (fun _ => false) e = false := rfl

/- 《深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4
原文节选
第二十三条（节选）　选联任工委负责代表来信来访日常工作，对重要问题，转交有关专门委员会或者工作机构处理，必要时报主任会议审议。
职责分配中的具体承办事项
-/
def check_a6ad4f9b4303_23 : Rule :=
  ⟨"选联任工委", "负责代表来信来访日常工作", .responsible⟩
def applies_a6ad4f9b4303_23 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_a6ad4f9b4303_23 e == .carriedOut
theorem rule_a6ad4f9b4303_23 (s : String → Bool) (e : Evidence) :
    applies_a6ad4f9b4303_23 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "选联任工委" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责代表来信来访日常工作" = .yes ∧ e.conditions = .yes ∧ e.action "选联任工委" "负责代表来信来访日常工作" = .yes := by
  unfold applies_a6ad4f9b4303_23
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_a6ad4f9b4303_23 e
example : tests check_a6ad4f9b4303_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_a6ad4f9b4303_23 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
