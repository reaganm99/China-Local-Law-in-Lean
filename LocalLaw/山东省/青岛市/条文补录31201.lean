import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第十条（节选）　事先告知
地方程序中的时间与方式要求
-/
def criteria_f40cfcc2e551_10 : List String := ["在相应事项之前"]
def meets_f40cfcc2e551_10 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "告知" == some true &&
    (criteria_f40cfcc2e551_10.all fun key => reviews "告知" key == some true)
theorem rule_f40cfcc2e551_10 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_f40cfcc2e551_10 a s e r = true ↔ a = true ∧ s = true ∧ e "告知" = some true ∧
    ∀ k ∈ criteria_f40cfcc2e551_10, r "告知" k = some true := by
  simp [meets_f40cfcc2e551_10, List.all_eq_true, and_assoc]
example : meets_f40cfcc2e551_10 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_f40cfcc2e551_10 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_f40cfcc2e551_10 true true (fun _ => some true) (fun _ k => some (k != "在相应事项之前")) = false := by decide
example : meets_f40cfcc2e551_10 true true (fun _ => some true) (fun _ k => if k == "在相应事项之前" then none else some true) = false := by decide
example : meets_f40cfcc2e551_10 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第二十七条（节选）　如实提供
地方程序中的时间与方式要求
-/
def criteria_f571ba7bf12b_27 : List String := ["真实"]
def meets_f571ba7bf12b_27 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "提供" == some true &&
    (criteria_f571ba7bf12b_27.all fun key => reviews "提供" key == some true)
theorem rule_f571ba7bf12b_27 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_f571ba7bf12b_27 a s e r = true ↔ a = true ∧ s = true ∧ e "提供" = some true ∧
    ∀ k ∈ criteria_f571ba7bf12b_27, r "提供" k = some true := by
  simp [meets_f571ba7bf12b_27, List.all_eq_true, and_assoc]
example : meets_f571ba7bf12b_27 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_f571ba7bf12b_27 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_f571ba7bf12b_27 true true (fun _ => some true) (fun _ k => some (k != "真实")) = false := by decide
example : meets_f571ba7bf12b_27 true true (fun _ => some true) (fun _ k => if k == "真实" then none else some true) = false := by decide
example : meets_f571ba7bf12b_27 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第二十九条（节选）　及时报送
地方程序中的时间与方式要求
-/
def criteria_4cd48f082797_29 : List String := ["及时"]
def meets_4cd48f082797_29 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报送" == some true &&
    (criteria_4cd48f082797_29.all fun key => reviews "报送" key == some true)
theorem rule_4cd48f082797_29 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_4cd48f082797_29 a s e r = true ↔ a = true ∧ s = true ∧ e "报送" = some true ∧
    ∀ k ∈ criteria_4cd48f082797_29, r "报送" k = some true := by
  simp [meets_4cd48f082797_29, List.all_eq_true, and_assoc]
example : meets_4cd48f082797_29 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_4cd48f082797_29 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_4cd48f082797_29 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_4cd48f082797_29 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_4cd48f082797_29 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
