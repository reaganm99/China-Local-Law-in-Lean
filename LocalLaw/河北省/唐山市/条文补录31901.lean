import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第四十条（节选）　及时、准确
同一事项的多项并列要求
-/
def combined_514c960d3cd1_40 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "及时" = some true ∧ seen "准确" = some true))
theorem rule_514c960d3cd1_40 (a : Bool) (seen : String → Option Bool) :
    combined_514c960d3cd1_40 a seen = true ↔ a = true ∧ (seen "及时" = some true ∧ seen "准确" = some true) := by simp [combined_514c960d3cd1_40]
example : combined_514c960d3cd1_40 true (fun _ => some true) = true := by decide
example : combined_514c960d3cd1_40 true (fun _ => some false) = false := by decide
example : combined_514c960d3cd1_40 true (fun s => if s == "及时" then some true else none) = false := by decide
example : combined_514c960d3cd1_40 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
