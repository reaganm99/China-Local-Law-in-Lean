import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第四条（节选）　建立和完善
同一事项的多项并列要求
-/
def combined_9a3a72d2880f_4 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "建立" = some true ∧ seen "完善" = some true))
theorem rule_9a3a72d2880f_4 (a : Bool) (seen : String → Option Bool) :
    combined_9a3a72d2880f_4 a seen = true ↔ a = true ∧ (seen "建立" = some true ∧ seen "完善" = some true) := by simp [combined_9a3a72d2880f_4]
example : combined_9a3a72d2880f_4 true (fun _ => some true) = true := by decide
example : combined_9a3a72d2880f_4 true (fun _ => some false) = false := by decide
example : combined_9a3a72d2880f_4 true (fun s => if s == "建立" then some true else none) = false := by decide
example : combined_9a3a72d2880f_4 false (fun _ => some true) = false := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第十条（节选）　制定和实施
同一事项的多项并列要求
-/
def combined_9a3a72d2880f_10 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "制定" = some true ∧ seen "实施" = some true))
theorem rule_9a3a72d2880f_10 (a : Bool) (seen : String → Option Bool) :
    combined_9a3a72d2880f_10 a seen = true ↔ a = true ∧ (seen "制定" = some true ∧ seen "实施" = some true) := by simp [combined_9a3a72d2880f_10]
example : combined_9a3a72d2880f_10 true (fun _ => some true) = true := by decide
example : combined_9a3a72d2880f_10 true (fun _ => some false) = false := by decide
example : combined_9a3a72d2880f_10 true (fun s => if s == "制定" then some true else none) = false := by decide
example : combined_9a3a72d2880f_10 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
