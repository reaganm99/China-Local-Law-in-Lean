import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第五条（节选）　自治州林业和草原部门和有关县（市）人民政府确定的精河枸杞产业主管部门（以下统称精河枸杞产业主管部门）负责本行政区域内精河枸杞产业管理工作。
职责分配中的具体承办事项
-/
def check_f9c3cbbd5bd4_5 : Rule :=
  ⟨"自治州林业和草原部门和有关县（市）人民政府确定的精河枸杞产业主管部门（以下统称精河枸杞产业主管部门）", "负责本行政区域内精河枸杞产业管理工作", .responsible⟩
def applies_f9c3cbbd5bd4_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_f9c3cbbd5bd4_5 e == .carriedOut
theorem rule_f9c3cbbd5bd4_5 (s : String → Bool) (e : Evidence) :
    applies_f9c3cbbd5bd4_5 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "自治州林业和草原部门和有关县（市）人民政府确定的精河枸杞产业主管部门（以下统称精河枸杞产业主管部门）" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责本行政区域内精河枸杞产业管理工作" = .yes ∧ e.conditions = .yes ∧ e.action "自治州林业和草原部门和有关县（市）人民政府确定的精河枸杞产业主管部门（以下统称精河枸杞产业主管部门）" "负责本行政区域内精河枸杞产业管理工作" = .yes := by
  unfold applies_f9c3cbbd5bd4_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_f9c3cbbd5bd4_5 e
example : tests check_f9c3cbbd5bd4_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_f9c3cbbd5bd4_5 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
