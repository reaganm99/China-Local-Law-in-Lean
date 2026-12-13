import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第十四条（节选）　研究和利用
同一事项的多项并列要求
-/
def combined_013ccef456ad_14 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "研究" = some true ∧ seen "利用" = some true))
theorem rule_013ccef456ad_14 (a : Bool) (seen : String → Option Bool) :
    combined_013ccef456ad_14 a seen = true ↔ a = true ∧ (seen "研究" = some true ∧ seen "利用" = some true) := by simp [combined_013ccef456ad_14]
example : combined_013ccef456ad_14 true (fun _ => some true) = true := by decide
example : combined_013ccef456ad_14 true (fun _ => some false) = false := by decide
example : combined_013ccef456ad_14 true (fun s => if s == "研究" then some true else none) = false := by decide
example : combined_013ccef456ad_14 false (fun _ => some true) = false := by decide

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第三十四条（节选）　建立和完善
同一事项的多项并列要求
-/
def combined_44be6c3b5df0_34 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "建立" = some true ∧ seen "完善" = some true))
theorem rule_44be6c3b5df0_34 (a : Bool) (seen : String → Option Bool) :
    combined_44be6c3b5df0_34 a seen = true ↔ a = true ∧ (seen "建立" = some true ∧ seen "完善" = some true) := by simp [combined_44be6c3b5df0_34]
example : combined_44be6c3b5df0_34 true (fun _ => some true) = true := by decide
example : combined_44be6c3b5df0_34 true (fun _ => some false) = false := by decide
example : combined_44be6c3b5df0_34 true (fun s => if s == "建立" then some true else none) = false := by decide
example : combined_44be6c3b5df0_34 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
