import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第二十六条（节选）　及时报告
地方程序中的时间与方式要求
-/
def criteria_99c123dc9228_26 : List String := ["及时"]
def meets_99c123dc9228_26 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_99c123dc9228_26.all fun key => reviews "报告" key == some true)
theorem rule_99c123dc9228_26 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_99c123dc9228_26 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_99c123dc9228_26, r "报告" k = some true := by
  simp [meets_99c123dc9228_26, List.all_eq_true, and_assoc]
example : meets_99c123dc9228_26 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_99c123dc9228_26 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_99c123dc9228_26 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_99c123dc9228_26 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_99c123dc9228_26 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《湖南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688ee0a441683
原文节选
第十一条（节选）　书面告知
地方程序中的时间与方式要求
-/
def criteria_22c157c3bc7f_11 : List String := ["书面形式"]
def meets_22c157c3bc7f_11 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "告知" == some true &&
    (criteria_22c157c3bc7f_11.all fun key => reviews "告知" key == some true)
theorem rule_22c157c3bc7f_11 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_22c157c3bc7f_11 a s e r = true ↔ a = true ∧ s = true ∧ e "告知" = some true ∧
    ∀ k ∈ criteria_22c157c3bc7f_11, r "告知" k = some true := by
  simp [meets_22c157c3bc7f_11, List.all_eq_true, and_assoc]
example : meets_22c157c3bc7f_11 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_22c157c3bc7f_11 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_22c157c3bc7f_11 true true (fun _ => some true) (fun _ k => some (k != "书面形式")) = false := by decide
example : meets_22c157c3bc7f_11 true true (fun _ => some true) (fun _ k => if k == "书面形式" then none else some true) = false := by decide
example : meets_22c157c3bc7f_11 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《湖南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688ee0a441683
原文节选
第十三条（节选）　定期开展
地方程序中的时间与方式要求
-/
def criteria_22c157c3bc7f_13 : List String := ["定期"]
def meets_22c157c3bc7f_13 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "开展" == some true &&
    (criteria_22c157c3bc7f_13.all fun key => reviews "开展" key == some true)
theorem rule_22c157c3bc7f_13 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_22c157c3bc7f_13 a s e r = true ↔ a = true ∧ s = true ∧ e "开展" = some true ∧
    ∀ k ∈ criteria_22c157c3bc7f_13, r "开展" k = some true := by
  simp [meets_22c157c3bc7f_13, List.all_eq_true, and_assoc]
example : meets_22c157c3bc7f_13 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_22c157c3bc7f_13 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_22c157c3bc7f_13 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_22c157c3bc7f_13 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_22c157c3bc7f_13 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《湖南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688ee0a441683
原文节选
第二十条（节选）　向社会公布
地方程序中的时间与方式要求
-/
def criteria_22c157c3bc7f_20 : List String := ["面向社会"]
def meets_22c157c3bc7f_20 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "公布" == some true &&
    (criteria_22c157c3bc7f_20.all fun key => reviews "公布" key == some true)
theorem rule_22c157c3bc7f_20 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_22c157c3bc7f_20 a s e r = true ↔ a = true ∧ s = true ∧ e "公布" = some true ∧
    ∀ k ∈ criteria_22c157c3bc7f_20, r "公布" k = some true := by
  simp [meets_22c157c3bc7f_20, List.all_eq_true, and_assoc]
example : meets_22c157c3bc7f_20 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_22c157c3bc7f_20 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_22c157c3bc7f_20 true true (fun _ => some true) (fun _ k => some (k != "面向社会")) = false := by decide
example : meets_22c157c3bc7f_20 true true (fun _ => some true) (fun _ k => if k == "面向社会" then none else some true) = false := by decide
example : meets_22c157c3bc7f_20 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第五条（节选）　定期报告
地方程序中的时间与方式要求
-/
def criteria_872ae7fb70a9_5 : List String := ["定期"]
def meets_872ae7fb70a9_5 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_872ae7fb70a9_5.all fun key => reviews "报告" key == some true)
theorem rule_872ae7fb70a9_5 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_872ae7fb70a9_5 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_872ae7fb70a9_5, r "报告" k = some true := by
  simp [meets_872ae7fb70a9_5, List.all_eq_true, and_assoc]
example : meets_872ae7fb70a9_5 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_872ae7fb70a9_5 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_872ae7fb70a9_5 true true (fun _ => some true) (fun _ k => some (k != "定期")) = false := by decide
example : meets_872ae7fb70a9_5 true true (fun _ => some true) (fun _ k => if k == "定期" then none else some true) = false := by decide
example : meets_872ae7fb70a9_5 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
