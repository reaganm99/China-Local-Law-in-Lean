import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《山西省人民防空工程建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb015382f408e
原文节选
第十四条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_ca579b765dad_14 : List String := ["面向社会"]
def meets_ca579b765dad_14 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_ca579b765dad_14.all fun key => reviews "公布" key == some true)
theorem rule_ca579b765dad_14 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_ca579b765dad_14 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_ca579b765dad_14, r "公布" k = some true := by
  simp [meets_ca579b765dad_14, List.all_eq_true, and_assoc]
example : meets_ca579b765dad_14 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_ca579b765dad_14 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_ca579b765dad_14 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_ca579b765dad_14 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_ca579b765dad_14 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《山西省人民防空工程建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb015382f408e
原文节选
第二十四条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_ca579b765dad_24 : List String := ["面向社会"]
def meets_ca579b765dad_24 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_ca579b765dad_24.all fun key => reviews "公布" key == some true)
theorem rule_ca579b765dad_24 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_ca579b765dad_24 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_ca579b765dad_24, r "公布" k = some true := by
  simp [meets_ca579b765dad_24, List.all_eq_true, and_assoc]
example : meets_ca579b765dad_24 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_ca579b765dad_24 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_ca579b765dad_24 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_ca579b765dad_24 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_ca579b765dad_24 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《山西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192f4db2a3677ee
原文节选
第二十二条（节选）　书面征求
地方程序中的时间与方式要求
-/
def criteria_aa4864d0c08a_22 : List String := ["书面形式"]
def meets_aa4864d0c08a_22 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "征求" == some true &&
    (criteria_aa4864d0c08a_22.all fun key => reviews "征求" key == some true)
theorem rule_aa4864d0c08a_22 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_aa4864d0c08a_22 a s e r = true ↔ a = true ∧ s = true ∧ e "征求" = some true ∧
    ∀ k ∈ criteria_aa4864d0c08a_22, r "征求" k = some true := by
  simp [meets_aa4864d0c08a_22, List.all_eq_true, and_assoc]
example : meets_aa4864d0c08a_22 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_aa4864d0c08a_22 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_aa4864d0c08a_22 true true (fun _ => some true) (fun _ k => some (k != "书面形式")) = false := by decide
example : meets_aa4864d0c08a_22 true true (fun _ => some true) (fun _ k => if k == "书面形式" then none else some true) = false := by decide
example : meets_aa4864d0c08a_22 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
