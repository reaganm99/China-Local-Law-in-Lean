import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第三十条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_f9e05c0efb2a_30 : List String := ["面向社会"]
def meets_f9e05c0efb2a_30 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_f9e05c0efb2a_30.all fun key => reviews "公布" key == some true)
theorem rule_f9e05c0efb2a_30 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_f9e05c0efb2a_30 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_f9e05c0efb2a_30, r "公布" k = some true := by
  simp [meets_f9e05c0efb2a_30, List.all_eq_true, and_assoc]
example : meets_f9e05c0efb2a_30 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_f9e05c0efb2a_30 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_f9e05c0efb2a_30 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_f9e05c0efb2a_30 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_f9e05c0efb2a_30 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
