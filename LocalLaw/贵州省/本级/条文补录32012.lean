import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《贵州省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118a275202
原文节选
第二十二条（节选）　统一编制
地方程序中的时间与方式要求
-/
def criteria_1cba9b5b6430_22 : List String := ["统一办理"]
def meets_1cba9b5b6430_22 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "编制" == some true &&
    (criteria_1cba9b5b6430_22.all fun key => reviews "编制" key == some true)
theorem rule_1cba9b5b6430_22 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_1cba9b5b6430_22 a s e r = true ↔ a = true ∧ s = true ∧ e "编制" = some true ∧
    ∀ k ∈ criteria_1cba9b5b6430_22, r "编制" k = some true := by
  simp [meets_1cba9b5b6430_22, List.all_eq_true, and_assoc]
example : meets_1cba9b5b6430_22 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_1cba9b5b6430_22 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_1cba9b5b6430_22 true true (fun _ => some true) (fun _ k => some (k != "统一办理")) = false := by decide
example : meets_1cba9b5b6430_22 true true (fun _ => some true) (fun _ k => if k == "统一办理" then none else some true) = false := by decide
example : meets_1cba9b5b6430_22 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《贵州省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11bc98210177
原文节选
第二十三条（节选）　立即组织
地方程序中的时间与方式要求
-/
def criteria_c6be35123998_23 : List String := ["立即"]
def meets_c6be35123998_23 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "组织" == some true &&
    (criteria_c6be35123998_23.all fun key => reviews "组织" key == some true)
theorem rule_c6be35123998_23 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_c6be35123998_23 a s e r = true ↔ a = true ∧ s = true ∧ e "组织" = some true ∧
    ∀ k ∈ criteria_c6be35123998_23, r "组织" k = some true := by
  simp [meets_c6be35123998_23, List.all_eq_true, and_assoc]
example : meets_c6be35123998_23 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_c6be35123998_23 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_c6be35123998_23 true true (fun _ => some true) (fun _ k => some (k != "立即")) = false := by decide
example : meets_c6be35123998_23 true true (fun _ => some true) (fun _ k => if k == "立即" then none else some true) = false := by decide
example : meets_c6be35123998_23 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《贵州省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11bc98210177
原文节选
第二十四条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_c6be35123998_24 : List String := ["面向社会"]
def meets_c6be35123998_24 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_c6be35123998_24.all fun key => reviews "公布" key == some true)
theorem rule_c6be35123998_24 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_c6be35123998_24 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_c6be35123998_24, r "公布" k = some true := by
  simp [meets_c6be35123998_24, List.all_eq_true, and_assoc]
example : meets_c6be35123998_24 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_c6be35123998_24 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_c6be35123998_24 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_c6be35123998_24 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_c6be35123998_24 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
