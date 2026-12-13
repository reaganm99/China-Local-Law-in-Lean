import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第十九条（节选）　支持和引导
同一事项的多项并列要求
-/
def combined_545fe7bb1520_19 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "支持" = some true ∧ seen "引导" = some true))
theorem rule_545fe7bb1520_19 (a : Bool) (seen : String → Option Bool) :
    combined_545fe7bb1520_19 a seen = true ↔ a = true ∧ (seen "支持" = some true ∧ seen "引导" = some true) := by simp [combined_545fe7bb1520_19]
example : combined_545fe7bb1520_19 true (fun _ => some true) = true := by decide
example : combined_545fe7bb1520_19 true (fun _ => some false) = false := by decide
example : combined_545fe7bb1520_19 true (fun s => if s == "支持" then some true else none) = false := by decide
example : combined_545fe7bb1520_19 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
