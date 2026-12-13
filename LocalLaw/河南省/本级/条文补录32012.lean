import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第十六条（节选）　立即执行
地方程序中的时间与方式要求
-/
def criteria_0534e4eb8b9b_16 : List String := ["立即"]
def meets_0534e4eb8b9b_16 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "执行" == some true &&
    (criteria_0534e4eb8b9b_16.all fun key => reviews "执行" key == some true)
theorem rule_0534e4eb8b9b_16 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_0534e4eb8b9b_16 a s e r = true ↔ a = true ∧ s = true ∧ e "执行" = some true ∧
    ∀ k ∈ criteria_0534e4eb8b9b_16, r "执行" k = some true := by
  simp [meets_0534e4eb8b9b_16, List.all_eq_true, and_assoc]
example : meets_0534e4eb8b9b_16 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_0534e4eb8b9b_16 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_0534e4eb8b9b_16 true true (fun _ => some true) (fun _ k => some (k != "立即")) = false := by decide
example : meets_0534e4eb8b9b_16 true true (fun _ => some true) (fun _ k => if k == "立即" then none else some true) = false := by decide
example : meets_0534e4eb8b9b_16 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第二十二条（节选）　及时通报
地方程序中的时间与方式要求
-/
def criteria_0534e4eb8b9b_22 : List String := ["及时"]
def meets_0534e4eb8b9b_22 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "通报" == some true &&
    (criteria_0534e4eb8b9b_22.all fun key => reviews "通报" key == some true)
theorem rule_0534e4eb8b9b_22 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_0534e4eb8b9b_22 a s e r = true ↔ a = true ∧ s = true ∧ e "通报" = some true ∧
    ∀ k ∈ criteria_0534e4eb8b9b_22, r "通报" k = some true := by
  simp [meets_0534e4eb8b9b_22, List.all_eq_true, and_assoc]
example : meets_0534e4eb8b9b_22 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_0534e4eb8b9b_22 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_0534e4eb8b9b_22 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_0534e4eb8b9b_22 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_0534e4eb8b9b_22 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第三十条（节选）　及时通报
地方程序中的时间与方式要求
-/
def criteria_0534e4eb8b9b_30 : List String := ["及时"]
def meets_0534e4eb8b9b_30 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "通报" == some true &&
    (criteria_0534e4eb8b9b_30.all fun key => reviews "通报" key == some true)
theorem rule_0534e4eb8b9b_30 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_0534e4eb8b9b_30 a s e r = true ↔ a = true ∧ s = true ∧ e "通报" = some true ∧
    ∀ k ∈ criteria_0534e4eb8b9b_30, r "通报" k = some true := by
  simp [meets_0534e4eb8b9b_30, List.all_eq_true, and_assoc]
example : meets_0534e4eb8b9b_30 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_0534e4eb8b9b_30 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_0534e4eb8b9b_30 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_0534e4eb8b9b_30 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_0534e4eb8b9b_30 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第三十一条（节选）　及时报送
地方程序中的时间与方式要求
-/
def criteria_0534e4eb8b9b_31 : List String := ["及时"]
def meets_0534e4eb8b9b_31 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报送" == some true &&
    (criteria_0534e4eb8b9b_31.all fun key => reviews "报送" key == some true)
theorem rule_0534e4eb8b9b_31 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_0534e4eb8b9b_31 a s e r = true ↔ a = true ∧ s = true ∧ e "报送" = some true ∧
    ∀ k ∈ criteria_0534e4eb8b9b_31, r "报送" k = some true := by
  simp [meets_0534e4eb8b9b_31, List.all_eq_true, and_assoc]
example : meets_0534e4eb8b9b_31 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_0534e4eb8b9b_31 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_0534e4eb8b9b_31 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_0534e4eb8b9b_31 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_0534e4eb8b9b_31 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第三十三条（节选）　及时通报
地方程序中的时间与方式要求
-/
def criteria_0534e4eb8b9b_33 : List String := ["及时"]
def meets_0534e4eb8b9b_33 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "通报" == some true &&
    (criteria_0534e4eb8b9b_33.all fun key => reviews "通报" key == some true)
theorem rule_0534e4eb8b9b_33 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_0534e4eb8b9b_33 a s e r = true ↔ a = true ∧ s = true ∧ e "通报" = some true ∧
    ∀ k ∈ criteria_0534e4eb8b9b_33, r "通报" k = some true := by
  simp [meets_0534e4eb8b9b_33, List.all_eq_true, and_assoc]
example : meets_0534e4eb8b9b_33 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_0534e4eb8b9b_33 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_0534e4eb8b9b_33 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_0534e4eb8b9b_33 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_0534e4eb8b9b_33 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第三十七条（节选）　及时向社会公布
地方程序中的时间与方式要求
-/
def criteria_0534e4eb8b9b_37 : List String := ["及时", "面向社会"]
def meets_0534e4eb8b9b_37 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_0534e4eb8b9b_37.all fun key => reviews "公布" key == some true)
theorem rule_0534e4eb8b9b_37 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_0534e4eb8b9b_37 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_0534e4eb8b9b_37, r "公布" k = some true := by
  simp [meets_0534e4eb8b9b_37, List.all_eq_true, and_assoc]
example : meets_0534e4eb8b9b_37 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_0534e4eb8b9b_37 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_0534e4eb8b9b_37 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_0534e4eb8b9b_37 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_0534e4eb8b9b_37 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第二十三条（节选）　定期开展
地方程序中的时间与方式要求
-/
def criteria_01a0511e2fc0_23 : List String := ["定期"]
def meets_01a0511e2fc0_23 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "开展" == some true &&
    (criteria_01a0511e2fc0_23.all fun key => reviews "开展" key == some true)
theorem rule_01a0511e2fc0_23 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_01a0511e2fc0_23 a s e r = true ↔ a = true ∧ s = true ∧ e "开展" = some true ∧
    ∀ k ∈ criteria_01a0511e2fc0_23, r "开展" k = some true := by
  simp [meets_01a0511e2fc0_23, List.all_eq_true, and_assoc]
example : meets_01a0511e2fc0_23 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_01a0511e2fc0_23 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_01a0511e2fc0_23 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_01a0511e2fc0_23 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_01a0511e2fc0_23 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第二十五条（节选）　及时告知
地方程序中的时间与方式要求
-/
def criteria_01a0511e2fc0_25 : List String := ["及时"]
def meets_01a0511e2fc0_25 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "告知" == some true &&
    (criteria_01a0511e2fc0_25.all fun key => reviews "告知" key == some true)
theorem rule_01a0511e2fc0_25 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_01a0511e2fc0_25 a s e r = true ↔ a = true ∧ s = true ∧ e "告知" = some true ∧
    ∀ k ∈ criteria_01a0511e2fc0_25, r "告知" k = some true := by
  simp [meets_01a0511e2fc0_25, List.all_eq_true, and_assoc]
example : meets_01a0511e2fc0_25 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_01a0511e2fc0_25 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_01a0511e2fc0_25 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_01a0511e2fc0_25 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_01a0511e2fc0_25 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
