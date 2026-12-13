import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文节选
第三十三条（节选）　定期开展
地方程序中的时间与方式要求
-/
def criteria_2734ba00ba2a_33 : List String := ["定期"]
def meets_2734ba00ba2a_33 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "开展" == some true &&
    (criteria_2734ba00ba2a_33.all fun key => reviews "开展" key == some true)
theorem rule_2734ba00ba2a_33 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_2734ba00ba2a_33 a s e r = true ↔ a = true ∧ s = true ∧ e "开展" = some true ∧
    ∀ k ∈ criteria_2734ba00ba2a_33, r "开展" k = some true := by
  simp [meets_2734ba00ba2a_33, List.all_eq_true, and_assoc]
example : meets_2734ba00ba2a_33 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_2734ba00ba2a_33 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_2734ba00ba2a_33 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_2734ba00ba2a_33 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_2734ba00ba2a_33 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文节选
第三十六条（节选）　及时向社会公布
地方程序中的时间与方式要求
-/
def criteria_2734ba00ba2a_36 : List String := ["及时", "面向社会"]
def meets_2734ba00ba2a_36 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_2734ba00ba2a_36.all fun key => reviews "公布" key == some true)
theorem rule_2734ba00ba2a_36 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_2734ba00ba2a_36 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_2734ba00ba2a_36, r "公布" k = some true := by
  simp [meets_2734ba00ba2a_36, List.all_eq_true, and_assoc]
example : meets_2734ba00ba2a_36 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_2734ba00ba2a_36 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_2734ba00ba2a_36 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_2734ba00ba2a_36 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_2734ba00ba2a_36 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《四川省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd080ef1425d0
原文节选
第十二条（节选）　定期报备
地方程序中的时间与方式要求
-/
def criteria_32913db28e93_12 : List String := ["定期"]
def meets_32913db28e93_12 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报备" == some true &&
    (criteria_32913db28e93_12.all fun key => reviews "报备" key == some true)
theorem rule_32913db28e93_12 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_32913db28e93_12 a s e r = true ↔ a = true ∧ s = true ∧ e "报备" = some true ∧
    ∀ k ∈ criteria_32913db28e93_12, r "报备" k = some true := by
  simp [meets_32913db28e93_12, List.all_eq_true, and_assoc]
example : meets_32913db28e93_12 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_32913db28e93_12 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_32913db28e93_12 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_32913db28e93_12 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_32913db28e93_12 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
