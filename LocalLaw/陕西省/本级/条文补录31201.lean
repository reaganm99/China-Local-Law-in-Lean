import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第六十二条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_614625c854e5_62 : List String := ["面向社会"]
def meets_614625c854e5_62 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_614625c854e5_62.all fun key => reviews "公布" key == some true)
theorem rule_614625c854e5_62 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_614625c854e5_62 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_614625c854e5_62, r "公布" k = some true := by
  simp [meets_614625c854e5_62, List.all_eq_true, and_assoc]
example : meets_614625c854e5_62 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_614625c854e5_62 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_614625c854e5_62 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_614625c854e5_62 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_614625c854e5_62 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第三十三条（节选）　事先作出
地方程序中的时间与方式要求
-/
def criteria_f7f5119d8a14_33 : List String := ["在相应事项之前"]
def meets_f7f5119d8a14_33 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "作出" == some true &&
    (criteria_f7f5119d8a14_33.all fun key => reviews "作出" key == some true)
theorem rule_f7f5119d8a14_33 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_f7f5119d8a14_33 a s e r = true ↔ a = true ∧ s = true ∧ e "作出" = some true ∧
    ∀ k ∈ criteria_f7f5119d8a14_33, r "作出" k = some true := by
  simp [meets_f7f5119d8a14_33, List.all_eq_true, and_assoc]
example : meets_f7f5119d8a14_33 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_f7f5119d8a14_33 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_f7f5119d8a14_33 true true (fun _ => some true) (fun _ k => some (k != "在相应事项之前")) = false := by decide
example : meets_f7f5119d8a14_33 true true (fun _ => some true) (fun _ k => if k == "在相应事项之前" then none else some true) = false := by decide
example : meets_f7f5119d8a14_33 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第四十一条（节选）　定期开展
地方程序中的时间与方式要求
-/
def criteria_b81869629ec6_41 : List String := ["定期"]
def meets_b81869629ec6_41 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "开展" == some true &&
    (criteria_b81869629ec6_41.all fun key => reviews "开展" key == some true)
theorem rule_b81869629ec6_41 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_b81869629ec6_41 a s e r = true ↔ a = true ∧ s = true ∧ e "开展" = some true ∧
    ∀ k ∈ criteria_b81869629ec6_41, r "开展" k = some true := by
  simp [meets_b81869629ec6_41, List.all_eq_true, and_assoc]
example : meets_b81869629ec6_41 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_b81869629ec6_41 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_b81869629ec6_41 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_b81869629ec6_41 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_b81869629ec6_41 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第二条（节选）　依法选举
地方分句中的行为和依据核对
-/
def criteria_b2b4f1052571_2 : List String := ["法律依据"]
def meets_b2b4f1052571_2 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "选举" == some true &&
    (criteria_b2b4f1052571_2.all fun key => reviews "选举" key == some true)
theorem rule_b2b4f1052571_2 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_b2b4f1052571_2 a s e r = true ↔ a = true ∧ s = true ∧ e "选举" = some true ∧
    ∀ k ∈ criteria_b2b4f1052571_2, r "选举" k = some true := by
  simp [meets_b2b4f1052571_2, List.all_eq_true, and_assoc]
example : meets_b2b4f1052571_2 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_b2b4f1052571_2 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_b2b4f1052571_2 true true (fun _ => some true) (fun _ k => some (k != "法律依据")) = false := by decide
example : meets_b2b4f1052571_2 true true (fun _ => some true) (fun _ k => if k == "法律依据" then none else some true) = false := by decide
example : meets_b2b4f1052571_2 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第三十条（节选）　及时报告
地方程序中的时间与方式要求
-/
def criteria_f7d01ea47b07_30 : List String := ["及时"]
def meets_f7d01ea47b07_30 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_f7d01ea47b07_30.all fun key => reviews "报告" key == some true)
theorem rule_f7d01ea47b07_30 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_f7d01ea47b07_30 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_f7d01ea47b07_30, r "报告" k = some true := by
  simp [meets_f7d01ea47b07_30, List.all_eq_true, and_assoc]
example : meets_f7d01ea47b07_30 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_f7d01ea47b07_30 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_f7d01ea47b07_30 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_f7d01ea47b07_30 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_f7d01ea47b07_30 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第二十三条（节选）　及时报告
地方程序中的时间与方式要求
-/
def criteria_cd25b39cb4e5_23 : List String := ["及时"]
def meets_cd25b39cb4e5_23 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_cd25b39cb4e5_23.all fun key => reviews "报告" key == some true)
theorem rule_cd25b39cb4e5_23 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_cd25b39cb4e5_23 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_cd25b39cb4e5_23, r "报告" k = some true := by
  simp [meets_cd25b39cb4e5_23, List.all_eq_true, and_assoc]
example : meets_cd25b39cb4e5_23 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_cd25b39cb4e5_23 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_cd25b39cb4e5_23 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_cd25b39cb4e5_23 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_cd25b39cb4e5_23 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
