import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第二十四条（节选）　向社会发布
地方程序中的时间与方式要求
-/
def criteria_1ea174deb3c7_24 : List String := ["面向社会"]
def meets_1ea174deb3c7_24 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "发布" == some true &&
    (criteria_1ea174deb3c7_24.all fun key => reviews "发布" key == some true)
theorem rule_1ea174deb3c7_24 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_1ea174deb3c7_24 a s e r = true ↔ a = true ∧ s = true ∧ e "发布" = some true ∧
    ∀ k ∈ criteria_1ea174deb3c7_24, r "发布" k = some true := by
  simp [meets_1ea174deb3c7_24, List.all_eq_true, and_assoc]
example : meets_1ea174deb3c7_24 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_1ea174deb3c7_24 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_1ea174deb3c7_24 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_1ea174deb3c7_24 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_1ea174deb3c7_24 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
