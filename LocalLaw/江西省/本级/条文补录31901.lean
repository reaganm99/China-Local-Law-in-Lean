import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《江西省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5
原文节选
第十五条（节选）　指导、监督
同一事项的多项并列要求
-/
def combined_87b30ca91a15_15 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "指导" = some true ∧ seen "监督" = some true))
theorem rule_87b30ca91a15_15 (a : Bool) (seen : String → Option Bool) :
    combined_87b30ca91a15_15 a seen = true ↔ a = true ∧ (seen "指导" = some true ∧ seen "监督" = some true) := by simp [combined_87b30ca91a15_15]
example : combined_87b30ca91a15_15 true (fun _ => some true) = true := by decide
example : combined_87b30ca91a15_15 true (fun _ => some false) = false := by decide
example : combined_87b30ca91a15_15 true (fun s => if s == "指导" then some true else none) = false := by decide
example : combined_87b30ca91a15_15 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
