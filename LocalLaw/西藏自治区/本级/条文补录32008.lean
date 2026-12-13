import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177658d117d0ed3
原文节选
第五条（节选）　指导、监督
同一事项的多项并列要求
-/
def combined_2e27e3878e01_5 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "指导" = some true ∧ seen "监督" = some true))
theorem rule_2e27e3878e01_5 (a : Bool) (seen : String → Option Bool) :
    combined_2e27e3878e01_5 a seen = true ↔ a = true ∧ (seen "指导" = some true ∧ seen "监督" = some true) := by simp [combined_2e27e3878e01_5]
example : combined_2e27e3878e01_5 true (fun _ => some true) = true := by decide
example : combined_2e27e3878e01_5 true (fun _ => some false) = false := by decide
example : combined_2e27e3878e01_5 true (fun s => if s == "指导" then some true else none) = false := by decide
example : combined_2e27e3878e01_5 false (fun _ => some true) = false := by decide

/- 《西藏自治区反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177658d117d0ed3
原文节选
第八条（节选）　表彰和奖励
同一事项的多项并列要求
-/
def combined_2e27e3878e01_8 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true))
theorem rule_2e27e3878e01_8 (a : Bool) (seen : String → Option Bool) :
    combined_2e27e3878e01_8 a seen = true ↔ a = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true) := by simp [combined_2e27e3878e01_8]
example : combined_2e27e3878e01_8 true (fun _ => some true) = true := by decide
example : combined_2e27e3878e01_8 true (fun _ => some false) = false := by decide
example : combined_2e27e3878e01_8 true (fun s => if s == "表彰" then some true else none) = false := by decide
example : combined_2e27e3878e01_8 false (fun _ => some true) = false := by decide

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第九条（节选）　鼓励、支持
同一事项的多项并列要求
-/
def combined_06ea8b6e57bf_9 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_06ea8b6e57bf_9 (a : Bool) (seen : String → Option Bool) :
    combined_06ea8b6e57bf_9 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_06ea8b6e57bf_9]
example : combined_06ea8b6e57bf_9 true (fun _ => some true) = true := by decide
example : combined_06ea8b6e57bf_9 true (fun _ => some false) = false := by decide
example : combined_06ea8b6e57bf_9 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_06ea8b6e57bf_9 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
