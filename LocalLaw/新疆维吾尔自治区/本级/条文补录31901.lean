import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第三十八条（节选）　鼓励和支持
同一事项的多项并列要求
-/
def combined_8f1bbb8eef54_38 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_8f1bbb8eef54_38 (a : Bool) (seen : String → Option Bool) :
    combined_8f1bbb8eef54_38 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_8f1bbb8eef54_38]
example : combined_8f1bbb8eef54_38 true (fun _ => some true) = true := by decide
example : combined_8f1bbb8eef54_38 true (fun _ => some false) = false := by decide
example : combined_8f1bbb8eef54_38 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_8f1bbb8eef54_38 false (fun _ => some true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第六条（节选）　鼓励和支持
同一事项的多项并列要求
-/
def combined_52977c5b15ff_6 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_52977c5b15ff_6 (a : Bool) (seen : String → Option Bool) :
    combined_52977c5b15ff_6 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_52977c5b15ff_6]
example : combined_52977c5b15ff_6 true (fun _ => some true) = true := by decide
example : combined_52977c5b15ff_6 true (fun _ => some false) = false := by decide
example : combined_52977c5b15ff_6 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_52977c5b15ff_6 false (fun _ => some true) = false := by decide

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第五条（节选）　组织、支持和参与
同一事项的多项并列要求
-/
def combined_2908167ed3f8_5 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "组织" = some true ∧ seen "支持" = some true ∧ seen "参与" = some true))
theorem rule_2908167ed3f8_5 (a : Bool) (seen : String → Option Bool) :
    combined_2908167ed3f8_5 a seen = true ↔ a = true ∧ (seen "组织" = some true ∧ seen "支持" = some true ∧ seen "参与" = some true) := by simp [combined_2908167ed3f8_5]
example : combined_2908167ed3f8_5 true (fun _ => some true) = true := by decide
example : combined_2908167ed3f8_5 true (fun _ => some false) = false := by decide
example : combined_2908167ed3f8_5 true (fun s => if s == "组织" then some true else none) = false := by decide
example : combined_2908167ed3f8_5 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
