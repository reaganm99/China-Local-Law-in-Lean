import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第三十一条（节选）　鼓励、支持
同一事项的多项并列要求
-/
def combined_b10012f1c9bd_31 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_b10012f1c9bd_31 (a : Bool) (seen : String → Option Bool) :
    combined_b10012f1c9bd_31 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_b10012f1c9bd_31]
example : combined_b10012f1c9bd_31 true (fun _ => some true) = true := by decide
example : combined_b10012f1c9bd_31 true (fun _ => some false) = false := by decide
example : combined_b10012f1c9bd_31 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_b10012f1c9bd_31 false (fun _ => some true) = false := by decide

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第十九条（节选）　表彰和奖励
同一事项的多项并列要求
-/
def combined_ae48ca3e0447_19 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true))
theorem rule_ae48ca3e0447_19 (a : Bool) (seen : String → Option Bool) :
    combined_ae48ca3e0447_19 a seen = true ↔ a = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true) := by simp [combined_ae48ca3e0447_19]
example : combined_ae48ca3e0447_19 true (fun _ => some true) = true := by decide
example : combined_ae48ca3e0447_19 true (fun _ => some false) = false := by decide
example : combined_ae48ca3e0447_19 true (fun s => if s == "表彰" then some true else none) = false := by decide
example : combined_ae48ca3e0447_19 false (fun _ => some true) = false := by decide

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第十九条（节选）　真实、完整
同一事项的多项并列要求
-/
def combined_e7c441122edf_19 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "真实" = some true ∧ seen "完整" = some true))
theorem rule_e7c441122edf_19 (a : Bool) (seen : String → Option Bool) :
    combined_e7c441122edf_19 a seen = true ↔ a = true ∧ (seen "真实" = some true ∧ seen "完整" = some true) := by simp [combined_e7c441122edf_19]
example : combined_e7c441122edf_19 true (fun _ => some true) = true := by decide
example : combined_e7c441122edf_19 true (fun _ => some false) = false := by decide
example : combined_e7c441122edf_19 true (fun s => if s == "真实" then some true else none) = false := by decide
example : combined_e7c441122edf_19 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
