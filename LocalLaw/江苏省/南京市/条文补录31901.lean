import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第三十八条（节选）　奖励和保护
同一事项的多项并列要求
-/
def combined_7f7dfbdd987e_38 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "奖励" = some true ∧ seen "保护" = some true))
theorem rule_7f7dfbdd987e_38 (a : Bool) (seen : String → Option Bool) :
    combined_7f7dfbdd987e_38 a seen = true ↔ a = true ∧ (seen "奖励" = some true ∧ seen "保护" = some true) := by simp [combined_7f7dfbdd987e_38]
example : combined_7f7dfbdd987e_38 true (fun _ => some true) = true := by decide
example : combined_7f7dfbdd987e_38 true (fun _ => some false) = false := by decide
example : combined_7f7dfbdd987e_38 true (fun s => if s == "奖励" then some true else none) = false := by decide
example : combined_7f7dfbdd987e_38 false (fun _ => some true) = false := by decide

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第十八条（节选）　建立和完善
同一事项的多项并列要求
-/
def combined_b4f23f7b5c93_18 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "建立" = some true ∧ seen "完善" = some true))
theorem rule_b4f23f7b5c93_18 (a : Bool) (seen : String → Option Bool) :
    combined_b4f23f7b5c93_18 a seen = true ↔ a = true ∧ (seen "建立" = some true ∧ seen "完善" = some true) := by simp [combined_b4f23f7b5c93_18]
example : combined_b4f23f7b5c93_18 true (fun _ => some true) = true := by decide
example : combined_b4f23f7b5c93_18 true (fun _ => some false) = false := by decide
example : combined_b4f23f7b5c93_18 true (fun s => if s == "建立" then some true else none) = false := by decide
example : combined_b4f23f7b5c93_18 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
