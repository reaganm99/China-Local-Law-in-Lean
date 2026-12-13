import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第二十八条（节选）　及时组织
地方程序中的时间与方式要求
-/
def criteria_9df9532956e3_28 : List String := ["及时"]
def meets_9df9532956e3_28 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "组织" == some true &&
    (criteria_9df9532956e3_28.all fun key => reviews "组织" key == some true)
theorem rule_9df9532956e3_28 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_9df9532956e3_28 a s e r = true ↔ a = true ∧ s = true ∧ e "组织" = some true ∧
    ∀ k ∈ criteria_9df9532956e3_28, r "组织" k = some true := by
  simp [meets_9df9532956e3_28, List.all_eq_true, and_assoc]
example : meets_9df9532956e3_28 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_9df9532956e3_28 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_9df9532956e3_28 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_9df9532956e3_28 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_9df9532956e3_28 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第十二条（节选）　及时协调
地方程序中的时间与方式要求
-/
def criteria_11feb2690c8f_12 : List String := ["及时"]
def meets_11feb2690c8f_12 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "协调" == some true &&
    (criteria_11feb2690c8f_12.all fun key => reviews "协调" key == some true)
theorem rule_11feb2690c8f_12 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_11feb2690c8f_12 a s e r = true ↔ a = true ∧ s = true ∧ e "协调" = some true ∧
    ∀ k ∈ criteria_11feb2690c8f_12, r "协调" k = some true := by
  simp [meets_11feb2690c8f_12, List.all_eq_true, and_assoc]
example : meets_11feb2690c8f_12 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_11feb2690c8f_12 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_11feb2690c8f_12 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_11feb2690c8f_12 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_11feb2690c8f_12 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
