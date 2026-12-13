import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第八条（节选）　鼓励、支持
同一事项的多项并列要求
-/
def combined_5696afbbb09f_8 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_5696afbbb09f_8 (a : Bool) (seen : String → Option Bool) :
    combined_5696afbbb09f_8 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_5696afbbb09f_8]
example : combined_5696afbbb09f_8 true (fun _ => some true) = true := by decide
example : combined_5696afbbb09f_8 true (fun _ => some false) = false := by decide
example : combined_5696afbbb09f_8 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_5696afbbb09f_8 false (fun _ => some true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第十一条（节选）　表彰、奖励
同一事项的多项并列要求
-/
def combined_e68acf1bd3be_11 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true))
theorem rule_e68acf1bd3be_11 (a : Bool) (seen : String → Option Bool) :
    combined_e68acf1bd3be_11 a seen = true ↔ a = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true) := by simp [combined_e68acf1bd3be_11]
example : combined_e68acf1bd3be_11 true (fun _ => some true) = true := by decide
example : combined_e68acf1bd3be_11 true (fun _ => some false) = false := by decide
example : combined_e68acf1bd3be_11 true (fun s => if s == "表彰" then some true else none) = false := by decide
example : combined_e68acf1bd3be_11 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
