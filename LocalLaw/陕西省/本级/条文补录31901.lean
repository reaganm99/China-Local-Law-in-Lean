import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第十四条（节选）　鼓励和支持
同一事项的多项并列要求
-/
def combined_5ca6a00e416d_14 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_5ca6a00e416d_14 (a : Bool) (seen : String → Option Bool) :
    combined_5ca6a00e416d_14 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_5ca6a00e416d_14]
example : combined_5ca6a00e416d_14 true (fun _ => some true) = true := by decide
example : combined_5ca6a00e416d_14 true (fun _ => some false) = false := by decide
example : combined_5ca6a00e416d_14 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_5ca6a00e416d_14 false (fun _ => some true) = false := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第八条（节选）　鼓励、支持
同一事项的多项并列要求
-/
def combined_c71534bd0c83_8 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_c71534bd0c83_8 (a : Bool) (seen : String → Option Bool) :
    combined_c71534bd0c83_8 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_c71534bd0c83_8]
example : combined_c71534bd0c83_8 true (fun _ => some true) = true := by decide
example : combined_c71534bd0c83_8 true (fun _ => some false) = false := by decide
example : combined_c71534bd0c83_8 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_c71534bd0c83_8 false (fun _ => some true) = false := by decide

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第五十九条（节选）　伪造或者冒用
明示备选行为的分支判定
-/
def combined_1dd78c77459d_59 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "伪造" = some true ∨ seen "冒用" = some true))
theorem rule_1dd78c77459d_59 (a : Bool) (seen : String → Option Bool) :
    combined_1dd78c77459d_59 a seen = true ↔ a = true ∧ (seen "伪造" = some true ∨ seen "冒用" = some true) := by simp [combined_1dd78c77459d_59]
example : combined_1dd78c77459d_59 true (fun _ => some true) = true := by decide
example : combined_1dd78c77459d_59 true (fun _ => some false) = false := by decide
example : combined_1dd78c77459d_59 true (fun s => if s == "伪造" then some true else none) = true := by decide
example : combined_1dd78c77459d_59 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
