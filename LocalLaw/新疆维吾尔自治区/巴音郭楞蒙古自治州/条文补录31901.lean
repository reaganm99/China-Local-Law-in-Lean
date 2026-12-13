import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文节选
第七条（节选）　鼓励和支持
同一事项的多项并列要求
-/
def combined_07393a494025_7 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_07393a494025_7 (a : Bool) (seen : String → Option Bool) :
    combined_07393a494025_7 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_07393a494025_7]
example : combined_07393a494025_7 true (fun _ => some true) = true := by decide
example : combined_07393a494025_7 true (fun _ => some false) = false := by decide
example : combined_07393a494025_7 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_07393a494025_7 false (fun _ => some true) = false := by decide

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第四十条（节选）　鼓励和支持
同一事项的多项并列要求
-/
def combined_4649d597b744_40 (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true))
theorem rule_4649d597b744_40 (a : Bool) (seen : String → Option Bool) :
    combined_4649d597b744_40 a seen = true ↔ a = true ∧ (seen "鼓励" = some true ∧ seen "支持" = some true) := by simp [combined_4649d597b744_40]
example : combined_4649d597b744_40 true (fun _ => some true) = true := by decide
example : combined_4649d597b744_40 true (fun _ => some false) = false := by decide
example : combined_4649d597b744_40 true (fun s => if s == "鼓励" then some true else none) = false := by decide
example : combined_4649d597b744_40 false (fun _ => some true) = false := by decide

end LocalLaw.Supplement
