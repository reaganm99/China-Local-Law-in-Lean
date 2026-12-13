import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文节选
第二十四条（节选）　房地产开发经营企业，应对其建设的住宅小区和各类楼宇负责物业管理，或委托有管理能力的单位负责物业管理。
职责分配中的具体承办事项
-/
def check_b412aa7e86aa_24 : Rule :=
  ⟨"或委托有管理能力的单位", "负责物业管理", .responsible⟩
def applies_b412aa7e86aa_24 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "房地产开发经营企业，应对其建设的住宅小区和各类楼宇负责物业管理" && review check_b412aa7e86aa_24 e == .carriedOut
theorem rule_b412aa7e86aa_24 (s : String → Bool) (e : Evidence) :
    applies_b412aa7e86aa_24 s e = true ↔ s "房地产开发经营企业，应对其建设的住宅小区和各类楼宇负责物业管理" = true ∧
    e.sameCase = true ∧ e.identity "或委托有管理能力的单位" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责物业管理" = .yes ∧ e.conditions = .yes ∧ e.action "或委托有管理能力的单位" "负责物业管理" = .yes := by
  unfold applies_b412aa7e86aa_24
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_b412aa7e86aa_24 e
example : tests check_b412aa7e86aa_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_b412aa7e86aa_24 (fun _ => false) e = false := rfl

/- 《广东省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299ce672850ab
原文节选
第六条（节选）　总林长负责全省林长制工作，组织领导全省林业资源保护发展，对林长制工作进行总督导。
监督、指导与职权范围
-/
def check_bbca3833c592_6 : Rule :=
  ⟨"组织", "领导全省林业资源保护发展", .responsible⟩
def applies_bbca3833c592_6 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "总林长负责全省林长制工作" && review check_bbca3833c592_6 e == .carriedOut
theorem rule_bbca3833c592_6 (s : String → Bool) (e : Evidence) :
    applies_bbca3833c592_6 s e = true ↔ s "总林长负责全省林长制工作" = true ∧
    e.sameCase = true ∧ e.identity "组织" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "领导全省林业资源保护发展" = .yes ∧ e.conditions = .yes ∧ e.action "组织" "领导全省林业资源保护发展" = .yes := by
  unfold applies_bbca3833c592_6
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_bbca3833c592_6 e
example : tests check_bbca3833c592_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_bbca3833c592_6 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
