import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第八条（节选）　鼓励和支持
同一事项的多项并列要求
-/
def combined_6f1dcee04ca7_8 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_6f1dcee04ca7_8 (a : Bool) (seen : String → Option Bool) :
    combined_6f1dcee04ca7_8 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_6f1dcee04ca7_8]
example : combined_6f1dcee04ca7_8 true (fun _ => some true) = true := by decide
example : combined_6f1dcee04ca7_8 true (fun _ => some false) = false := by decide
example : combined_6f1dcee04ca7_8 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_6f1dcee04ca7_8 false (fun _ => some true) = false := by decide

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第十九条（节选）　鼓励和支持
同一事项的多项并列要求
-/
def combined_d75aef215379_19 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_d75aef215379_19 (a : Bool) (seen : String → Option Bool) :
    combined_d75aef215379_19 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_d75aef215379_19]
example : combined_d75aef215379_19 true (fun _ => some true) = true := by decide
example : combined_d75aef215379_19 true (fun _ => some false) = false := by decide
example : combined_d75aef215379_19 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_d75aef215379_19 false (fun _ => some true) = false := by decide

/- 《海南省档案管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9c086f352b
原文节选
第五条（节选）　指导和监督
同一事项的多项并列要求
-/
def combined_68bc4ca3ed03_5 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "指导" = some true ∧ seen "监督" = some true))
theorem rule_68bc4ca3ed03_5 (a : Bool) (seen : String → Option Bool) :
    combined_68bc4ca3ed03_5 a seen = true ↔ a = true ∧ (seen "指导" = some true ∧ seen "监督" = some true) := by simp [combined_68bc4ca3ed03_5]
example : combined_68bc4ca3ed03_5 true (fun _ => some true) = true := by decide
example : combined_68bc4ca3ed03_5 true (fun _ => some false) = false := by decide
example : combined_68bc4ca3ed03_5 true (fun s => if s == "指导" then some true else none) = false := by decide
example : combined_68bc4ca3ed03_5 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
