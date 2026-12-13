import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文节选
第二十八条（节选）　定期维护
地方程序中的时间与方式要求
-/
def criteria_9192bddd54e8_28 : List String := ["定期"]
def meets_9192bddd54e8_28 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "维护" == some true &&
    (criteria_9192bddd54e8_28.all fun key => reviews "维护" key == some true)
theorem rule_9192bddd54e8_28 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_9192bddd54e8_28 a s e r = true ↔ a = true ∧ s = true ∧ e "维护" = some true ∧
    ∀ k ∈ criteria_9192bddd54e8_28, r "维护" k = some true := by
  simp [meets_9192bddd54e8_28, List.all_eq_true, and_assoc]
example : meets_9192bddd54e8_28 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_9192bddd54e8_28 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_9192bddd54e8_28 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_9192bddd54e8_28 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_9192bddd54e8_28 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
