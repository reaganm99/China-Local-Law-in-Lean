import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第十五条（节选）　真实、准确
同一事项的多项并列要求
-/
def combined_88fe87251209_15 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "真实" = some true ∧ seen "准确" = some true))
theorem rule_88fe87251209_15 (a : Bool) (seen : String → Option Bool) :
    combined_88fe87251209_15 a seen = true ↔ a = true ∧ (seen "真实" = some true ∧ seen "准确" = some true) := by simp [combined_88fe87251209_15]
example : combined_88fe87251209_15 true (fun _ => some true) = true := by decide
example : combined_88fe87251209_15 true (fun _ => some false) = false := by decide
example : combined_88fe87251209_15 true (fun s => if s == "真实" then some true else none) = false := by decide
example : combined_88fe87251209_15 false (fun _ => some true) = false := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第八条（节选）　鼓励、支持
同一事项的多项并列要求
-/
def combined_cdf282c000bd_8 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_cdf282c000bd_8 (a : Bool) (seen : String → Option Bool) :
    combined_cdf282c000bd_8 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_cdf282c000bd_8]
example : combined_cdf282c000bd_8 true (fun _ => some true) = true := by decide
example : combined_cdf282c000bd_8 true (fun _ => some false) = false := by decide
example : combined_cdf282c000bd_8 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_cdf282c000bd_8 false (fun _ => some true) = false := by decide

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第二十九条（节选）　监督和指导
同一事项的多项并列要求
-/
def combined_73e408255b19_29 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "监督" = some true ∧ seen "指导" = some true))
theorem rule_73e408255b19_29 (a : Bool) (seen : String → Option Bool) :
    combined_73e408255b19_29 a seen = true ↔ a = true ∧ (seen "监督" = some true ∧ seen "指导" = some true) := by simp [combined_73e408255b19_29]
example : combined_73e408255b19_29 true (fun _ => some true) = true := by decide
example : combined_73e408255b19_29 true (fun _ => some false) = false := by decide
example : combined_73e408255b19_29 true (fun s => if s == "监督" then some true else none) = false := by decide
example : combined_73e408255b19_29 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
