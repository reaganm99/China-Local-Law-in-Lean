import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177658d117d0ed3
原文节选
第十四条（节选）　定期报备
地方程序中的时间与方式要求
-/
def criteria_2e27e3878e01_14 : List String := ["定期"]
def meets_2e27e3878e01_14 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报备" == some true &&
    (criteria_2e27e3878e01_14.all fun key => reviews "报备" key == some true)
theorem rule_2e27e3878e01_14 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_2e27e3878e01_14 a s e r = true ↔ a = true ∧ s = true ∧ e "报备" = some true ∧
    ∀ k ∈ criteria_2e27e3878e01_14, r "报备" k = some true := by
  simp [meets_2e27e3878e01_14, List.all_eq_true, and_assoc]
example : meets_2e27e3878e01_14 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_2e27e3878e01_14 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_2e27e3878e01_14 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_2e27e3878e01_14 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_2e27e3878e01_14 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第三十一条（节选）　向社会提供
地方程序中的时间与方式要求
-/
def criteria_06ea8b6e57bf_31 : List String := ["面向社会"]
def meets_06ea8b6e57bf_31 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "提供" == some true &&
    (criteria_06ea8b6e57bf_31.all fun key => reviews "提供" key == some true)
theorem rule_06ea8b6e57bf_31 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_06ea8b6e57bf_31 a s e r = true ↔ a = true ∧ s = true ∧ e "提供" = some true ∧
    ∀ k ∈ criteria_06ea8b6e57bf_31, r "提供" k = some true := by
  simp [meets_06ea8b6e57bf_31, List.all_eq_true, and_assoc]
example : meets_06ea8b6e57bf_31 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_06ea8b6e57bf_31 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_06ea8b6e57bf_31 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_06ea8b6e57bf_31 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_06ea8b6e57bf_31 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第四十条（节选）　统一编制
地方程序中的时间与方式要求
-/
def criteria_06ea8b6e57bf_40 : List String := ["统一办理"]
def meets_06ea8b6e57bf_40 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "编制" == some true &&
    (criteria_06ea8b6e57bf_40.all fun key => reviews "编制" key == some true)
theorem rule_06ea8b6e57bf_40 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_06ea8b6e57bf_40 a s e r = true ↔ a = true ∧ s = true ∧ e "编制" = some true ∧
    ∀ k ∈ criteria_06ea8b6e57bf_40, r "编制" k = some true := by
  simp [meets_06ea8b6e57bf_40, List.all_eq_true, and_assoc]
example : meets_06ea8b6e57bf_40 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_06ea8b6e57bf_40 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_06ea8b6e57bf_40 true true (fun _ => some true) (fun _ k => some (k != "统一办理")) = false := by decide
example : meets_06ea8b6e57bf_40 true true (fun _ => some true) (fun _ k => if k == "统一办理" then none else some true) = false := by decide
example : meets_06ea8b6e57bf_40 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
