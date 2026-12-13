import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第二十九条（节选）　事先告知
地方程序中的时间与方式要求
-/
def criteria_09fa367ed826_29 : List String := ["在相应事项之前"]
def meets_09fa367ed826_29 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "告知" == some true &&
    (criteria_09fa367ed826_29.all fun key => reviews "告知" key == some true)
theorem rule_09fa367ed826_29 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_09fa367ed826_29 a s e r = true ↔ a = true ∧ s = true ∧ e "告知" = some true ∧
    ∀ k ∈ criteria_09fa367ed826_29, r "告知" k = some true := by
  simp [meets_09fa367ed826_29, List.all_eq_true, and_assoc]
example : meets_09fa367ed826_29 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_09fa367ed826_29 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_09fa367ed826_29 true true (fun _ => some true) (fun _ k => some (k != "在相应事项之前")) = false := by decide
example : meets_09fa367ed826_29 true true (fun _ => some true) (fun _ k => if k == "在相应事项之前" then none else some true) = false := by decide
example : meets_09fa367ed826_29 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第三十条（节选）　定期检查
地方程序中的时间与方式要求
-/
def criteria_09fa367ed826_30 : List String := ["定期"]
def meets_09fa367ed826_30 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "检查" == some true &&
    (criteria_09fa367ed826_30.all fun key => reviews "检查" key == some true)
theorem rule_09fa367ed826_30 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_09fa367ed826_30 a s e r = true ↔ a = true ∧ s = true ∧ e "检查" = some true ∧
    ∀ k ∈ criteria_09fa367ed826_30, r "检查" k = some true := by
  simp [meets_09fa367ed826_30, List.all_eq_true, and_assoc]
example : meets_09fa367ed826_30 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_09fa367ed826_30 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_09fa367ed826_30 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_09fa367ed826_30 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_09fa367ed826_30 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
