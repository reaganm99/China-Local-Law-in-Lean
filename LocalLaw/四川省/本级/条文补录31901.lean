import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《四川省射钉器材安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c021c97b2f4b
原文节选
第十七条（节选）　鼓励、支持
同一事项的多项并列要求
-/
def combined_2ec83db58aa3_17 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_2ec83db58aa3_17 (a : Bool) (seen : String → Option Bool) :
    combined_2ec83db58aa3_17 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_2ec83db58aa3_17]
example : combined_2ec83db58aa3_17 true (fun _ => some true) = true := by decide
example : combined_2ec83db58aa3_17 true (fun _ => some false) = false := by decide
example : combined_2ec83db58aa3_17 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_2ec83db58aa3_17 false (fun _ => some true) = false := by decide

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第二十四条（节选）　建立和落实
同一事项的多项并列要求
-/
def combined_1f564556526d_24 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "建立" = some true ∧ seen "落实" = some true))
theorem rule_1f564556526d_24 (a : Bool) (seen : String → Option Bool) :
    combined_1f564556526d_24 a seen = true ↔ a = true ∧ (seen "建立" = some true ∧ seen "落实" = some true) := by simp [combined_1f564556526d_24]
example : combined_1f564556526d_24 true (fun _ => some true) = true := by decide
example : combined_1f564556526d_24 true (fun _ => some false) = false := by decide
example : combined_1f564556526d_24 true (fun s => if s == "建立" then some true else none) = false := by decide
example : combined_1f564556526d_24 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
