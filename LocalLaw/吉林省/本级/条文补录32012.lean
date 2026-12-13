import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第七条（节选）　管理和使用
同一事项的多项并列要求
-/
def combined_d7341324dec9_7 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "管理" = some true ∧ seen "使用" = some true))
theorem rule_d7341324dec9_7 (a : Bool) (seen : String → Option Bool) :
    combined_d7341324dec9_7 a seen = true ↔ a = true ∧ (seen "管理" = some true ∧ seen "使用" = some true) := by simp [combined_d7341324dec9_7]
example : combined_d7341324dec9_7 true (fun _ => some true) = true := by decide
example : combined_d7341324dec9_7 true (fun _ => some false) = false := by decide
example : combined_d7341324dec9_7 true (fun s => if s == "管理" then some true else none) = false := by decide
example : combined_d7341324dec9_7 false (fun _ => some true) = false := by decide

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第三十五条（节选）　鼓励、支持
同一事项的多项并列要求
-/
def combined_d7341324dec9_35 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_d7341324dec9_35 (a : Bool) (seen : String → Option Bool) :
    combined_d7341324dec9_35 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_d7341324dec9_35]
example : combined_d7341324dec9_35 true (fun _ => some true) = true := by decide
example : combined_d7341324dec9_35 true (fun _ => some false) = false := by decide
example : combined_d7341324dec9_35 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_d7341324dec9_35 false (fun _ => some true) = false := by decide

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第三十九条（节选）　表彰和奖励
同一事项的多项并列要求
-/
def combined_d7341324dec9_39 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true))
theorem rule_d7341324dec9_39 (a : Bool) (seen : String → Option Bool) :
    combined_d7341324dec9_39 a seen = true ↔ a = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true) := by simp [combined_d7341324dec9_39]
example : combined_d7341324dec9_39 true (fun _ => some true) = true := by decide
example : combined_d7341324dec9_39 true (fun _ => some false) = false := by decide
example : combined_d7341324dec9_39 true (fun s => if s == "表彰" then some true else none) = false := by decide
example : combined_d7341324dec9_39 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
