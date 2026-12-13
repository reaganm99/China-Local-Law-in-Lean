import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《天津市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
原文节选
第二十三条（节选）　无偿提供
地方程序中的时间与方式要求
-/
def criteria_c64f659481e4_23 : List String := ["无偿"]
def meets_c64f659481e4_23 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "提供" == some true &&
    (criteria_c64f659481e4_23.all fun key => reviews "提供" key == some true)
theorem rule_c64f659481e4_23 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_c64f659481e4_23 a s e r = true ↔ a = true ∧ s = true ∧ e "提供" = some true ∧
    ∀ k ∈ criteria_c64f659481e4_23, r "提供" k = some true := by
  simp [meets_c64f659481e4_23, List.all_eq_true, and_assoc]
example : meets_c64f659481e4_23 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_c64f659481e4_23 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_c64f659481e4_23 true true (fun _ => some true) (fun _ k => some (k != "无偿")) = false := by decide
example : meets_c64f659481e4_23 true true (fun _ => some true) (fun _ k => if k == "无偿" then none else some true) = false := by decide
example : meets_c64f659481e4_23 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第十六条（节选）　及时督促
地方程序中的时间与方式要求
-/
def criteria_b60a6dd5fd31_16 : List String := ["及时"]
def meets_b60a6dd5fd31_16 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "督促" == some true &&
    (criteria_b60a6dd5fd31_16.all fun key => reviews "督促" key == some true)
theorem rule_b60a6dd5fd31_16 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_b60a6dd5fd31_16 a s e r = true ↔ a = true ∧ s = true ∧ e "督促" = some true ∧
    ∀ k ∈ criteria_b60a6dd5fd31_16, r "督促" k = some true := by
  simp [meets_b60a6dd5fd31_16, List.all_eq_true, and_assoc]
example : meets_b60a6dd5fd31_16 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_b60a6dd5fd31_16 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_b60a6dd5fd31_16 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_b60a6dd5fd31_16 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_b60a6dd5fd31_16 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
