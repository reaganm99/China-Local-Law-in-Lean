import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第三十条（节选）　及时收集
地方程序中的时间与方式要求
-/
def criteria_e68acf1bd3be_30 : List String := ["及时"]
def meets_e68acf1bd3be_30 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "收集" == some true &&
    (criteria_e68acf1bd3be_30.all fun key => reviews "收集" key == some true)
theorem rule_e68acf1bd3be_30 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_e68acf1bd3be_30 a s e r = true ↔ a = true ∧ s = true ∧ e "收集" = some true ∧
    ∀ k ∈ criteria_e68acf1bd3be_30, r "收集" k = some true := by
  simp [meets_e68acf1bd3be_30, List.all_eq_true, and_assoc]
example : meets_e68acf1bd3be_30 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_e68acf1bd3be_30 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_e68acf1bd3be_30 true true (fun _ => some true) (fun _ k => some (k != "及时")) = false := by decide
example : meets_e68acf1bd3be_30 true true (fun _ => some true) (fun _ k => if k == "及时" then none else some true) = false := by decide
example : meets_e68acf1bd3be_30 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第三十四条（节选）　立即报告
地方程序中的时间与方式要求
-/
def criteria_e68acf1bd3be_34 : List String := ["立即"]
def meets_e68acf1bd3be_34 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "报告" == some true &&
    (criteria_e68acf1bd3be_34.all fun key => reviews "报告" key == some true)
theorem rule_e68acf1bd3be_34 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_e68acf1bd3be_34 a s e r = true ↔ a = true ∧ s = true ∧ e "报告" = some true ∧
    ∀ k ∈ criteria_e68acf1bd3be_34, r "报告" k = some true := by
  simp [meets_e68acf1bd3be_34, List.all_eq_true, and_assoc]
example : meets_e68acf1bd3be_34 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_e68acf1bd3be_34 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_e68acf1bd3be_34 true true (fun _ => some true) (fun _ k => some (k != "立即")) = false := by decide
example : meets_e68acf1bd3be_34 true true (fun _ => some true) (fun _ k => if k == "立即" then none else some true) = false := by decide
example : meets_e68acf1bd3be_34 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区民用爆炸物品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21944196dec
原文节选
第十二条（节选）　书面告知
地方程序中的时间与方式要求
-/
def criteria_b385f943b587_12 : List String := ["书面形式"]
def meets_b385f943b587_12 (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "告知" == some true &&
    (criteria_b385f943b587_12.all fun key => reviews "告知" key == some true)
theorem rule_b385f943b587_12 (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_b385f943b587_12 a s e r = true ↔ a = true ∧ s = true ∧ e "告知" = some true ∧
    ∀ k ∈ criteria_b385f943b587_12, r "告知" k = some true := by
  simp [meets_b385f943b587_12, List.all_eq_true, and_assoc]
example : meets_b385f943b587_12 true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_b385f943b587_12 true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_b385f943b587_12 true true (fun _ => some true) (fun _ k => some (k != "书面形式")) = false := by decide
example : meets_b385f943b587_12 true true (fun _ => some true) (fun _ k => if k == "书面形式" then none else some true) = false := by decide
example : meets_b385f943b587_12 true false (fun _ => some true) (fun _ _ => some true) = false := by decide

end LocalLaw.Supplement
