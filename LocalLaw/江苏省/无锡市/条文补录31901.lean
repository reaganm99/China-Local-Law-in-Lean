import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第三十条（节选）　指导、监督
同一事项的多项并列要求
-/
def combined_5109e43796b2_30 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "指导" = some true ∧ seen "监督" = some true))
theorem rule_5109e43796b2_30 (a : Bool) (seen : String → Option Bool) :
    combined_5109e43796b2_30 a seen = true ↔ a = true ∧ (seen "指导" = some true ∧ seen "监督" = some true) := by simp [combined_5109e43796b2_30]
example : combined_5109e43796b2_30 true (fun _ => some true) = true := by decide
example : combined_5109e43796b2_30 true (fun _ => some false) = false := by decide
example : combined_5109e43796b2_30 true (fun s => if s == "指导" then some true else none) = false := by decide
example : combined_5109e43796b2_30 false (fun _ => some true) = false := by decide

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第三十条（节选）　保护和管理
同一事项的多项并列要求
-/
def combined_de93a6ce8d7a_30 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "保护" = some true ∧ seen "管理" = some true))
theorem rule_de93a6ce8d7a_30 (a : Bool) (seen : String → Option Bool) :
    combined_de93a6ce8d7a_30 a seen = true ↔ a = true ∧ (seen "保护" = some true ∧ seen "管理" = some true) := by simp [combined_de93a6ce8d7a_30]
example : combined_de93a6ce8d7a_30 true (fun _ => some true) = true := by decide
example : combined_de93a6ce8d7a_30 true (fun _ => some false) = false := by decide
example : combined_de93a6ce8d7a_30 true (fun s => if s == "保护" then some true else none) = false := by decide
example : combined_de93a6ce8d7a_30 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
