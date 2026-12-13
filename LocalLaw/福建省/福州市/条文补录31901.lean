import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第六条（节选）　保护和管理
同一事项的多项并列要求
-/
def combined_25f57fdafde8_6 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "保护" = some true ∧ seen "管理" = some true))
theorem rule_25f57fdafde8_6 (a : Bool) (seen : String → Option Bool) :
    combined_25f57fdafde8_6 a seen = true ↔ a = true ∧ (seen "保护" = some true ∧ seen "管理" = some true) := by simp [combined_25f57fdafde8_6]
example : combined_25f57fdafde8_6 true (fun _ => some true) = true := by decide
example : combined_25f57fdafde8_6 true (fun _ => some false) = false := by decide
example : combined_25f57fdafde8_6 true (fun s => if s == "保护" then some true else none) = false := by decide
example : combined_25f57fdafde8_6 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
