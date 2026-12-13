import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文节选
第十四条（节选）　向社会公示
地方程序中的时间与方式要求
-/
def criteria_2dcc2e042df1_14 : List String := ["面向社会"]
def meets_2dcc2e042df1_14 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公示" == some true &&
    (criteria_2dcc2e042df1_14.all fun key => reviews "公示" key == some true)
theorem rule_2dcc2e042df1_14 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_2dcc2e042df1_14 a s e r = true ↔ a = true ∧ s = true ∧ e "公示" = some true ∧
    ∀ k ∈ criteria_2dcc2e042df1_14, r "公示" k = some true := by
  simp [meets_2dcc2e042df1_14, List.all_eq_true, and_assoc]
example : meets_2dcc2e042df1_14 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_2dcc2e042df1_14 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_2dcc2e042df1_14 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_2dcc2e042df1_14 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_2dcc2e042df1_14 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文节选
第十五条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_2dcc2e042df1_15 : List String := ["面向社会"]
def meets_2dcc2e042df1_15 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_2dcc2e042df1_15.all fun key => reviews "公布" key == some true)
theorem rule_2dcc2e042df1_15 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_2dcc2e042df1_15 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_2dcc2e042df1_15, r "公布" k = some true := by
  simp [meets_2dcc2e042df1_15, List.all_eq_true, and_assoc]
example : meets_2dcc2e042df1_15 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_2dcc2e042df1_15 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_2dcc2e042df1_15 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_2dcc2e042df1_15 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_2dcc2e042df1_15 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《福建省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db4bcf5aa3556
原文节选
第十一条（节选）　及时反馈
地方程序中的时间与方式要求
-/
def criteria_491f1fac0240_11 : List String := ["及时"]
def meets_491f1fac0240_11 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "反馈" == some true &&
    (criteria_491f1fac0240_11.all fun key => reviews "反馈" key == some true)
theorem rule_491f1fac0240_11 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_491f1fac0240_11 a s e r = true ↔ a = true ∧ s = true ∧ e "反馈" = some true ∧
    ∀ k ∈ criteria_491f1fac0240_11, r "反馈" k = some true := by
  simp [meets_491f1fac0240_11, List.all_eq_true, and_assoc]
example : meets_491f1fac0240_11 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_491f1fac0240_11 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_491f1fac0240_11 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_491f1fac0240_11 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_491f1fac0240_11 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《福建省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db4bcf5aa3556
原文节选
第十五条（节选）　及时通报
地方程序中的时间与方式要求
-/
def criteria_491f1fac0240_15 : List String := ["及时"]
def meets_491f1fac0240_15 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "通报" == some true &&
    (criteria_491f1fac0240_15.all fun key => reviews "通报" key == some true)
theorem rule_491f1fac0240_15 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_491f1fac0240_15 a s e r = true ↔ a = true ∧ s = true ∧ e "通报" = some true ∧
    ∀ k ∈ criteria_491f1fac0240_15, r "通报" k = some true := by
  simp [meets_491f1fac0240_15, List.all_eq_true, and_assoc]
example : meets_491f1fac0240_15 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_491f1fac0240_15 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_491f1fac0240_15 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_491f1fac0240_15 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_491f1fac0240_15 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第十一条（节选）　及时提出
地方程序中的时间与方式要求
-/
def criteria_d97fede34703_11 : List String := ["及时"]
def meets_d97fede34703_11 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "提出" == some true &&
    (criteria_d97fede34703_11.all fun key => reviews "提出" key == some true)
theorem rule_d97fede34703_11 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_d97fede34703_11 a s e r = true ↔ a = true ∧ s = true ∧ e "提出" = some true ∧
    ∀ k ∈ criteria_d97fede34703_11, r "提出" k = some true := by
  simp [meets_d97fede34703_11, List.all_eq_true, and_assoc]
example : meets_d97fede34703_11 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_d97fede34703_11 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_d97fede34703_11 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_d97fede34703_11 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_d97fede34703_11 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第十二条（节选）　书面告知
地方程序中的时间与方式要求
-/
def criteria_9a3a72d2880f_12 : List String := ["书面形式"]
def meets_9a3a72d2880f_12 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "告知" == some true &&
    (criteria_9a3a72d2880f_12.all fun key => reviews "告知" key == some true)
theorem rule_9a3a72d2880f_12 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_9a3a72d2880f_12 a s e r = true ↔ a = true ∧ s = true ∧ e "告知" = some true ∧
    ∀ k ∈ criteria_9a3a72d2880f_12, r "告知" k = some true := by
  simp [meets_9a3a72d2880f_12, List.all_eq_true, and_assoc]
example : meets_9a3a72d2880f_12 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_9a3a72d2880f_12 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_9a3a72d2880f_12 true true (fun _ => some true) (fun _ k => some (k != "书面形式")) = false := by decide
example : meets_9a3a72d2880f_12 true true (fun _ => some true) (fun _ k => if k == "书面形式" then none else some true) = false := by decide
example : meets_9a3a72d2880f_12 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第五十条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_9a3a72d2880f_50 : List String := ["面向社会"]
def meets_9a3a72d2880f_50 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_9a3a72d2880f_50.all fun key => reviews "公布" key == some true)
theorem rule_9a3a72d2880f_50 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_9a3a72d2880f_50 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_9a3a72d2880f_50, r "公布" k = some true := by
  simp [meets_9a3a72d2880f_50, List.all_eq_true, and_assoc]
example : meets_9a3a72d2880f_50 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_9a3a72d2880f_50 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_9a3a72d2880f_50 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_9a3a72d2880f_50 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_9a3a72d2880f_50 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
