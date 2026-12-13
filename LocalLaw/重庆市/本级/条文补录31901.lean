import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第五十三条（节选）　合法有效
同一事项的多项并列要求
-/
def combined_5ece454ddfa6_53 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "合法" = some true ∧ seen "有效" = some true))
theorem rule_5ece454ddfa6_53 (a : Bool) (seen : String → Option Bool) :
    combined_5ece454ddfa6_53 a seen = true ↔ a = true ∧ (seen "合法" = some true ∧ seen "有效" = some true) := by simp [combined_5ece454ddfa6_53]
example : combined_5ece454ddfa6_53 true (fun _ => some true) = true := by decide
example : combined_5ece454ddfa6_53 true (fun _ => some false) = false := by decide
example : combined_5ece454ddfa6_53 true (fun s => if s == "合法" then some true else none) = false := by decide
example : combined_5ece454ddfa6_53 false (fun _ => some true) = false := by decide

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第八条（节选）　建立和完善
同一事项的多项并列要求
-/
def combined_423c1931157d_8 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "建立" = some true ∧ seen "完善" = some true))
theorem rule_423c1931157d_8 (a : Bool) (seen : String → Option Bool) :
    combined_423c1931157d_8 a seen = true ↔ a = true ∧ (seen "建立" = some true ∧ seen "完善" = some true) := by simp [combined_423c1931157d_8]
example : combined_423c1931157d_8 true (fun _ => some true) = true := by decide
example : combined_423c1931157d_8 true (fun _ => some false) = false := by decide
example : combined_423c1931157d_8 true (fun s => if s == "建立" then some true else none) = false := by decide
example : combined_423c1931157d_8 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
