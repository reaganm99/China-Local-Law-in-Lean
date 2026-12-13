import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第二十四条（节选）　奖励和保护
同一事项的多项并列要求
-/
def combined_8e02ce192b2c_24 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "奖励" = some true ∧ seen "保护" = some true))
theorem rule_8e02ce192b2c_24 (a : Bool) (seen : String → Option Bool) :
    combined_8e02ce192b2c_24 a seen = true ↔ a = true ∧ (seen "奖励" = some true ∧ seen "保护" = some true) := by simp [combined_8e02ce192b2c_24]
example : combined_8e02ce192b2c_24 true (fun _ => some true) = true := by decide
example : combined_8e02ce192b2c_24 true (fun _ => some false) = false := by decide
example : combined_8e02ce192b2c_24 true (fun s => if s == "奖励" then some true else none) = false := by decide
example : combined_8e02ce192b2c_24 false (fun _ => some true) = false := by decide

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第七条（节选）　指导和监督
同一事项的多项并列要求
-/
def combined_32d2c9be3bea_7 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "指导" = some true ∧ seen "监督" = some true))
theorem rule_32d2c9be3bea_7 (a : Bool) (seen : String → Option Bool) :
    combined_32d2c9be3bea_7 a seen = true ↔ a = true ∧ (seen "指导" = some true ∧ seen "监督" = some true) := by simp [combined_32d2c9be3bea_7]
example : combined_32d2c9be3bea_7 true (fun _ => some true) = true := by decide
example : combined_32d2c9be3bea_7 true (fun _ => some false) = false := by decide
example : combined_32d2c9be3bea_7 true (fun s => if s == "指导" then some true else none) = false := by decide
example : combined_32d2c9be3bea_7 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
