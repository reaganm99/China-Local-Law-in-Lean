import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第三十六条（节选）　及时处理
地方程序中的时间与方式要求
-/
def criteria_2d1b19d5a5cd_36 : List String := ["及时"]
def meets_2d1b19d5a5cd_36 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "处理" == some true &&
    (criteria_2d1b19d5a5cd_36.all fun key => reviews "处理" key == some true)
theorem rule_2d1b19d5a5cd_36 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_2d1b19d5a5cd_36 a s e r = true ↔ a = true ∧ s = true ∧ e "处理" = some true ∧
    ∀ k ∈ criteria_2d1b19d5a5cd_36, r "处理" k = some true := by
  simp [meets_2d1b19d5a5cd_36, List.all_eq_true, and_assoc]
example : meets_2d1b19d5a5cd_36 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_2d1b19d5a5cd_36 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_2d1b19d5a5cd_36 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_2d1b19d5a5cd_36 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_2d1b19d5a5cd_36 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第十三条（节选）　如实记录
地方程序中的时间与方式要求
-/
def criteria_3f1138a69e6d_13 : List String := ["真实"]
def meets_3f1138a69e6d_13 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "记录" == some true &&
    (criteria_3f1138a69e6d_13.all fun key => reviews "记录" key == some true)
theorem rule_3f1138a69e6d_13 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_3f1138a69e6d_13 a s e r = true ↔ a = true ∧ s = true ∧ e "记录" = some true ∧
    ∀ k ∈ criteria_3f1138a69e6d_13, r "记录" k = some true := by
  simp [meets_3f1138a69e6d_13, List.all_eq_true, and_assoc]
example : meets_3f1138a69e6d_13 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_3f1138a69e6d_13 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_3f1138a69e6d_13 true true (fun _ => some true) (fun _ k => some (k != "真实")) = false := by decide
example : meets_3f1138a69e6d_13 true true (fun _ => some true) (fun _ k => if k == "真实" then none else some true) = false := by decide
example : meets_3f1138a69e6d_13 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第二十条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_5aba2b9d4b26_20 : List String := ["面向社会"]
def meets_5aba2b9d4b26_20 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_5aba2b9d4b26_20.all fun key => reviews "公布" key == some true)
theorem rule_5aba2b9d4b26_20 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_5aba2b9d4b26_20 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_5aba2b9d4b26_20, r "公布" k = some true := by
  simp [meets_5aba2b9d4b26_20, List.all_eq_true, and_assoc]
example : meets_5aba2b9d4b26_20 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_5aba2b9d4b26_20 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_5aba2b9d4b26_20 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_5aba2b9d4b26_20 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_5aba2b9d4b26_20 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
