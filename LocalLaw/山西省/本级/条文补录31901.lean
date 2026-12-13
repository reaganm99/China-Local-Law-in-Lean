import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《山西省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be007983e31c4
原文节选
第四条（节选）　组织、支持和参与
同一事项的多项并列要求
-/
def combined_2ea40d7bdc68_4 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "组织" = some true ∧ seen "支持" = some true ∧ seen "参与" = some true))
theorem rule_2ea40d7bdc68_4 (a : Bool) (seen : String → Option Bool) :
    combined_2ea40d7bdc68_4 a seen = true ↔ a = true ∧ (seen "组织" = some true ∧ seen "支持" = some true ∧ seen "参与" = some true) := by simp [combined_2ea40d7bdc68_4]
example : combined_2ea40d7bdc68_4 true (fun _ => some true) = true := by decide
example : combined_2ea40d7bdc68_4 true (fun _ => some false) = false := by decide
example : combined_2ea40d7bdc68_4 true (fun s => if s == "组织" then some true else none) = false := by decide
example : combined_2ea40d7bdc68_4 false (fun _ => some true) = false := by decide

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文节选
第四条（节选）　支持和保障
同一事项的多项并列要求
-/
def combined_496b186005d9_4 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "支持" = some true ∧ seen "保障" = some true))
theorem rule_496b186005d9_4 (a : Bool) (seen : String → Option Bool) :
    combined_496b186005d9_4 a seen = true ↔ a = true ∧ (seen "支持" = some true ∧ seen "保障" = some true) := by simp [combined_496b186005d9_4]
example : combined_496b186005d9_4 true (fun _ => some true) = true := by decide
example : combined_496b186005d9_4 true (fun _ => some false) = false := by decide
example : combined_496b186005d9_4 true (fun s => if s == "支持" then some true else none) = false := by decide
example : combined_496b186005d9_4 false (fun _ => some true) = false := by decide

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第三条（节选）　教育和保护
同一事项的多项并列要求
-/
def combined_e2e5ce352c7f_3 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "教育" = some true ∧ seen "保护" = some true))
theorem rule_e2e5ce352c7f_3 (a : Bool) (seen : String → Option Bool) :
    combined_e2e5ce352c7f_3 a seen = true ↔ a = true ∧ (seen "教育" = some true ∧ seen "保护" = some true) := by simp [combined_e2e5ce352c7f_3]
example : combined_e2e5ce352c7f_3 true (fun _ => some true) = true := by decide
example : combined_e2e5ce352c7f_3 true (fun _ => some false) = false := by decide
example : combined_e2e5ce352c7f_3 true (fun s => if s == "教育" then some true else none) = false := by decide
example : combined_e2e5ce352c7f_3 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
