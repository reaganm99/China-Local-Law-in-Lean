import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《河北省人民防空工程维护与使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5d3053611
原文节选
第二十五条（节选）　依法赔偿
地方分句中的行为和依据核对
-/
def criteria_a0f76a8a81c4_25 : List String := ["法律依据"]
def meets_a0f76a8a81c4_25 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "赔偿" == some true &&
    (criteria_a0f76a8a81c4_25.all fun key => reviews "赔偿" key == some true)
theorem rule_a0f76a8a81c4_25 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_a0f76a8a81c4_25 a s e r = true ↔ a = true ∧ s = true ∧ e "赔偿" = some true ∧
    ∀ k ∈ criteria_a0f76a8a81c4_25, r "赔偿" k = some true := by
  simp [meets_a0f76a8a81c4_25, List.all_eq_true, and_assoc]
example : meets_a0f76a8a81c4_25 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_a0f76a8a81c4_25 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_a0f76a8a81c4_25 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_a0f76a8a81c4_25 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_a0f76a8a81c4_25 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
