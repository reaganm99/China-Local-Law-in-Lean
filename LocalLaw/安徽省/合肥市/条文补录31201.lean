import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《合肥市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845a43a04e3
原文节选
第十三条（节选）　主动承担
地方程序中的时间与方式要求
-/
def criteria_4938627d94e0_13 : List String := ["主动"]
def meets_4938627d94e0_13 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "承担" == some true &&
    (criteria_4938627d94e0_13.all fun key => reviews "承担" key == some true)
theorem rule_4938627d94e0_13 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_4938627d94e0_13 a s e r = true ↔ a = true ∧ s = true ∧ e "承担" = some true ∧
    ∀ k ∈ criteria_4938627d94e0_13, r "承担" k = some true := by
  simp [meets_4938627d94e0_13, List.all_eq_true, and_assoc]
example : meets_4938627d94e0_13 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_4938627d94e0_13 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_4938627d94e0_13 true true (fun _ => some true) (fun _ k => some (k != "主动")) = false := by decide
example : meets_4938627d94e0_13 true true (fun _ => some true) (fun _ k => if k == "主动" then none else some true) = false := by decide
example : meets_4938627d94e0_13 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
