import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《江苏省反间谍安全防范工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a40ca2e3ee6
原文节选
第十七条（节选）　表彰和奖励
同一事项的多项并列要求
-/
def combined_563c5e062326_17 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true))
theorem rule_563c5e062326_17 (a : Bool) (seen : String → Option Bool) :
    combined_563c5e062326_17 a seen = true ↔ a = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true) := by simp [combined_563c5e062326_17]
example : combined_563c5e062326_17 true (fun _ => some true) = true := by decide
example : combined_563c5e062326_17 true (fun _ => some false) = false := by decide
example : combined_563c5e062326_17 true (fun s => if s == "表彰" then some true else none) = false := by decide
example : combined_563c5e062326_17 false (fun _ => some true) = false := by decide

/- 《江苏省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce
原文节选
第三十条（节选）　鼓励、支持
同一事项的多项并列要求
-/
def combined_3954124550da_30 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_3954124550da_30 (a : Bool) (seen : String → Option Bool) :
    combined_3954124550da_30 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_3954124550da_30]
example : combined_3954124550da_30 true (fun _ => some true) = true := by decide
example : combined_3954124550da_30 true (fun _ => some false) = false := by decide
example : combined_3954124550da_30 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_3954124550da_30 false (fun _ => some true) = false := by decide

/- 《江苏省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce
原文节选
第三十五条（节选）　表彰、奖励
同一事项的多项并列要求
-/
def combined_3954124550da_35 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true))
theorem rule_3954124550da_35 (a : Bool) (seen : String → Option Bool) :
    combined_3954124550da_35 a seen = true ↔ a = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true) := by simp [combined_3954124550da_35]
example : combined_3954124550da_35 true (fun _ => some true) = true := by decide
example : combined_3954124550da_35 true (fun _ => some false) = false := by decide
example : combined_3954124550da_35 true (fun s => if s == "表彰" then some true else none) = false := by decide
example : combined_3954124550da_35 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
