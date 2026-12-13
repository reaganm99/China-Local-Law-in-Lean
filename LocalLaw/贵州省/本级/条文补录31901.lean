import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第七条（节选）　鼓励和支持
同一事项的多项并列要求
-/
def combined_dfdc5c01499e_7 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_dfdc5c01499e_7 (a : Bool) (seen : String → Option Bool) :
    combined_dfdc5c01499e_7 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_dfdc5c01499e_7]
example : combined_dfdc5c01499e_7 true (fun _ => some true) = true := by decide
example : combined_dfdc5c01499e_7 true (fun _ => some false) = false := by decide
example : combined_dfdc5c01499e_7 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_dfdc5c01499e_7 false (fun _ => some true) = false := by decide

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第十二条（节选）　研究和利用
同一事项的多项并列要求
-/
def combined_b2202d0dd9e2_12 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "研究" = some true ∧ seen "利用" = some true))
theorem rule_b2202d0dd9e2_12 (a : Bool) (seen : String → Option Bool) :
    combined_b2202d0dd9e2_12 a seen = true ↔ a = true ∧ (seen "研究" = some true ∧ seen "利用" = some true) := by simp [combined_b2202d0dd9e2_12]
example : combined_b2202d0dd9e2_12 true (fun _ => some true) = true := by decide
example : combined_b2202d0dd9e2_12 true (fun _ => some false) = false := by decide
example : combined_b2202d0dd9e2_12 true (fun s => if s == "研究" then some true else none) = false := by decide
example : combined_b2202d0dd9e2_12 false (fun _ => some true) = false := by decide

/- 《贵州省畜禽遗传资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196143e131f20dd
原文节选
第二十二条（节选）　支持和引导
同一事项的多项并列要求
-/
def combined_41498039b0bb_22 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "支持" = some true ∧ seen "引导" = some true))
theorem rule_41498039b0bb_22 (a : Bool) (seen : String → Option Bool) :
    combined_41498039b0bb_22 a seen = true ↔ a = true ∧ (seen "支持" = some true ∧ seen "引导" = some true) := by simp [combined_41498039b0bb_22]
example : combined_41498039b0bb_22 true (fun _ => some true) = true := by decide
example : combined_41498039b0bb_22 true (fun _ => some false) = false := by decide
example : combined_41498039b0bb_22 true (fun s => if s == "支持" then some true else none) = false := by decide
example : combined_41498039b0bb_22 false (fun _ => some true) = false := by decide

/- 《贵州省畜禽遗传资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196143e131f20dd
原文节选
第二十三条（节选）　鼓励和引导
同一事项的多项并列要求
-/
def combined_41498039b0bb_23 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "引导" = some true))
theorem rule_41498039b0bb_23 (a : Bool) (seen : String → Option Bool) :
    combined_41498039b0bb_23 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "引导" = some true) := by simp [combined_41498039b0bb_23]
example : combined_41498039b0bb_23 true (fun _ => some true) = true := by decide
example : combined_41498039b0bb_23 true (fun _ => some false) = false := by decide
example : combined_41498039b0bb_23 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_41498039b0bb_23 false (fun _ => some true) = false := by decide

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文节选
第四条（节选）　组织、支持和参与
同一事项的多项并列要求
-/
def combined_fe6b11dfd193_4 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "组织" = some true ∧ seen "支持" = some true ∧ seen "参与" = some true))
theorem rule_fe6b11dfd193_4 (a : Bool) (seen : String → Option Bool) :
    combined_fe6b11dfd193_4 a seen = true ↔ a = true ∧ (seen "组织" = some true ∧ seen "支持" = some true ∧ seen "参与" = some true) := by simp [combined_fe6b11dfd193_4]
example : combined_fe6b11dfd193_4 true (fun _ => some true) = true := by decide
example : combined_fe6b11dfd193_4 true (fun _ => some false) = false := by decide
example : combined_fe6b11dfd193_4 true (fun s => if s == "组织" then some true else none) = false := by decide
example : combined_fe6b11dfd193_4 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
