import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第九条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_256171ac2db3_9 : List String := ["符合国家有关规定"]
def meets_256171ac2db3_9 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_256171ac2db3_9.all fun key => reviews "执行" key == some true)
theorem rule_256171ac2db3_9 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_256171ac2db3_9 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_256171ac2db3_9, r "执行" k = some true := by
  simp [meets_256171ac2db3_9, List.all_eq_true, and_assoc]
example : meets_256171ac2db3_9 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_256171ac2db3_9 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_256171ac2db3_9 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_256171ac2db3_9 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_256171ac2db3_9 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第二十六条（节选）　按照国家有关规定执行
地方分句中的行为和依据核对
-/
def criteria_256171ac2db3_26 : List String := ["符合国家有关规定"]
def meets_256171ac2db3_26 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_256171ac2db3_26.all fun key => reviews "执行" key == some true)
theorem rule_256171ac2db3_26 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_256171ac2db3_26 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_256171ac2db3_26, r "执行" k = some true := by
  simp [meets_256171ac2db3_26, List.all_eq_true, and_assoc]
example : meets_256171ac2db3_26 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_256171ac2db3_26 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_256171ac2db3_26 true true (fun _ => some true) (fun _ k => some (k != "符合国家有关规定")) = false := by decide
example : meets_256171ac2db3_26 true true (fun _ => some true) (fun _ k => if k == "符合国家有关规定" then none else some true) = false := by decide
example : meets_256171ac2db3_26 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第四十五条（节选）　依法申请
地方分句中的行为和依据核对
-/
def criteria_256171ac2db3_45 : List String := ["法律依据"]
def meets_256171ac2db3_45 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "申请" == some true &&
    (criteria_256171ac2db3_45.all fun key => reviews "申请" key == some true)
theorem rule_256171ac2db3_45 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_256171ac2db3_45 a s e r = true ↔ a = true ∧ s = true ∧ e "申请" = some true ∧
    ∀ k ∈ criteria_256171ac2db3_45, r "申请" k = some true := by
  simp [meets_256171ac2db3_45, List.all_eq_true, and_assoc]
example : meets_256171ac2db3_45 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_256171ac2db3_45 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_256171ac2db3_45 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_256171ac2db3_45 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_256171ac2db3_45 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
