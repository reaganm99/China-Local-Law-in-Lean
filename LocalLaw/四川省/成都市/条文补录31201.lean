import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第十三条（节选）　按照国家有关规定审批
地方分句中的行为和依据核对
-/
def criteria_09c8087cfe6e_13 : List String := ["符合国家有关规定"]
def meets_09c8087cfe6e_13 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "审批" == some true &&
    (criteria_09c8087cfe6e_13.all fun key => reviews "审批" key == some true)
theorem rule_09c8087cfe6e_13 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_09c8087cfe6e_13 a s e r = true ↔ a = true ∧ s = true ∧ e "审批" = some true ∧
    ∀ k ∈ criteria_09c8087cfe6e_13, r "审批" k = some true := by
  simp [meets_09c8087cfe6e_13, List.all_eq_true, and_assoc]
example : meets_09c8087cfe6e_13 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_09c8087cfe6e_13 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_09c8087cfe6e_13 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_09c8087cfe6e_13 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_09c8087cfe6e_13 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
