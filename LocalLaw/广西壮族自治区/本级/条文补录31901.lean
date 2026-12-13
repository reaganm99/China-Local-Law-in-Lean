import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第三十五条（节选）　鼓励和支持
同一事项的多项并列要求
-/
def combined_0abd633ae6c7_35 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_0abd633ae6c7_35 (a : Bool) (seen : String → Option Bool) :
    combined_0abd633ae6c7_35 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_0abd633ae6c7_35]
example : combined_0abd633ae6c7_35 true (fun _ => some true) = true := by decide
example : combined_0abd633ae6c7_35 true (fun _ => some false) = false := by decide
example : combined_0abd633ae6c7_35 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_0abd633ae6c7_35 false (fun _ => some true) = false := by decide

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第十五条（节选）　组织、支持和参与
同一事项的多项并列要求
-/
def combined_9bac753f9712_15 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "组织" = some true ∧ seen "支持" = some true ∧ seen "参与" = some true))
theorem rule_9bac753f9712_15 (a : Bool) (seen : String → Option Bool) :
    combined_9bac753f9712_15 a seen = true ↔ a = true ∧ (seen "组织" = some true ∧ seen "支持" = some true ∧ seen "参与" = some true) := by simp [combined_9bac753f9712_15]
example : combined_9bac753f9712_15 true (fun _ => some true) = true := by decide
example : combined_9bac753f9712_15 true (fun _ => some false) = false := by decide
example : combined_9bac753f9712_15 true (fun s => if s == "组织" then some true else none) = false := by decide
example : combined_9bac753f9712_15 false (fun _ => some true) = false := by decide

/- 《广西壮族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c552788655fc6
原文节选
第十七条（节选）　支持和引导
同一事项的多项并列要求
-/
def combined_81ffe1dcd294_17 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "支持" = some true ∧ seen "引导" = some true))
theorem rule_81ffe1dcd294_17 (a : Bool) (seen : String → Option Bool) :
    combined_81ffe1dcd294_17 a seen = true ↔ a = true ∧ (seen "支持" = some true ∧ seen "引导" = some true) := by simp [combined_81ffe1dcd294_17]
example : combined_81ffe1dcd294_17 true (fun _ => some true) = true := by decide
example : combined_81ffe1dcd294_17 true (fun _ => some false) = false := by decide
example : combined_81ffe1dcd294_17 true (fun s => if s == "支持" then some true else none) = false := by decide
example : combined_81ffe1dcd294_17 false (fun _ => some true) = false := by decide

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第二十四条（节选）　鼓励和支持
同一事项的多项并列要求
-/
def combined_11b5f0992d8d_24 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_11b5f0992d8d_24 (a : Bool) (seen : String → Option Bool) :
    combined_11b5f0992d8d_24 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_11b5f0992d8d_24]
example : combined_11b5f0992d8d_24 true (fun _ => some true) = true := by decide
example : combined_11b5f0992d8d_24 true (fun _ => some false) = false := by decide
example : combined_11b5f0992d8d_24 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_11b5f0992d8d_24 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
