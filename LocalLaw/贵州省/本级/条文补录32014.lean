import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《贵州省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11bc98210177
原文节选
第六条（节选）　表彰、奖励
同一事项的多项并列要求
-/
def combined_c6be35123998_6 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true))
theorem rule_c6be35123998_6 (a : Bool) (seen : String → Option Bool) :
    combined_c6be35123998_6 a seen = true ↔ a = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true) := by simp [combined_c6be35123998_6]
example : combined_c6be35123998_6 true (fun _ => some true) = true := by decide
example : combined_c6be35123998_6 true (fun _ => some false) = false := by decide
example : combined_c6be35123998_6 true (fun s => if s == "表彰" then some true else none) = false := by decide
example : combined_c6be35123998_6 false (fun _ => some true) = false := by decide

/- 《贵州省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11bc98210177
原文节选
第十六条（节选）　指导和监督
同一事项的多项并列要求
-/
def combined_c6be35123998_16 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "指导" = some true ∧ seen "监督" = some true))
theorem rule_c6be35123998_16 (a : Bool) (seen : String → Option Bool) :
    combined_c6be35123998_16 a seen = true ↔ a = true ∧ (seen "指导" = some true ∧ seen "监督" = some true) := by simp [combined_c6be35123998_16]
example : combined_c6be35123998_16 true (fun _ => some true) = true := by decide
example : combined_c6be35123998_16 true (fun _ => some false) = false := by decide
example : combined_c6be35123998_16 true (fun s => if s == "指导" then some true else none) = false := by decide
example : combined_c6be35123998_16 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
