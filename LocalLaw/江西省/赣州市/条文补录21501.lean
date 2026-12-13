import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第七条（节选）　赣南客家围屋保护专家委员会由文化、文物、考古、历史、规划、旅游、建筑、土地、社会、经济和法律等领域专家组成，负责赣南客家围屋保护利用的咨询、指导、评估相关工作，日常工作由市人民政府文物主管部门负责。
指定承办关系与权限
-/
def check_c6344acd3aa4_7 : Rule :=
  ⟨"市人民政府文物主管部门", "日常工作", .responsible⟩
def applies_c6344acd3aa4_7 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "赣南客家围屋保护专家委员会由文化、文物、考古、历史、规划、旅游、建筑、土地、社会、经济和法律等领域专家组成，负责赣南客家围屋保护利用的咨询、指导、评估相关工作" && review check_c6344acd3aa4_7 e == .carriedOut
theorem rule_c6344acd3aa4_7 (s : String → Bool) (e : Evidence) :
    applies_c6344acd3aa4_7 s e = true ↔ s "赣南客家围屋保护专家委员会由文化、文物、考古、历史、规划、旅游、建筑、土地、社会、经济和法律等领域专家组成，负责赣南客家围屋保护利用的咨询、指导、评估相关工作" = true ∧
    e.sameCase = true ∧ e.identity "市人民政府文物主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "日常工作" = .yes ∧ e.conditions = .yes ∧ e.action "市人民政府文物主管部门" "日常工作" = .yes := by
  unfold applies_c6344acd3aa4_7
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_c6344acd3aa4_7 e
example : tests check_c6344acd3aa4_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_c6344acd3aa4_7 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
