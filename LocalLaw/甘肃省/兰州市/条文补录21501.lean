import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第七条（节选）　市、县（区）人民政府应急管理部门履行同级安全生产委员会办公室的职责，负责本行政区域内城市安全发展的综合监督管理工作，指导、协调本级人民政府有关部门和下级人民政府开展城市安全风险管控工作。
职责分配中的具体承办事项
-/
def check_8329ec8dcfcf_7 : Rule :=
  ⟨"市、县（区）人民政府应急管理部门", "履行同级安全生产委员会办公室的职责", .responsible⟩
def applies_8329ec8dcfcf_7 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_8329ec8dcfcf_7 e == .carriedOut
theorem rule_8329ec8dcfcf_7 (s : String → Bool) (e : Evidence) :
    applies_8329ec8dcfcf_7 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "市、县（区）人民政府应急管理部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "履行同级安全生产委员会办公室的职责" = .yes ∧ e.conditions = .yes ∧ e.action "市、县（区）人民政府应急管理部门" "履行同级安全生产委员会办公室的职责" = .yes := by
  unfold applies_8329ec8dcfcf_7
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_8329ec8dcfcf_7 e
example : tests check_8329ec8dcfcf_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_8329ec8dcfcf_7 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
