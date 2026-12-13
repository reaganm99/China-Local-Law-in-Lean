import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第三十五条（节选）　依法处置
地方分句中的行为和依据核对
-/
def criteria_be0e44880a10_35 : List String := ["法律依据"]
def meets_be0e44880a10_35 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "处置" == some true &&
    (criteria_be0e44880a10_35.all fun key => reviews "处置" key == some true)
theorem rule_be0e44880a10_35 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_be0e44880a10_35 a s e r = true ↔ a = true ∧ s = true ∧ e "处置" = some true ∧
    ∀ k ∈ criteria_be0e44880a10_35, r "处置" k = some true := by
  simp [meets_be0e44880a10_35, List.all_eq_true, and_assoc]
example : meets_be0e44880a10_35 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_be0e44880a10_35 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_be0e44880a10_35 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_be0e44880a10_35 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_be0e44880a10_35 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第三十三条（节选）　及时处理
地方程序中的时间与方式要求
-/
def criteria_a9475638fdb3_33 : List String := ["及时"]
def meets_a9475638fdb3_33 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "处理" == some true &&
    (criteria_a9475638fdb3_33.all fun key => reviews "处理" key == some true)
theorem rule_a9475638fdb3_33 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_a9475638fdb3_33 a s e r = true ↔ a = true ∧ s = true ∧ e "处理" = some true ∧
    ∀ k ∈ criteria_a9475638fdb3_33, r "处理" k = some true := by
  simp [meets_a9475638fdb3_33, List.all_eq_true, and_assoc]
example : meets_a9475638fdb3_33 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_a9475638fdb3_33 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_a9475638fdb3_33 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_a9475638fdb3_33 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_a9475638fdb3_33 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文节选
第十九条（节选）　如实提供
地方程序中的时间与方式要求
-/
def criteria_dad72953b103_19 : List String := ["真实"]
def meets_dad72953b103_19 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "提供" == some true &&
    (criteria_dad72953b103_19.all fun key => reviews "提供" key == some true)
theorem rule_dad72953b103_19 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_dad72953b103_19 a s e r = true ↔ a = true ∧ s = true ∧ e "提供" = some true ∧
    ∀ k ∈ criteria_dad72953b103_19, r "提供" k = some true := by
  simp [meets_dad72953b103_19, List.all_eq_true, and_assoc]
example : meets_dad72953b103_19 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_dad72953b103_19 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_dad72953b103_19 true true (fun _ => some true) (fun _ k => some (k != "真实")) = false := by decide
example : meets_dad72953b103_19 true true (fun _ => some true) (fun _ k => if k == "真实" then none else some true) = false := by decide
example : meets_dad72953b103_19 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文节选
第三十一条（节选）　定期检查
地方程序中的时间与方式要求
-/
def criteria_dad72953b103_31 : List String := ["定期"]
def meets_dad72953b103_31 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "检查" == some true &&
    (criteria_dad72953b103_31.all fun key => reviews "检查" key == some true)
theorem rule_dad72953b103_31 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_dad72953b103_31 a s e r = true ↔ a = true ∧ s = true ∧ e "检查" = some true ∧
    ∀ k ∈ criteria_dad72953b103_31, r "检查" k = some true := by
  simp [meets_dad72953b103_31, List.all_eq_true, and_assoc]
example : meets_dad72953b103_31 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_dad72953b103_31 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_dad72953b103_31 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_dad72953b103_31 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_dad72953b103_31 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
