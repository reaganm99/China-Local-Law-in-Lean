import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文节选
第二十五条（节选）　按照有关规定处理
地方分句中的行为和依据核对
-/
def criteria_30f10677ce82_25 : List String := ["符合指定规定"]
def meets_30f10677ce82_25 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "处理" == some true &&
    (criteria_30f10677ce82_25.all fun key => reviews "处理" key == some true)
theorem rule_30f10677ce82_25 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_30f10677ce82_25 a s e r = true ↔ a = true ∧ s = true ∧ e "处理" = some true ∧
    ∀ k ∈ criteria_30f10677ce82_25, r "处理" k = some true := by
  simp [meets_30f10677ce82_25, List.all_eq_true, and_assoc]
example : meets_30f10677ce82_25 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_30f10677ce82_25 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_30f10677ce82_25 true true (fun _ => some true) (fun _ k => some (k != "符合指定规定")) = false := by decide
example : meets_30f10677ce82_25 true true (fun _ => some true) (fun _ k => if k == "符合指定规定" then none else some true) = false := by decide
example : meets_30f10677ce82_25 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第二十三条（节选）　定期开展
地方程序中的时间与方式要求
-/
def criteria_bc2c28dcaf05_23 : List String := ["定期"]
def meets_bc2c28dcaf05_23 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "开展" == some true &&
    (criteria_bc2c28dcaf05_23.all fun key => reviews "开展" key == some true)
theorem rule_bc2c28dcaf05_23 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_bc2c28dcaf05_23 a s e r = true ↔ a = true ∧ s = true ∧ e "开展" = some true ∧
    ∀ k ∈ criteria_bc2c28dcaf05_23, r "开展" k = some true := by
  simp [meets_bc2c28dcaf05_23, List.all_eq_true, and_assoc]
example : meets_bc2c28dcaf05_23 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_bc2c28dcaf05_23 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_bc2c28dcaf05_23 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_bc2c28dcaf05_23 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_bc2c28dcaf05_23 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第二十五条（节选）　依法确认
地方分句中的行为和依据核对
-/
def criteria_0b15e21c1158_25 : List String := ["法律依据"]
def meets_0b15e21c1158_25 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "确认" == some true &&
    (criteria_0b15e21c1158_25.all fun key => reviews "确认" key == some true)
theorem rule_0b15e21c1158_25 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_0b15e21c1158_25 a s e r = true ↔ a = true ∧ s = true ∧ e "确认" = some true ∧
    ∀ k ∈ criteria_0b15e21c1158_25, r "确认" k = some true := by
  simp [meets_0b15e21c1158_25, List.all_eq_true, and_assoc]
example : meets_0b15e21c1158_25 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_0b15e21c1158_25 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_0b15e21c1158_25 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_0b15e21c1158_25 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_0b15e21c1158_25 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第二十四条（节选）　事先告知
地方程序中的时间与方式要求
-/
def criteria_6a83c535926b_24 : List String := ["在相应事项之前"]
def meets_6a83c535926b_24 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "告知" == some true &&
    (criteria_6a83c535926b_24.all fun key => reviews "告知" key == some true)
theorem rule_6a83c535926b_24 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_6a83c535926b_24 a s e r = true ↔ a = true ∧ s = true ∧ e "告知" = some true ∧
    ∀ k ∈ criteria_6a83c535926b_24, r "告知" k = some true := by
  simp [meets_6a83c535926b_24, List.all_eq_true, and_assoc]
example : meets_6a83c535926b_24 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_6a83c535926b_24 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_6a83c535926b_24 true true (fun _ => some true) (fun _ k => some (k != "在相应事项之前")) = false := by decide
example : meets_6a83c535926b_24 true true (fun _ => some true) (fun _ k => if k == "在相应事项之前" then none else some true) = false := by decide
example : meets_6a83c535926b_24 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《四川省预防控制狂犬病条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f41e17ebc
原文节选
第十三条（节选）　及时通报
地方程序中的时间与方式要求
-/
def criteria_875c5f4972a4_13 : List String := ["及时"]
def meets_875c5f4972a4_13 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "通报" == some true &&
    (criteria_875c5f4972a4_13.all fun key => reviews "通报" key == some true)
theorem rule_875c5f4972a4_13 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_875c5f4972a4_13 a s e r = true ↔ a = true ∧ s = true ∧ e "通报" = some true ∧
    ∀ k ∈ criteria_875c5f4972a4_13, r "通报" k = some true := by
  simp [meets_875c5f4972a4_13, List.all_eq_true, and_assoc]
example : meets_875c5f4972a4_13 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_875c5f4972a4_13 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_875c5f4972a4_13 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_875c5f4972a4_13 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_875c5f4972a4_13 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
