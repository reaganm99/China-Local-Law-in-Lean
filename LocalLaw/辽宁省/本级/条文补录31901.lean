import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第十二条（节选）　研究和利用
同一事项的多项并列要求
-/
def combined_84f422e01734_12 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "研究" = some true ∧ seen "利用" = some true))
theorem rule_84f422e01734_12 (a : Bool) (seen : String → Option Bool) :
    combined_84f422e01734_12 a seen = true ↔ a = true ∧ (seen "研究" = some true ∧ seen "利用" = some true) := by simp [combined_84f422e01734_12]
example : combined_84f422e01734_12 true (fun _ => some true) = true := by decide
example : combined_84f422e01734_12 true (fun _ => some false) = false := by decide
example : combined_84f422e01734_12 true (fun s => if s == "研究" then some true else none) = false := by decide
example : combined_84f422e01734_12 false (fun _ => some true) = false := by decide

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第四十三条（节选）　鼓励和支持
同一事项的多项并列要求
-/
def combined_a57b32c2d1d4_43 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_a57b32c2d1d4_43 (a : Bool) (seen : String → Option Bool) :
    combined_a57b32c2d1d4_43 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_a57b32c2d1d4_43]
example : combined_a57b32c2d1d4_43 true (fun _ => some true) = true := by decide
example : combined_a57b32c2d1d4_43 true (fun _ => some false) = false := by decide
example : combined_a57b32c2d1d4_43 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_a57b32c2d1d4_43 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
