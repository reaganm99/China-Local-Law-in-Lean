import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《上海市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285983c418e4
原文节选
第二十六条（节选）　表彰和奖励
同一事项的多项并列要求
-/
def combined_0da91c4e8402_26 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true))
theorem rule_0da91c4e8402_26 (a : Bool) (seen : String → Option Bool) :
    combined_0da91c4e8402_26 a seen = true ↔ a = true ∧ (seen "表彰" = some true ∧ seen "奖励" = some true) := by simp [combined_0da91c4e8402_26]
example : combined_0da91c4e8402_26 true (fun _ => some true) = true := by decide
example : combined_0da91c4e8402_26 true (fun _ => some false) = false := by decide
example : combined_0da91c4e8402_26 true (fun s => if s == "表彰" then some true else none) = false := by decide
example : combined_0da91c4e8402_26 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
